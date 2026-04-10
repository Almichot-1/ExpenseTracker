class DashboardTotals {
  const DashboardTotals({
    required this.todayTotalMinor,
    required this.weekTotalMinor,
    required this.monthTotalMinor,
    required this.unclassifiedCount,
  });

  final int todayTotalMinor;
  final int weekTotalMinor;
  final int monthTotalMinor;
  final int unclassifiedCount;

  bool get hasSpending =>
      todayTotalMinor > 0 || weekTotalMinor > 0 || monthTotalMinor > 0;
}

class RecentSpendingItem {
  const RecentSpendingItem({
    required this.transactionId,
    required this.amountMinor,
    required this.currencyCode,
    required this.merchantName,
    required this.categoryName,
    required this.sourceLabel,
    required this.occurredAt,
    required this.hasUserEdits,
  });

  final int transactionId;
  final int amountMinor;
  final String? currencyCode;
  final String merchantName;
  final String categoryName;
  final String sourceLabel;
  final DateTime occurredAt;
  final bool hasUserEdits;
}

class TopCategorySummary {
  const TopCategorySummary({
    required this.categoryId,
    required this.categoryName,
    required this.iconName,
    required this.colorValue,
    required this.totalMinor,
    required this.transactionCount,
  });

  final int? categoryId;
  final String categoryName;
  final String iconName;
  final int colorValue;
  final int totalMinor;
  final int transactionCount;
}
