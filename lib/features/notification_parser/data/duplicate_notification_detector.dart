import 'package:expense_tracker/features/notification_parser/domain/parsed_notification_result.dart';

class DuplicateComparableNotification {
  const DuplicateComparableNotification({
    required this.transactionId,
    required this.sourcePackageName,
    required this.notificationKey,
    required this.notificationTag,
    required this.duplicateFingerprint,
    required this.normalizedText,
    required this.amountMinor,
    required this.merchantName,
    required this.occurredAt,
  });

  final int? transactionId;
  final String sourcePackageName;
  final String? notificationKey;
  final String? notificationTag;
  final String? duplicateFingerprint;
  final String normalizedText;
  final int? amountMinor;
  final String? merchantName;
  final DateTime occurredAt;
}

class DuplicateCheckResult {
  const DuplicateCheckResult({
    required this.likelihood,
    required this.duplicateTransactionIds,
    required this.summary,
    required this.details,
    required this.confidencePenalty,
  });

  final DuplicateLikelihood likelihood;
  final List<int> duplicateTransactionIds;
  final String summary;
  final Map<String, String> details;
  final double confidencePenalty;
}

class DuplicateNotificationDetector {
  static const Duration _maxWindow = Duration(minutes: 15);
  static const Duration _likelyWindow = Duration(minutes: 5);
  static const Duration _possibleWindow = Duration(minutes: 2);

  DuplicateCheckResult detect({
    required ParsedNotificationResult candidate,
    required Iterable<DuplicateComparableNotification> persistedTransactions,
    required Iterable<ParsedNotificationResult> recentResults,
  }) {
    DuplicateLikelihood likelihood = DuplicateLikelihood.none;
    final duplicateTransactionIds = <int>{};
    String summary =
        'No close duplicates found in the recent comparison window.';
    Map<String, String> details = const <String, String>{};

    void consider({
      required DuplicateComparableNotification comparable,
      required bool isPersisted,
    }) {
      if (candidate.sourcePackageName != comparable.sourcePackageName) {
        return;
      }

      final age = candidate.postedAt.difference(comparable.occurredAt).abs();
      if (age > _maxWindow) {
        return;
      }

      final sameNotificationKey =
          candidate.notificationKey.isNotEmpty &&
          comparable.notificationKey != null &&
          candidate.notificationKey == comparable.notificationKey;
      final sameTag =
          candidate.notificationTag != null &&
          comparable.notificationTag != null &&
          candidate.notificationTag == comparable.notificationTag;
      final sameFingerprint =
          candidate.duplicateFingerprint.isNotEmpty &&
          comparable.duplicateFingerprint != null &&
          candidate.duplicateFingerprint == comparable.duplicateFingerprint;
      final sameAmount =
          candidate.amountMinor != null &&
          comparable.amountMinor != null &&
          candidate.amountMinor == comparable.amountMinor;
      final sameText =
          candidate.normalizedText.isNotEmpty &&
          comparable.normalizedText.isNotEmpty &&
          candidate.normalizedText == comparable.normalizedText;
      final sameMerchant =
          candidate.merchantName != null &&
          comparable.merchantName != null &&
          candidate.merchantName!.toLowerCase() ==
              comparable.merchantName!.toLowerCase();

      DuplicateLikelihood? matchLikelihood;
      String? matchSummary;

      if (sameNotificationKey && age <= _maxWindow) {
        matchLikelihood = DuplicateLikelihood.likely;
        matchSummary = 'Same notification key seen again within 15 minutes.';
      } else if (sameFingerprint && age <= _likelyWindow) {
        matchLikelihood = DuplicateLikelihood.likely;
        matchSummary =
            'Same normalized fingerprint and amount seen within 5 minutes.';
      } else if (sameAmount && sameText && age <= _likelyWindow) {
        matchLikelihood = DuplicateLikelihood.likely;
        matchSummary =
            'Same source, amount, and normalized text seen within 5 minutes.';
      } else if (sameTag && sameAmount && age <= _possibleWindow) {
        matchLikelihood = DuplicateLikelihood.possible;
        matchSummary = 'Same source tag and amount seen within 2 minutes.';
      } else if (sameAmount && sameMerchant && age <= _possibleWindow) {
        matchLikelihood = DuplicateLikelihood.possible;
        matchSummary = 'Same amount and merchant seen within 2 minutes.';
      }

      if (matchLikelihood == null) {
        return;
      }

      if (isPersisted && comparable.transactionId != null) {
        duplicateTransactionIds.add(comparable.transactionId!);
      }

      if (matchLikelihood.index > likelihood.index) {
        likelihood = matchLikelihood;
        summary = matchSummary!;
        details = <String, String>{
          'comparisonWindow': '${age.inSeconds}s',
          'matchedPersistedTransaction': isPersisted.toString(),
          'sameNotificationKey': sameNotificationKey.toString(),
          'sameTag': sameTag.toString(),
          'sameFingerprint': sameFingerprint.toString(),
          'sameAmount': sameAmount.toString(),
          'sameText': sameText.toString(),
          'sameMerchant': sameMerchant.toString(),
        };
      }
    }

    for (final persisted in persistedTransactions) {
      consider(comparable: persisted, isPersisted: true);
    }
    for (final recent in recentResults) {
      consider(
        comparable: DuplicateComparableNotification(
          transactionId: null,
          sourcePackageName: recent.sourcePackageName,
          notificationKey: recent.notificationKey,
          notificationTag: recent.notificationTag,
          duplicateFingerprint: recent.duplicateFingerprint,
          normalizedText: recent.normalizedText,
          amountMinor: recent.amountMinor,
          merchantName: recent.merchantName,
          occurredAt: recent.postedAt,
        ),
        isPersisted: false,
      );
    }

    final confidencePenalty = switch (likelihood) {
      DuplicateLikelihood.none => 0.0,
      DuplicateLikelihood.possible => 0.12,
      DuplicateLikelihood.likely => 0.28,
    };

    return DuplicateCheckResult(
      likelihood: likelihood,
      duplicateTransactionIds: duplicateTransactionIds.toList(growable: false),
      summary: summary,
      details: details,
      confidencePenalty: confidencePenalty,
    );
  }
}
