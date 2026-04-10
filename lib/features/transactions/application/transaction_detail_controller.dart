import 'package:expense_tracker/app/providers.dart';
import 'package:expense_tracker/core/database/app_database.dart';
import 'package:expense_tracker/features/transactions/domain/transaction_classification_input.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final transactionDetailControllerProvider = NotifierProvider.autoDispose
    .family<TransactionDetailController, TransactionDetailActionState, int>(
      TransactionDetailController.new,
    );

class TransactionDetailController
    extends AutoDisposeFamilyNotifier<TransactionDetailActionState, int> {
  late final int _transactionId;

  @override
  TransactionDetailActionState build(int arg) {
    _transactionId = arg;
    return const TransactionDetailActionState();
  }

  void clearError() {
    if (state.errorMessage == null) {
      return;
    }

    state = state.copyWith(errorMessage: null);
  }

  Future<Transaction?> saveClassification(
    TransactionClassificationInput input,
  ) async {
    state = state.copyWith(
      isSaving: true,
      isIgnoring: false,
      errorMessage: null,
    );

    try {
      final transaction = await ref
          .read(transactionRepositoryProvider)
          .classifyTransaction(transactionId: _transactionId, input: input);
      if (transaction == null) {
        state = state.copyWith(
          isSaving: false,
          errorMessage: 'The draft could not be found anymore.',
        );
        return null;
      }

      _refreshTransactionViews();
      state = state.copyWith(isSaving: false, errorMessage: null);
      return transaction;
    } catch (_) {
      state = state.copyWith(
        isSaving: false,
        errorMessage: 'The draft could not be saved locally.',
      );
      return null;
    }
  }

  Future<Transaction?> ignoreTransaction({String? userNote}) async {
    state = state.copyWith(
      isSaving: false,
      isIgnoring: true,
      errorMessage: null,
    );

    try {
      final transaction = await ref
          .read(transactionRepositoryProvider)
          .ignoreTransaction(transactionId: _transactionId, userNote: userNote);
      if (transaction == null) {
        state = state.copyWith(
          isIgnoring: false,
          errorMessage: 'The draft could not be found anymore.',
        );
        return null;
      }

      _refreshTransactionViews();
      state = state.copyWith(isIgnoring: false, errorMessage: null);
      return transaction;
    } catch (_) {
      state = state.copyWith(
        isIgnoring: false,
        errorMessage: 'The draft could not be updated locally.',
      );
      return null;
    }
  }

  void _refreshTransactionViews() {
    ref.invalidate(transactionByIdProvider(_transactionId));
    ref.invalidate(unclassifiedTransactionsProvider);
    ref.invalidate(reviewedTransactionsProvider);
    ref.invalidate(allTransactionsProvider);
  }
}

class TransactionDetailActionState {
  const TransactionDetailActionState({
    this.isSaving = false,
    this.isIgnoring = false,
    this.errorMessage,
  });

  final bool isSaving;
  final bool isIgnoring;
  final String? errorMessage;

  bool get isBusy => isSaving || isIgnoring;

  TransactionDetailActionState copyWith({
    bool? isSaving,
    bool? isIgnoring,
    Object? errorMessage = _sentinel,
  }) {
    return TransactionDetailActionState(
      isSaving: isSaving ?? this.isSaving,
      isIgnoring: isIgnoring ?? this.isIgnoring,
      errorMessage: identical(errorMessage, _sentinel)
          ? this.errorMessage
          : errorMessage as String?,
    );
  }
}

const Object _sentinel = Object();
