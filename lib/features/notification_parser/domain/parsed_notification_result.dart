import 'package:flutter/foundation.dart';

enum ParserStage {
  sourceFilter,
  textAssembly,
  expenseSignalDetection,
  amountExtraction,
  directionClassification,
  merchantExtraction,
  confidenceScoring,
  duplicateDetection,
}

extension ParserStageX on ParserStage {
  String get label {
    switch (this) {
      case ParserStage.sourceFilter:
        return 'Source filter';
      case ParserStage.textAssembly:
        return 'Text assembly';
      case ParserStage.expenseSignalDetection:
        return 'Expense signal';
      case ParserStage.amountExtraction:
        return 'Amount extraction';
      case ParserStage.directionClassification:
        return 'Direction';
      case ParserStage.merchantExtraction:
        return 'Merchant';
      case ParserStage.confidenceScoring:
        return 'Confidence';
      case ParserStage.duplicateDetection:
        return 'Duplicate check';
    }
  }
}

enum ParserOutcome {
  expenseCandidate,
  incomeCandidate,
  uncertainTransaction,
  failedParse,
  ignoredNonTransaction,
}

extension ParserOutcomeX on ParserOutcome {
  String get label {
    switch (this) {
      case ParserOutcome.expenseCandidate:
        return 'Expense candidate';
      case ParserOutcome.incomeCandidate:
        return 'Income alert';
      case ParserOutcome.uncertainTransaction:
        return 'Needs tuning';
      case ParserOutcome.failedParse:
        return 'Failed parse';
      case ParserOutcome.ignoredNonTransaction:
        return 'Ignored';
    }
  }
}

enum TransactionDirection { expense, income, unknown }

extension TransactionDirectionX on TransactionDirection {
  String get label {
    switch (this) {
      case TransactionDirection.expense:
        return 'Expense';
      case TransactionDirection.income:
        return 'Income';
      case TransactionDirection.unknown:
        return 'Unknown';
    }
  }
}

enum DuplicateLikelihood { none, possible, likely }

extension DuplicateLikelihoodX on DuplicateLikelihood {
  String get label {
    switch (this) {
      case DuplicateLikelihood.none:
        return 'Unique';
      case DuplicateLikelihood.possible:
        return 'Possible duplicate';
      case DuplicateLikelihood.likely:
        return 'Likely duplicate';
    }
  }
}

@immutable
class ParserStageTrace {
  ParserStageTrace({
    required this.stage,
    required this.passed,
    required this.summary,
    Map<String, String> details = const <String, String>{},
  }) : details = Map<String, String>.unmodifiable(details);

  final ParserStage stage;
  final bool passed;
  final String summary;
  final Map<String, String> details;
}

@immutable
class ParsedNotificationResult {
  ParsedNotificationResult({
    required this.payloadVersion,
    required this.parserRuleVersion,
    required this.parserProfileId,
    required this.sourcePackageName,
    required this.sourceAppLabel,
    required this.notificationKey,
    required this.notificationTag,
    required this.sourceChannelId,
    required this.postedAt,
    required this.isOngoing,
    required this.rawTitle,
    required this.rawText,
    required this.rawSubText,
    required Map<String, String> rawExtras,
    required this.assembledText,
    required this.normalizedText,
    required this.duplicateFingerprint,
    required this.outcome,
    required this.direction,
    required this.amountMinor,
    required this.currencyCode,
    required this.merchantName,
    required this.baseConfidenceScore,
    required this.confidenceScore,
    required this.duplicateLikelihood,
    required List<int> duplicateTransactionIds,
    required List<ParserStageTrace> stageTraces,
  }) : stageTraces = List<ParserStageTrace>.unmodifiable(stageTraces),
       rawExtras = Map<String, String>.unmodifiable(rawExtras),
       duplicateTransactionIds = List<int>.unmodifiable(
         duplicateTransactionIds,
       );

  final int payloadVersion;
  final String parserRuleVersion;
  final String parserProfileId;
  final String sourcePackageName;
  final String sourceAppLabel;
  final String notificationKey;
  final String? notificationTag;
  final String? sourceChannelId;
  final DateTime postedAt;
  final bool isOngoing;
  final String? rawTitle;
  final String? rawText;
  final String? rawSubText;
  final Map<String, String> rawExtras;
  final String assembledText;
  final String normalizedText;
  final String duplicateFingerprint;
  final ParserOutcome outcome;
  final TransactionDirection direction;
  final int? amountMinor;
  final String? currencyCode;
  final String? merchantName;
  final double baseConfidenceScore;
  final double confidenceScore;
  final DuplicateLikelihood duplicateLikelihood;
  final List<int> duplicateTransactionIds;
  final List<ParserStageTrace> stageTraces;

  bool get isExpenseCandidate => outcome == ParserOutcome.expenseCandidate;

  bool get isFailedParse => outcome == ParserOutcome.failedParse;

  bool get shouldPersistDraft =>
      (isExpenseCandidate ||
          outcome == ParserOutcome.uncertainTransaction ||
          isFailedParse) &&
      duplicateLikelihood != DuplicateLikelihood.likely;

  String get confidenceLabel => '${(confidenceScore * 100).round()}%';

  String get stageSummary {
    for (final trace in stageTraces.reversed) {
      if (!trace.passed) {
        return trace.summary;
      }
    }
    if (stageTraces.isEmpty) {
      return 'No parser diagnostics captured yet.';
    }
    return stageTraces.last.summary;
  }

  String get previewText {
    final source = assembledText.isNotEmpty
        ? assembledText
        : rawText ?? rawTitle ?? normalizedText;
    if (source.length <= 120) {
      return source;
    }
    return '${source.substring(0, 117)}...';
  }

  ParsedNotificationResult withDuplicateResolution({
    required DuplicateLikelihood duplicateLikelihood,
    required List<int> duplicateTransactionIds,
    required double confidenceScore,
    required ParserStageTrace trace,
  }) {
    return ParsedNotificationResult(
      payloadVersion: payloadVersion,
      parserRuleVersion: parserRuleVersion,
      parserProfileId: parserProfileId,
      sourcePackageName: sourcePackageName,
      sourceAppLabel: sourceAppLabel,
      notificationKey: notificationKey,
      notificationTag: notificationTag,
      sourceChannelId: sourceChannelId,
      postedAt: postedAt,
      isOngoing: isOngoing,
      rawTitle: rawTitle,
      rawText: rawText,
      rawSubText: rawSubText,
      rawExtras: rawExtras,
      assembledText: assembledText,
      normalizedText: normalizedText,
      duplicateFingerprint: duplicateFingerprint,
      outcome: outcome,
      direction: direction,
      amountMinor: amountMinor,
      currencyCode: currencyCode,
      merchantName: merchantName,
      baseConfidenceScore: baseConfidenceScore,
      confidenceScore: confidenceScore,
      duplicateLikelihood: duplicateLikelihood,
      duplicateTransactionIds: duplicateTransactionIds,
      stageTraces: <ParserStageTrace>[...stageTraces, trace],
    );
  }
}
