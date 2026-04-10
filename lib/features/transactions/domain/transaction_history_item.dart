class TransactionHistoryItem {
  const TransactionHistoryItem({
    required this.id,
    required this.amountMinor,
    required this.currencyCode,
    required this.merchantName,
    required this.note,
    required this.occurredAt,
    required this.classificationStatus,
    required this.categoryId,
    required this.categoryName,
    required this.categoryIconName,
    required this.categoryColorValue,
    required this.sourcePackageName,
    required this.sourceLabel,
    required this.hasUserEdits,
  });

  final int id;
  final int? amountMinor;
  final String? currencyCode;
  final String merchantName;
  final String? note;
  final DateTime occurredAt;
  final String classificationStatus;
  final int? categoryId;
  final String categoryName;
  final String categoryIconName;
  final int categoryColorValue;
  final String? sourcePackageName;
  final String sourceLabel;
  final bool hasUserEdits;
}
