import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:expense_tracker/core/database/app_database.dart';
import 'package:expense_tracker/features/dashboard/data/dashboard_repository.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test(
    'dashboard totals and summaries only include classified non-duplicate spending',
    () async {
      final database = AppDatabase.forTesting(NativeDatabase.memory());
      final repository = DashboardRepository(database);
      addTearDown(database.close);

      final categoryId = await database
          .into(database.categories)
          .insert(
            CategoriesCompanion.insert(
              name: 'Food',
              colorValue: 0xFFE76F51,
              iconName: const Value('restaurant'),
            ),
          );

      final sourceId = await database
          .into(database.sourceApps)
          .insert(
            SourceAppsCompanion.insert(
              packageName: 'com.bank.app',
              displayName: 'Bank App',
            ),
          );

      await database.insertTransactionDraft(
        TransactionsCompanion.insert(
          sourceAppId: Value(sourceId),
          sourcePackageName: const Value('com.bank.app'),
          sourceAppLabel: const Value('Bank App'),
          notificationFingerprint: const Value('fp-1'),
          merchantDisplayName: const Value('Tomoca'),
          amountMinor: const Value(25000),
          currencyCode: const Value('ETB'),
          occurredAt: Value(DateTime(2026, 4, 10, 9)),
          categoryId: Value(categoryId),
          classificationStatus: const Value('classified'),
          reminderStatus: const Value('posted'),
        ),
      );

      await database.insertTransactionDraft(
        TransactionsCompanion.insert(
          sourceAppId: Value(sourceId),
          sourcePackageName: const Value('com.bank.app'),
          sourceAppLabel: const Value('Bank App'),
          notificationFingerprint: const Value('fp-2'),
          merchantDisplayName: const Value('Fuel stop'),
          amountMinor: const Value(15000),
          currencyCode: const Value('ETB'),
          occurredAt: Value(DateTime(2026, 4, 8, 18)),
          categoryId: Value(categoryId),
          classificationStatus: const Value('classified'),
          reminderStatus: const Value('posted'),
        ),
      );

      await database.insertTransactionDraft(
        TransactionsCompanion.insert(
          sourceAppId: Value(sourceId),
          sourcePackageName: const Value('com.bank.app'),
          sourceAppLabel: const Value('Bank App'),
          notificationFingerprint: const Value('fp-3'),
          merchantDisplayName: const Value('Possible duplicate'),
          amountMinor: const Value(99900),
          currencyCode: const Value('ETB'),
          occurredAt: Value(DateTime(2026, 4, 10, 10)),
          categoryId: Value(categoryId),
          classificationStatus: const Value('classified'),
          reminderStatus: const Value('suppressedDuplicate'),
        ),
      );

      await database.insertTransactionDraft(
        TransactionsCompanion.insert(
          sourceAppId: Value(sourceId),
          sourcePackageName: const Value('com.bank.app'),
          sourceAppLabel: const Value('Bank App'),
          notificationFingerprint: const Value('fp-4'),
          merchantDisplayName: const Value('Queue draft'),
          amountMinor: const Value(7000),
          currencyCode: const Value('ETB'),
          occurredAt: Value(DateTime(2026, 4, 10, 11)),
          categoryId: Value(categoryId),
          classificationStatus: const Value('draft'),
          reminderStatus: const Value('posted'),
        ),
      );

      final totals = await repository
          .watchDashboardTotals(now: DateTime(2026, 4, 10, 12))
          .first;
      final recent = await repository.watchRecentSpending().first;
      final topCategories = await repository.watchTopCategories().first;

      expect(totals.todayTotalMinor, 25000);
      expect(totals.weekTotalMinor, 40000);
      expect(totals.monthTotalMinor, 40000);
      expect(totals.unclassifiedCount, 1);
      expect(recent, hasLength(2));
      expect(topCategories.single.totalMinor, 40000);
      expect(topCategories.single.transactionCount, 2);
    },
  );
}
