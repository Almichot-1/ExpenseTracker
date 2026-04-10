import 'dart:convert';

import 'package:expense_tracker/core/database/app_database.dart';
import 'package:expense_tracker/features/notification_parser/domain/parsed_notification_result.dart';
import 'package:expense_tracker/features/transactions/domain/transaction_classification_input.dart';
import 'package:expense_tracker/features/transactions/domain/transaction_lifecycle.dart';
import 'package:drift/drift.dart';

class TransactionRepository {
  TransactionRepository(this._database);

  final AppDatabase _database;

  Stream<List<Transaction>> watchActiveTransactions() {
    return _database.watchActiveTransactions();
  }

  Stream<List<Transaction>> watchReviewedTransactions() {
    return _database.watchReviewedTransactions();
  }

  Stream<List<Transaction>> watchUnclassifiedTransactions() {
    return _database.watchUnclassifiedTransactions();
  }

  Future<Transaction?> fetchById(int transactionId) {
    return _database.getTransactionById(transactionId);
  }

  Future<List<Transaction>> findForDuplicateCheck({
    required String sourcePackageName,
    required DateTime from,
    required DateTime to,
  }) {
    return _database.getTransactionsForDuplicateCheck(
      sourcePackageName: sourcePackageName,
      from: from,
      to: to,
    );
  }

  Future<Transaction?> createDraftFromParsedResult(
    ParsedNotificationResult result, {
    required TransactionReminderStatus reminderStatus,
  }) async {
    final sourceApp = result.sourcePackageName.isEmpty
        ? null
        : await _database.getSourceAppByPackageName(result.sourcePackageName);

    return _database.insertTransactionDraft(
      TransactionsCompanion(
        sourceAppId: Value(sourceApp?.id),
        sourcePackageName: Value(
          result.sourcePackageName.isEmpty ? null : result.sourcePackageName,
        ),
        sourceAppLabel: Value(
          result.sourceAppLabel.isEmpty ? null : result.sourceAppLabel,
        ),
        sourceNotificationKey: Value(
          result.notificationKey.isEmpty ? null : result.notificationKey,
        ),
        sourceNotificationTag: Value(result.notificationTag),
        payloadVersion: Value(result.payloadVersion),
        sourceChannelId: Value(result.sourceChannelId),
        sourceIsOngoing: Value(result.isOngoing),
        notificationFingerprint: Value(
          result.duplicateFingerprint.isEmpty
              ? null
              : result.duplicateFingerprint,
        ),
        rawTitle: Value(result.rawTitle),
        rawBody: Value(result.rawText),
        rawSubText: Value(result.rawSubText),
        rawExtrasJson: Value(
          result.rawExtras.isEmpty ? null : jsonEncode(result.rawExtras),
        ),
        normalizedText: Value(
          result.normalizedText.isEmpty ? null : result.normalizedText,
        ),
        merchantDisplayName: Value(result.merchantName),
        amountMinor: Value(result.amountMinor),
        currencyCode: Value(result.currencyCode),
        occurredAt: Value(result.postedAt),
        parseStatus: Value(_parseStatusFor(result).storageValue),
        classificationStatus: Value(
          TransactionClassificationStatus.draft.storageValue,
        ),
        reminderStatus: Value(reminderStatus.storageValue),
        parseRuleVersion: Value(result.parserRuleVersion),
        parserProfileId: Value(result.parserProfileId),
        parserOutcome: Value(result.outcome.name),
        parserConfidence: Value(result.confidenceScore),
        parserNotes: Value(result.stageSummary),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<void> updateReminderState({
    required int transactionId,
    required TransactionReminderStatus reminderStatus,
    int? reminderNotificationId,
    DateTime? reminderSentAt,
  }) {
    return _database.updateTransactionReminderState(
      transactionId: transactionId,
      reminderStatus: reminderStatus.storageValue,
      reminderNotificationId: reminderNotificationId,
      reminderSentAt: reminderSentAt,
    );
  }

  Future<void> markReminderOpened(int transactionId) {
    return _database.markTransactionReminderOpened(transactionId);
  }

  Future<Transaction?> classifyTransaction({
    required int transactionId,
    required TransactionClassificationInput input,
  }) async {
    final existing = await fetchById(transactionId);
    if (existing == null) {
      return null;
    }

    final normalizedMerchant = normalizeOptionalTransactionText(
      input.merchantName,
    );
    final normalizedNote = normalizeOptionalTransactionText(input.userNote);

    await _database.updateTransactionClassification(
      transactionId: transactionId,
      categoryId: input.categoryId,
      amountMinor: input.amountMinor,
      merchantDisplayName: normalizedMerchant,
      userNote: normalizedNote,
      hasUserEdits:
          existing.hasUserEdits ||
          _didUserEditTransactionFields(
            transaction: existing,
            amountMinor: input.amountMinor,
            merchantName: normalizedMerchant,
            userNote: normalizedNote,
          ),
    );

    return fetchById(transactionId);
  }

  Future<Transaction?> ignoreTransaction({
    required int transactionId,
    String? userNote,
  }) async {
    final existing = await fetchById(transactionId);
    if (existing == null) {
      return null;
    }

    final normalizedNote = normalizeOptionalTransactionText(userNote);
    await _database.ignoreTransaction(
      transactionId: transactionId,
      userNote: normalizedNote,
      hasUserEdits:
          existing.hasUserEdits ||
          _normalizeStoredText(existing.userNote) != normalizedNote,
    );

    return fetchById(transactionId);
  }

  TransactionParseStatus _parseStatusFor(ParsedNotificationResult result) {
    switch (result.outcome) {
      case ParserOutcome.expenseCandidate:
        return TransactionParseStatus.parsedExpense;
      case ParserOutcome.uncertainTransaction:
        return TransactionParseStatus.needsReview;
      case ParserOutcome.failedParse:
        return TransactionParseStatus.failedParse;
      case ParserOutcome.incomeCandidate:
      case ParserOutcome.ignoredNonTransaction:
        return TransactionParseStatus.ignored;
    }
  }

  bool _didUserEditTransactionFields({
    required Transaction transaction,
    required int amountMinor,
    required String? merchantName,
    required String? userNote,
  }) {
    return transaction.amountMinor != amountMinor ||
        _normalizeStoredText(transaction.merchantDisplayName) != merchantName ||
        _normalizeStoredText(transaction.userNote) != userNote;
  }

  String? _normalizeStoredText(String? value) {
    return normalizeOptionalTransactionText(value);
  }
}
