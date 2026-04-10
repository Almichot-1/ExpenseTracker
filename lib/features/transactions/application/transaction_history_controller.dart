import 'dart:async';

import 'package:expense_tracker/features/transactions/domain/transaction_history_filter.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final transactionHistoryControllerProvider =
    NotifierProvider.autoDispose<
      TransactionHistoryController,
      TransactionHistoryFilter
    >(TransactionHistoryController.new);

class TransactionHistoryController
    extends AutoDisposeNotifier<TransactionHistoryFilter> {
  Timer? _searchDebounce;

  @override
  TransactionHistoryFilter build() {
    ref.onDispose(() {
      _searchDebounce?.cancel();
    });
    return const TransactionHistoryFilter();
  }

  void setSearchDraft(String value) {
    final normalizedDraft = value.trimLeft();
    state = state.copyWith(searchDraft: normalizedDraft);

    _searchDebounce?.cancel();
    _searchDebounce = Timer(const Duration(milliseconds: 250), () {
      state = state.copyWith(searchQuery: normalizedDraft.trim());
    });
  }

  void setCategory(int? categoryId) {
    state = state.copyWith(categoryId: categoryId);
  }

  void setSourcePackage(String? sourcePackageName) {
    state = state.copyWith(sourcePackageName: sourcePackageName);
  }

  void setDateFilter(TransactionHistoryDateFilter dateFilter) {
    state = state.copyWith(dateFilter: dateFilter);
  }

  void clearFilters() {
    _searchDebounce?.cancel();
    state = const TransactionHistoryFilter();
  }
}
