enum TransactionHistoryDateFilter {
  all('All time'),
  today('Today'),
  week('This week'),
  month('This month');

  const TransactionHistoryDateFilter(this.label);

  final String label;
}

class TransactionHistoryFilter {
  const TransactionHistoryFilter({
    this.searchDraft = '',
    this.searchQuery = '',
    this.categoryId,
    this.sourcePackageName,
    this.dateFilter = TransactionHistoryDateFilter.all,
  });

  final String searchDraft;
  final String searchQuery;
  final int? categoryId;
  final String? sourcePackageName;
  final TransactionHistoryDateFilter dateFilter;

  bool get hasActiveFilters =>
      searchQuery.isNotEmpty ||
      categoryId != null ||
      sourcePackageName != null ||
      dateFilter != TransactionHistoryDateFilter.all;

  TransactionHistoryFilter copyWith({
    String? searchDraft,
    String? searchQuery,
    Object? categoryId = _sentinel,
    Object? sourcePackageName = _sentinel,
    TransactionHistoryDateFilter? dateFilter,
  }) {
    return TransactionHistoryFilter(
      searchDraft: searchDraft ?? this.searchDraft,
      searchQuery: searchQuery ?? this.searchQuery,
      categoryId: identical(categoryId, _sentinel)
          ? this.categoryId
          : categoryId as int?,
      sourcePackageName: identical(sourcePackageName, _sentinel)
          ? this.sourcePackageName
          : sourcePackageName as String?,
      dateFilter: dateFilter ?? this.dateFilter,
    );
  }
}

const Object _sentinel = Object();
