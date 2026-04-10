import 'package:drift/drift.dart';
import 'package:expense_tracker/core/database/app_database.dart';
import 'package:expense_tracker/features/transactions/domain/transaction_history_filter.dart';
import 'package:expense_tracker/features/transactions/domain/transaction_history_item.dart';

class TransactionHistoryRepository {
  TransactionHistoryRepository(
    this._database, {
    DateTime Function()? nowProvider,
  }) : _nowProvider = nowProvider ?? DateTime.now;

  final AppDatabase _database;
  final DateTime Function() _nowProvider;

  Stream<List<TransactionHistoryItem>> watchTransactions(
    TransactionHistoryFilter filter,
  ) {
    final conditions = <String>[
      't.is_deleted = 0',
      "t.classification_status IN ('classified', 'ignored')",
    ];
    final variables = <Variable<Object>>[];

    if (filter.categoryId != null) {
      conditions.add('t.category_id = ?');
      variables.add(Variable.withInt(filter.categoryId!));
    }

    if (filter.sourcePackageName != null &&
        filter.sourcePackageName!.trim().isNotEmpty) {
      conditions.add('t.source_package_name = ?');
      variables.add(Variable.withString(filter.sourcePackageName!.trim()));
    }

    final range = _dateRangeFor(filter.dateFilter, _nowProvider());
    if (range != null) {
      conditions.add('COALESCE(t.occurred_at, t.captured_at) >= ?');
      conditions.add('COALESCE(t.occurred_at, t.captured_at) < ?');
      variables.add(Variable.withDateTime(range.start));
      variables.add(Variable.withDateTime(range.end));
    }

    final normalizedSearch = filter.searchQuery.trim().toLowerCase();
    if (normalizedSearch.isNotEmpty) {
      final pattern = '%$normalizedSearch%';
      conditions.add('''
        (
          LOWER(COALESCE(t.merchant_display_name, '')) LIKE ?
          OR LOWER(COALESCE(t.user_note, '')) LIKE ?
        )
      ''');
      variables.add(Variable.withString(pattern));
      variables.add(Variable.withString(pattern));
    }

    return _database
        .customSelect(
          '''
          SELECT
            t.id,
            t.amount_minor,
            t.currency_code,
            COALESCE(t.merchant_display_name, t.raw_title, 'Saved transaction') AS merchant_name,
            t.user_note,
            COALESCE(t.occurred_at, t.captured_at) AS occurred_at,
            t.classification_status,
            t.category_id,
            COALESCE(c.name, 'Uncategorized') AS category_name,
            COALESCE(c.icon_name, 'category') AS category_icon_name,
            COALESCE(c.color_value, 4285231744) AS category_color_value,
            t.source_package_name,
            COALESCE(sa.display_name, t.source_app_label, t.source_package_name, 'Captured source') AS source_label,
            t.has_user_edits
          FROM transactions t
          LEFT JOIN categories c ON c.id = t.category_id
          LEFT JOIN source_apps sa ON sa.id = t.source_app_id
          WHERE ${conditions.join(' AND ')}
          ORDER BY COALESCE(t.occurred_at, t.captured_at) DESC, t.id DESC
          ''',
          variables: variables,
          readsFrom: {
            _database.transactions,
            _database.categories,
            _database.sourceApps,
          },
        )
        .watch()
        .map(
          (rows) => rows
              .map(
                (row) => TransactionHistoryItem(
                  id: row.data['id'] as int? ?? 0,
                  amountMinor: row.data['amount_minor'] as int?,
                  currencyCode: row.data['currency_code'] as String?,
                  merchantName:
                      row.data['merchant_name'] as String? ??
                      'Saved transaction',
                  note: row.data['user_note'] as String?,
                  occurredAt: _readDateTime(row.data['occurred_at']),
                  classificationStatus:
                      row.data['classification_status'] as String? ??
                      'classified',
                  categoryId: row.data['category_id'] as int?,
                  categoryName:
                      row.data['category_name'] as String? ?? 'Uncategorized',
                  categoryIconName:
                      row.data['category_icon_name'] as String? ?? 'category',
                  categoryColorValue:
                      row.data['category_color_value'] as int? ?? 0xFF6B7280,
                  sourcePackageName: row.data['source_package_name'] as String?,
                  sourceLabel:
                      row.data['source_label'] as String? ?? 'Captured source',
                  hasUserEdits: (row.data['has_user_edits'] as int? ?? 0) == 1,
                ),
              )
              .toList(growable: false),
        );
  }

  _DateRange? _dateRangeFor(
    TransactionHistoryDateFilter filter,
    DateTime anchor,
  ) {
    final startOfDay = DateTime(anchor.year, anchor.month, anchor.day);
    switch (filter) {
      case TransactionHistoryDateFilter.all:
        return null;
      case TransactionHistoryDateFilter.today:
        return _DateRange(
          start: startOfDay,
          end: startOfDay.add(const Duration(days: 1)),
        );
      case TransactionHistoryDateFilter.week:
        final weekStart = startOfDay.subtract(
          Duration(days: startOfDay.weekday - 1),
        );
        return _DateRange(
          start: weekStart,
          end: weekStart.add(const Duration(days: 7)),
        );
      case TransactionHistoryDateFilter.month:
        final monthStart = DateTime(anchor.year, anchor.month);
        final nextMonth = anchor.month == 12
            ? DateTime(anchor.year + 1)
            : DateTime(anchor.year, anchor.month + 1);
        return _DateRange(start: monthStart, end: nextMonth);
    }
  }
}

class _DateRange {
  const _DateRange({required this.start, required this.end});

  final DateTime start;
  final DateTime end;
}

DateTime _readDateTime(Object? value) {
  if (value is DateTime) {
    return value;
  }
  if (value is int) {
    if (value.abs() >= 1000000000000) {
      return DateTime.fromMillisecondsSinceEpoch(value);
    }
    return DateTime.fromMillisecondsSinceEpoch(value * 1000);
  }
  if (value is String) {
    return DateTime.tryParse(value) ?? DateTime.now();
  }
  return DateTime.now();
}
