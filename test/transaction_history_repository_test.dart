import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:expense_tracker/core/database/app_database.dart';
import 'package:expense_tracker/features/transactions/data/transaction_history_repository.dart';
import 'package:expense_tracker/features/transactions/domain/transaction_history_filter.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test(
    'history query respects search, category, source, and date filters',
    () async {
      final database = AppDatabase.forTesting(NativeDatabase.memory());
      final repository = TransactionHistoryRepository(
        database,
        nowProvider: () => DateTime(2026, 4, 10, 12),
      );
      addTearDown(database.close);

      final foodCategoryId = await database
          .into(database.categories)
          .insert(
            CategoriesCompanion.insert(
              name: 'Food',
              colorValue: 0xFFE76F51,
              iconName: const Value('restaurant'),
            ),
          );

      final transportCategoryId = await database
          .into(database.categories)
          .insert(
            CategoriesCompanion.insert(
              name: 'Transport',
              colorValue: 0xFF4F7CAC,
              iconName: const Value('directions_car'),
            ),
          );

      final bankSourceId = await database
          .into(database.sourceApps)
          .insert(
            SourceAppsCompanion.insert(
              packageName: 'com.bank.app',
              displayName: 'Bank App',
            ),
          );

      final walletSourceId = await database
          .into(database.sourceApps)
          .insert(
            SourceAppsCompanion.insert(
              packageName: 'com.wallet.app',
              displayName: 'Wallet App',
            ),
          );

      await database.insertTransactionDraft(
        TransactionsCompanion.insert(
          sourceAppId: Value(bankSourceId),
          sourcePackageName: const Value('com.bank.app'),
          sourceAppLabel: const Value('Bank App'),
          notificationFingerprint: const Value('history-1'),
          merchantDisplayName: const Value('Tomoca Bole'),
          amountMinor: const Value(25000),
          currencyCode: const Value('ETB'),
          occurredAt: Value(DateTime(2026, 4, 10, 8)),
          categoryId: Value(foodCategoryId),
          classificationStatus: const Value('classified'),
          userNote: const Value('Breakfast meeting'),
        ),
      );

      await database.insertTransactionDraft(
        TransactionsCompanion.insert(
          sourceAppId: Value(walletSourceId),
          sourcePackageName: const Value('com.wallet.app'),
          sourceAppLabel: const Value('Wallet App'),
          notificationFingerprint: const Value('history-2'),
          merchantDisplayName: const Value('Ride home'),
          amountMinor: const Value(18000),
          currencyCode: const Value('ETB'),
          occurredAt: Value(DateTime(2026, 4, 2, 19)),
          categoryId: Value(transportCategoryId),
          classificationStatus: const Value('ignored'),
          userNote: const Value('Taxi after event'),
        ),
      );

      final filtered = await repository
          .watchTransactions(
            TransactionHistoryFilter(
              searchQuery: 'breakfast',
              searchDraft: 'breakfast',
              categoryId: foodCategoryId,
              sourcePackageName: 'com.bank.app',
              dateFilter: TransactionHistoryDateFilter.month,
            ),
          )
          .first;

      expect(filtered, hasLength(1));
      expect(filtered.single.merchantName, 'Tomoca Bole');
      expect(filtered.single.sourceLabel, 'Bank App');

      final ignoredOnly = await repository
          .watchTransactions(
            const TransactionHistoryFilter(
              sourcePackageName: 'com.wallet.app',
              dateFilter: TransactionHistoryDateFilter.month,
            ),
          )
          .first;

      expect(ignoredOnly, hasLength(1));
      expect(ignoredOnly.single.classificationStatus, 'ignored');
    },
  );
}
