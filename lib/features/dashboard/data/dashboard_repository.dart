import 'package:drift/drift.dart';
import 'package:expense_tracker/core/database/app_database.dart';
import 'package:expense_tracker/features/dashboard/domain/dashboard_summary.dart';

class DashboardRepository {
  DashboardRepository(this._database);

  final AppDatabase _database;

  Stream<DashboardTotals> watchDashboardTotals({DateTime? now}) {
    final anchor = now ?? DateTime.now();
    final todayStart = DateTime(anchor.year, anchor.month, anchor.day);
    final weekStart = todayStart.subtract(
      Duration(days: todayStart.weekday - 1),
    );
    final monthStart = DateTime(anchor.year, anchor.month);

    return _database
        .customSelect(
          '''
          SELECT
            COALESCE((
              SELECT SUM(t.amount_minor)
              FROM transactions t
              WHERE ${_classifiedSpendingWhere('t')}
                AND COALESCE(t.occurred_at, t.captured_at) >= ?
            ), 0) AS today_total_minor,
            COALESCE((
              SELECT SUM(t.amount_minor)
              FROM transactions t
              WHERE ${_classifiedSpendingWhere('t')}
                AND COALESCE(t.occurred_at, t.captured_at) >= ?
            ), 0) AS week_total_minor,
            COALESCE((
              SELECT SUM(t.amount_minor)
              FROM transactions t
              WHERE ${_classifiedSpendingWhere('t')}
                AND COALESCE(t.occurred_at, t.captured_at) >= ?
            ), 0) AS month_total_minor,
            (
              SELECT COUNT(*)
              FROM transactions q
              WHERE q.is_deleted = 0
                AND q.classification_status IN ('draft', 'unclassified')
            ) AS unclassified_count
          ''',
          variables: [
            Variable.withDateTime(todayStart),
            Variable.withDateTime(weekStart),
            Variable.withDateTime(monthStart),
          ],
          readsFrom: {_database.transactions},
        )
        .watchSingle()
        .map(
          (row) => DashboardTotals(
            todayTotalMinor: row.data['today_total_minor'] as int? ?? 0,
            weekTotalMinor: row.data['week_total_minor'] as int? ?? 0,
            monthTotalMinor: row.data['month_total_minor'] as int? ?? 0,
            unclassifiedCount: row.data['unclassified_count'] as int? ?? 0,
          ),
        );
  }

  Stream<List<RecentSpendingItem>> watchRecentSpending({int limit = 5}) {
    return _database
        .customSelect(
          '''
          SELECT
            t.id,
            t.amount_minor,
            t.currency_code,
            COALESCE(t.merchant_display_name, t.raw_title, 'Saved expense') AS merchant_name,
            COALESCE(c.name, 'Uncategorized') AS category_name,
            COALESCE(sa.display_name, t.source_app_label, t.source_package_name, 'Captured source') AS source_label,
            COALESCE(t.occurred_at, t.captured_at) AS occurred_at,
            t.has_user_edits
          FROM transactions t
          LEFT JOIN categories c ON c.id = t.category_id
          LEFT JOIN source_apps sa ON sa.id = t.source_app_id
          WHERE ${_classifiedSpendingWhere('t')}
          ORDER BY COALESCE(t.occurred_at, t.captured_at) DESC, t.id DESC
          LIMIT ?
          ''',
          variables: [Variable.withInt(limit)],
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
                (row) => RecentSpendingItem(
                  transactionId: row.data['id'] as int? ?? 0,
                  amountMinor: row.data['amount_minor'] as int? ?? 0,
                  currencyCode: row.data['currency_code'] as String?,
                  merchantName:
                      row.data['merchant_name'] as String? ?? 'Saved expense',
                  categoryName:
                      row.data['category_name'] as String? ?? 'Uncategorized',
                  sourceLabel:
                      row.data['source_label'] as String? ?? 'Captured source',
                  occurredAt: _readDateTime(row.data['occurred_at']),
                  hasUserEdits: (row.data['has_user_edits'] as int? ?? 0) == 1,
                ),
              )
              .toList(growable: false),
        );
  }

  Stream<List<TopCategorySummary>> watchTopCategories({int limit = 4}) {
    return _database
        .customSelect(
          '''
          SELECT
            c.id AS category_id,
            COALESCE(c.name, 'Uncategorized') AS category_name,
            COALESCE(c.icon_name, 'category') AS icon_name,
            COALESCE(c.color_value, 4285231744) AS color_value,
            SUM(t.amount_minor) AS total_minor,
            COUNT(t.id) AS transaction_count
          FROM transactions t
          LEFT JOIN categories c ON c.id = t.category_id
          WHERE ${_classifiedSpendingWhere('t')}
          GROUP BY c.id, c.name, c.icon_name, c.color_value
          ORDER BY total_minor DESC, transaction_count DESC
          LIMIT ?
          ''',
          variables: [Variable.withInt(limit)],
          readsFrom: {_database.transactions, _database.categories},
        )
        .watch()
        .map(
          (rows) => rows
              .map(
                (row) => TopCategorySummary(
                  categoryId: row.data['category_id'] as int?,
                  categoryName:
                      row.data['category_name'] as String? ?? 'Uncategorized',
                  iconName: row.data['icon_name'] as String? ?? 'category',
                  colorValue: row.data['color_value'] as int? ?? 0xFF6B7280,
                  totalMinor: row.data['total_minor'] as int? ?? 0,
                  transactionCount: row.data['transaction_count'] as int? ?? 0,
                ),
              )
              .toList(growable: false),
        );
  }

  String _classifiedSpendingWhere(String alias) {
    return '''
      $alias.is_deleted = 0
      AND $alias.classification_status = 'classified'
      AND COALESCE($alias.reminder_status, '') != 'suppressedDuplicate'
      AND $alias.amount_minor IS NOT NULL
    ''';
  }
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
