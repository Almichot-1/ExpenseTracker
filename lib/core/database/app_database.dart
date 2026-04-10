import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:expense_tracker/core/database/tables/app_preferences.dart';
import 'package:expense_tracker/core/database/tables/categories.dart';
import 'package:expense_tracker/core/database/tables/source_apps.dart';
import 'package:expense_tracker/core/database/tables/transactions.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'app_database.g.dart';

@DriftDatabase(tables: [Transactions, Categories, SourceApps, AppPreferences])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  AppDatabase.forTesting(super.executor);

  @override
  int get schemaVersion => 3;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (migrator) async {
      await migrator.createAll();
      await _createPerformanceIndexes();
    },
    onUpgrade: (migrator, from, to) async {
      if (from < 2) {
        await migrator.addColumn(transactions, transactions.sourceAppLabel);
        await migrator.addColumn(
          transactions,
          transactions.sourceNotificationTag,
        );
        await migrator.addColumn(transactions, transactions.payloadVersion);
        await migrator.addColumn(transactions, transactions.sourceChannelId);
        await migrator.addColumn(transactions, transactions.sourceIsOngoing);
        await migrator.addColumn(transactions, transactions.rawSubText);
        await migrator.addColumn(transactions, transactions.rawExtrasJson);
        await migrator.addColumn(transactions, transactions.parserProfileId);
        await migrator.addColumn(transactions, transactions.parserOutcome);
        await migrator.addColumn(transactions, transactions.parserConfidence);
        await migrator.addColumn(transactions, transactions.hasUserEdits);
        await migrator.addColumn(
          transactions,
          transactions.reminderNotificationId,
        );
        await migrator.addColumn(transactions, transactions.reminderSentAt);
      }
      if (from < 3) {
        await _createPerformanceIndexes();
      }
    },
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');
      await customStatement('PRAGMA journal_mode = WAL');
    },
  );

  Future<AppPreference> ensurePreferencesRow() async {
    await into(appPreferences).insert(
      const AppPreferencesCompanion(id: Value(1)),
      mode: InsertMode.insertOrIgnore,
    );

    return (select(
      appPreferences,
    )..where((tbl) => tbl.id.equals(1))).getSingle();
  }

  Stream<AppPreference?> watchPreferences() {
    return (select(
      appPreferences,
    )..where((tbl) => tbl.id.equals(1))).watchSingleOrNull();
  }

  Future<AppPreference> savePreferences(AppPreferencesCompanion changes) async {
    await into(appPreferences).insertOnConflictUpdate(
      AppPreferencesCompanion(
        id: const Value(1),
        hasCompletedOnboarding: changes.hasCompletedOnboarding,
        hasSeenPrivacyPrimer: changes.hasSeenPrivacyPrimer,
        hasSeenNotificationPrimer: changes.hasSeenNotificationPrimer,
        monitoredAppsConfigured: changes.monitoredAppsConfigured,
        defaultCurrencyCode: changes.defaultCurrencyCode,
        themePreference: changes.themePreference,
        lastCategorySeededAt: changes.lastCategorySeededAt,
        createdAt: changes.createdAt,
        updatedAt: Value(DateTime.now()),
      ),
    );

    return (select(
      appPreferences,
    )..where((tbl) => tbl.id.equals(1))).getSingle();
  }

  Future<int> getCategoryCount() async {
    final countExpression = categories.id.count();
    final query = selectOnly(categories)..addColumns([countExpression]);
    final result = await query.getSingle();
    return result.read(countExpression) ?? 0;
  }

  Stream<List<Category>> watchActiveCategories() {
    return (select(categories)
          ..where((tbl) => tbl.isArchived.equals(false))
          ..orderBy([
            (tbl) => OrderingTerm(expression: tbl.sortOrder),
            (tbl) => OrderingTerm(expression: tbl.name),
          ]))
        .watch();
  }

  Future<List<Category>> getActiveCategories() {
    return (select(categories)
          ..where((tbl) => tbl.isArchived.equals(false))
          ..orderBy([
            (tbl) => OrderingTerm(expression: tbl.sortOrder),
            (tbl) => OrderingTerm(expression: tbl.name),
          ]))
        .get();
  }

  Future<void> seedCategoriesIfEmpty(List<CategoriesCompanion> defaults) async {
    if (await getCategoryCount() > 0) {
      return;
    }

    await batch((batch) {
      for (final category in defaults) {
        batch.insert(categories, category, mode: InsertMode.insertOrIgnore);
      }
    });

    await savePreferences(
      AppPreferencesCompanion(lastCategorySeededAt: Value(DateTime.now())),
    );
  }

  Stream<List<SourceApp>> watchSourceApps() {
    return (select(sourceApps)..orderBy([
          (tbl) =>
              OrderingTerm(expression: tbl.isEnabled, mode: OrderingMode.desc),
          (tbl) => OrderingTerm(
            expression: tbl.isSupported,
            mode: OrderingMode.desc,
          ),
          (tbl) => OrderingTerm(expression: tbl.displayName),
        ]))
        .watch();
  }

  Future<List<SourceApp>> getSourceApps() {
    return (select(sourceApps)..orderBy([
          (tbl) =>
              OrderingTerm(expression: tbl.isEnabled, mode: OrderingMode.desc),
          (tbl) => OrderingTerm(
            expression: tbl.isSupported,
            mode: OrderingMode.desc,
          ),
          (tbl) => OrderingTerm(expression: tbl.displayName),
        ]))
        .get();
  }

  Future<Set<String>> getEnabledSourcePackages() async {
    final rows = await (select(
      sourceApps,
    )..where((tbl) => tbl.isEnabled.equals(true))).get();

    return rows.map((row) => row.packageName).toSet();
  }

  Stream<Set<String>> watchEnabledSourcePackages() {
    return (select(sourceApps)..where((tbl) => tbl.isEnabled.equals(true)))
        .watch()
        .map((rows) => rows.map((row) => row.packageName).toSet());
  }

  Future<int> getEnabledSourceCount() async {
    final countExpression = sourceApps.id.count();
    final query = selectOnly(sourceApps)
      ..addColumns([countExpression])
      ..where(sourceApps.isEnabled.equals(true));
    final result = await query.getSingle();
    return result.read(countExpression) ?? 0;
  }

  Future<void> syncInstalledSourceApps(List<SourceAppsCompanion> apps) async {
    if (apps.isEmpty) {
      return;
    }

    for (final app in apps) {
      final packageName = app.packageName.value;
      final existing = await (select(
        sourceApps,
      )..where((tbl) => tbl.packageName.equals(packageName))).getSingleOrNull();

      if (existing == null) {
        await into(sourceApps).insert(app);
        continue;
      }

      await (update(
        sourceApps,
      )..where((tbl) => tbl.packageName.equals(packageName))).write(
        SourceAppsCompanion(
          displayName: app.displayName,
          isSupported: app.isSupported,
          updatedAt: app.updatedAt,
        ),
      );
    }
  }

  Future<void> saveSourceAppSelection({
    required String packageName,
    required String displayName,
    required bool isEnabled,
    required bool isSupported,
  }) async {
    final existing = await (select(
      sourceApps,
    )..where((tbl) => tbl.packageName.equals(packageName))).getSingleOrNull();

    if (existing == null) {
      await into(sourceApps).insert(
        SourceAppsCompanion(
          packageName: Value(packageName),
          displayName: Value(displayName),
          isEnabled: Value(isEnabled),
          isSupported: Value(isSupported),
          updatedAt: Value(DateTime.now()),
        ),
      );
      return;
    }

    await (update(
      sourceApps,
    )..where((tbl) => tbl.packageName.equals(packageName))).write(
      SourceAppsCompanion(
        displayName: Value(displayName),
        isEnabled: Value(isEnabled),
        isSupported: Value(isSupported),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<void> markSourceAppSeen({
    required String packageName,
    required String displayName,
    required DateTime seenAt,
  }) async {
    final existing = await (select(
      sourceApps,
    )..where((tbl) => tbl.packageName.equals(packageName))).getSingleOrNull();

    if (existing == null) {
      await into(sourceApps).insert(
        SourceAppsCompanion(
          packageName: Value(packageName),
          displayName: Value(displayName),
          lastSeenAt: Value(seenAt),
          updatedAt: Value(DateTime.now()),
        ),
      );
      return;
    }

    await (update(
      sourceApps,
    )..where((tbl) => tbl.packageName.equals(packageName))).write(
      SourceAppsCompanion(
        displayName: Value(displayName),
        lastSeenAt: Value(seenAt),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Stream<List<Transaction>> watchActiveTransactions() {
    return (select(transactions)
          ..where((tbl) => tbl.isDeleted.equals(false))
          ..orderBy([
            (tbl) => OrderingTerm(
              expression: tbl.capturedAt,
              mode: OrderingMode.desc,
            ),
          ]))
        .watch();
  }

  Stream<List<Transaction>> watchReviewedTransactions() {
    return (select(transactions)
          ..where(
            (tbl) =>
                tbl.isDeleted.equals(false) &
                tbl.classificationStatus.isIn(const ['classified', 'ignored']),
          )
          ..orderBy([
            (tbl) => OrderingTerm(
              expression: tbl.updatedAt,
              mode: OrderingMode.desc,
            ),
          ]))
        .watch();
  }

  Stream<List<Transaction>> watchUnclassifiedTransactions() {
    return (select(transactions)
          ..where(
            (tbl) =>
                tbl.isDeleted.equals(false) &
                tbl.classificationStatus.isIn(const ['draft', 'unclassified']),
          )
          ..orderBy([
            (tbl) => OrderingTerm(
              expression: tbl.capturedAt,
              mode: OrderingMode.desc,
            ),
          ]))
        .watch();
  }

  Future<Transaction?> getTransactionById(int transactionId) {
    return (select(
      transactions,
    )..where((tbl) => tbl.id.equals(transactionId))).getSingleOrNull();
  }

  Future<SourceApp?> getSourceAppByPackageName(String packageName) {
    return (select(
      sourceApps,
    )..where((tbl) => tbl.packageName.equals(packageName))).getSingleOrNull();
  }

  Future<Transaction?> insertTransactionDraft(
    TransactionsCompanion draft,
  ) async {
    final insertedId = await into(
      transactions,
    ).insert(draft, mode: InsertMode.insertOrIgnore);

    if (insertedId <= 0) {
      return null;
    }

    return getTransactionById(insertedId);
  }

  Future<void> updateTransactionReminderState({
    required int transactionId,
    required String reminderStatus,
    int? reminderNotificationId,
    DateTime? reminderSentAt,
  }) {
    return (update(
      transactions,
    )..where((tbl) => tbl.id.equals(transactionId))).write(
      TransactionsCompanion(
        reminderStatus: Value(reminderStatus),
        reminderNotificationId: Value(reminderNotificationId),
        reminderSentAt: Value(reminderSentAt),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<void> updateTransactionClassification({
    required int transactionId,
    required int categoryId,
    required int amountMinor,
    String? merchantDisplayName,
    String? userNote,
    required bool hasUserEdits,
  }) {
    return (update(
      transactions,
    )..where((tbl) => tbl.id.equals(transactionId))).write(
      TransactionsCompanion(
        categoryId: Value(categoryId),
        amountMinor: Value(amountMinor),
        merchantDisplayName: Value(merchantDisplayName),
        userNote: Value(userNote),
        hasUserEdits: Value(hasUserEdits),
        classificationStatus: const Value('classified'),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<void> ignoreTransaction({
    required int transactionId,
    String? userNote,
    required bool hasUserEdits,
  }) {
    return (update(
      transactions,
    )..where((tbl) => tbl.id.equals(transactionId))).write(
      TransactionsCompanion(
        categoryId: const Value(null),
        userNote: Value(userNote),
        hasUserEdits: Value(hasUserEdits),
        classificationStatus: const Value('ignored'),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<void> markTransactionReminderOpened(int transactionId) {
    return (update(
      transactions,
    )..where((tbl) => tbl.id.equals(transactionId))).write(
      TransactionsCompanion(
        reminderStatus: const Value('opened'),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<List<Transaction>> getTransactionsForDuplicateCheck({
    required String sourcePackageName,
    required DateTime from,
    required DateTime to,
  }) {
    return (select(transactions)
          ..where(
            (tbl) =>
                tbl.isDeleted.equals(false) &
                tbl.sourcePackageName.equals(sourcePackageName) &
                tbl.capturedAt.isBiggerOrEqualValue(from) &
                tbl.capturedAt.isSmallerOrEqualValue(to),
          )
          ..orderBy([
            (tbl) => OrderingTerm(
              expression: tbl.capturedAt,
              mode: OrderingMode.desc,
            ),
          ]))
        .get();
  }

  Future<void> _createPerformanceIndexes() async {
    await customStatement('''
      CREATE INDEX IF NOT EXISTS idx_transactions_status_captured
      ON transactions (classification_status, captured_at DESC)
    ''');
    await customStatement('''
      CREATE INDEX IF NOT EXISTS idx_transactions_category_status
      ON transactions (category_id, classification_status)
    ''');
    await customStatement('''
      CREATE INDEX IF NOT EXISTS idx_transactions_source_status
      ON transactions (source_package_name, classification_status)
    ''');
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final directory = await getApplicationDocumentsDirectory();
    final file = File(p.join(directory.path, 'expense_tracker.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}
