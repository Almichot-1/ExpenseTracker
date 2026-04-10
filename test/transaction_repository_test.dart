import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:expense_tracker/core/database/app_database.dart';
import 'package:expense_tracker/features/transactions/data/transaction_repository.dart';
import 'package:expense_tracker/features/transactions/domain/transaction_classification_input.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test(
    'classifying a draft persists the category and keeps hasUserEdits false when parsed values stay unchanged',
    () async {
      final database = AppDatabase.forTesting(NativeDatabase.memory());
      final repository = TransactionRepository(database);
      addTearDown(database.close);

      final draft = await _insertDraft(database);
      final categoryId = await _insertCategory(database, name: 'Food');

      final updated = await repository.classifyTransaction(
        transactionId: draft.id,
        input: TransactionClassificationInput(
          categoryId: categoryId,
          amountMinor: 25000,
          merchantName: 'Tomoca Bole',
        ),
      );

      expect(updated, isNotNull);
      expect(updated!.classificationStatus, 'classified');
      expect(updated.categoryId, categoryId);
      expect(updated.hasUserEdits, isFalse);
    },
  );

  test(
    'classifying a draft marks hasUserEdits when the amount or note changes',
    () async {
      final database = AppDatabase.forTesting(NativeDatabase.memory());
      final repository = TransactionRepository(database);
      addTearDown(database.close);

      final draft = await _insertDraft(database);
      final categoryId = await _insertCategory(database, name: 'Transport');

      final updated = await repository.classifyTransaction(
        transactionId: draft.id,
        input: TransactionClassificationInput(
          categoryId: categoryId,
          amountMinor: 31500,
          merchantName: 'Tomoca Bole',
          userNote: 'Shared lunch with Hana',
        ),
      );

      expect(updated, isNotNull);
      expect(updated!.amountMinor, 31500);
      expect(updated.userNote, 'Shared lunch with Hana');
      expect(updated.hasUserEdits, isTrue);
    },
  );

  test(
    'ignoring a draft persists the ignored state and removes it from the unclassified queue',
    () async {
      final database = AppDatabase.forTesting(NativeDatabase.memory());
      final repository = TransactionRepository(database);
      addTearDown(database.close);

      final draft = await _insertDraft(database);

      final updated = await repository.ignoreTransaction(
        transactionId: draft.id,
        userNote: 'Promotional credit alert',
      );

      final queue = await database.watchUnclassifiedTransactions().first;

      expect(updated, isNotNull);
      expect(updated!.classificationStatus, 'ignored');
      expect(updated.userNote, 'Promotional credit alert');
      expect(updated.hasUserEdits, isTrue);
      expect(queue, isEmpty);
    },
  );
}

Future<Transaction> _insertDraft(AppDatabase database) async {
  final inserted = await database.insertTransactionDraft(
    TransactionsCompanion.insert(
      sourcePackageName: const Value('com.bank.app'),
      sourceAppLabel: const Value('Bank App'),
      sourceNotificationKey: const Value('bank|tx|1'),
      notificationFingerprint: const Value('fingerprint-1'),
      rawTitle: const Value('Card purchase'),
      rawBody: const Value(
        'Your account was debited ETB 250.00 purchase at Tomoca Bole',
      ),
      normalizedText: const Value(
        'your account was debited etb 250.00 purchase at tomoca bole',
      ),
      merchantDisplayName: const Value('Tomoca Bole'),
      amountMinor: const Value(25000),
      currencyCode: const Value('ETB'),
      occurredAt: Value(DateTime(2026, 4, 10, 9, 0)),
      parseStatus: const Value('parsed_expense'),
      classificationStatus: const Value('draft'),
      reminderStatus: const Value('posted'),
    ),
  );

  expect(inserted, isNotNull);
  return inserted!;
}

Future<int> _insertCategory(AppDatabase database, {required String name}) {
  return database
      .into(database.categories)
      .insert(
        CategoriesCompanion.insert(
          name: name,
          colorValue: 0xFFE76F51,
          iconName: const Value('restaurant'),
        ),
      );
}
