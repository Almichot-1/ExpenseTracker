import 'package:expense_tracker/features/notification_bridge/domain/normalized_notification_event.dart';
import 'package:expense_tracker/features/notification_parser/data/amount_extractor.dart';
import 'package:expense_tracker/features/notification_parser/data/notification_text_assembler.dart';
import 'package:expense_tracker/features/notification_parser/data/parser_profile_registry.dart';
import 'package:expense_tracker/features/notification_parser/domain/parsed_notification_result.dart';
import 'package:expense_tracker/features/notification_parser/domain/parser_profile.dart';

class ExpenseNotificationParser {
  ExpenseNotificationParser({
    NotificationTextAssembler? textAssembler,
    AmountExtractor? amountExtractor,
    ParserProfileRegistry? profileRegistry,
  }) : _textAssembler = textAssembler ?? NotificationTextAssembler(),
       _amountExtractor = amountExtractor ?? AmountExtractor(),
       _profileRegistry = profileRegistry ?? ParserProfileRegistry();

  static const String parserRuleVersion = 'phase4.v1';

  final NotificationTextAssembler _textAssembler;
  final AmountExtractor _amountExtractor;
  final ParserProfileRegistry _profileRegistry;

  ParsedNotificationResult parse({
    required NormalizedNotificationEvent event,
    required Set<String> enabledPackages,
  }) {
    final profile = _profileRegistry.selectProfile(event);
    final traces = <ParserStageTrace>[];

    final sourcePass =
        event.isPayloadVersionSupported &&
        event.packageName.isNotEmpty &&
        enabledPackages.contains(event.packageName);
    traces.add(
      ParserStageTrace(
        stage: ParserStage.sourceFilter,
        passed: sourcePass,
        summary: sourcePass
            ? 'Accepted source ${event.packageName} for parsing.'
            : 'Skipped because the source package is not enabled or the payload version is unsupported.',
        details: <String, String>{
          'profileId': profile.id,
          'payloadVersion': '${event.payloadVersion}',
          'enabledSource': enabledPackages
              .contains(event.packageName)
              .toString(),
          'isOngoing': event.isOngoing.toString(),
        },
      ),
    );

    if (!sourcePass) {
      return ParsedNotificationResult(
        payloadVersion: event.payloadVersion,
        parserRuleVersion: parserRuleVersion,
        parserProfileId: profile.id,
        sourcePackageName: event.packageName,
        sourceAppLabel: event.appLabel,
        notificationKey: event.notificationKey,
        notificationTag: event.tag,
        sourceChannelId: event.channelId,
        postedAt: event.postedAt,
        isOngoing: event.isOngoing,
        rawTitle: event.title,
        rawText: event.text,
        rawSubText: event.subText,
        rawExtras: event.extras,
        assembledText: '',
        normalizedText: '',
        duplicateFingerprint: _buildFingerprint(
          sourcePackageName: event.packageName,
          amountMinor: null,
          normalizedText: '',
          merchantName: null,
        ),
        outcome: ParserOutcome.ignoredNonTransaction,
        direction: TransactionDirection.unknown,
        amountMinor: null,
        currencyCode: null,
        merchantName: null,
        baseConfidenceScore: 0,
        confidenceScore: 0,
        duplicateLikelihood: DuplicateLikelihood.none,
        duplicateTransactionIds: const <int>[],
        stageTraces: traces,
      );
    }

    final textAssembly = _textAssembler.assemble(event);
    traces.add(
      ParserStageTrace(
        stage: ParserStage.textAssembly,
        passed: textAssembly.normalizedText.isNotEmpty,
        summary: textAssembly.normalizedText.isNotEmpty
            ? 'Assembled ${textAssembly.segments.length} text segment(s) for parser rules.'
            : 'No readable text remained after normalized assembly.',
        details: <String, String>{
          'segmentCount': '${textAssembly.segments.length}',
          'extraKeys': textAssembly.includedExtraKeys.join(', '),
        },
      ),
    );

    final signal = _detectSignals(
      text: textAssembly.normalizedText,
      profile: profile,
      isOngoing: event.isOngoing,
    );
    traces.add(
      ParserStageTrace(
        stage: ParserStage.expenseSignalDetection,
        passed: signal.isTransactionLikely,
        summary: signal.summary,
        details: <String, String>{
          'transactionKeywords': signal.transactionMatches.join(', '),
          'expenseKeywords': signal.expenseMatches.join(', '),
          'incomeKeywords': signal.incomeMatches.join(', '),
          'suppressionKeywords': signal.suppressionMatches.join(', '),
          'score': '${signal.score}',
        },
      ),
    );

    final amount = _amountExtractor.extract(
      text: textAssembly.assembledText,
      profile: profile,
    );
    traces.add(
      ParserStageTrace(
        stage: ParserStage.amountExtraction,
        passed: amount != null,
        summary: amount != null
            ? 'Extracted ${amount.currencyCode} ${(amount.amountMinor / 100).toStringAsFixed(2)} from the assembled text.'
            : 'No amount matched the supported money patterns yet.',
        details: <String, String>{
          'matchedText': amount?.matchedText ?? '',
          'contextScore': '${amount?.contextScore ?? 0}',
        },
      ),
    );

    final direction = _classifyDirection(
      text: textAssembly.normalizedText,
      profile: profile,
      signal: signal,
    );
    traces.add(
      ParserStageTrace(
        stage: ParserStage.directionClassification,
        passed: direction.direction != TransactionDirection.unknown,
        summary: direction.summary,
        details: <String, String>{
          'expenseScore': '${direction.expenseScore}',
          'incomeScore': '${direction.incomeScore}',
        },
      ),
    );

    final merchant = _extractMerchant(
      assembledText: textAssembly.assembledText,
      title: event.title,
      direction: direction.direction,
      profile: profile,
    );
    traces.add(
      ParserStageTrace(
        stage: ParserStage.merchantExtraction,
        passed: merchant != null,
        summary: merchant != null
            ? 'Merchant heuristic selected "$merchant".'
            : 'No stable merchant name could be isolated from the notification text.',
      ),
    );

    final baseConfidence = _scoreConfidence(
      signal: signal,
      amount: amount,
      direction: direction.direction,
      merchant: merchant,
      profile: profile,
    );
    traces.add(
      ParserStageTrace(
        stage: ParserStage.confidenceScoring,
        passed: baseConfidence >= 0.5,
        summary:
            'Base confidence settled at ${(baseConfidence * 100).round()}% before duplicate checks.',
        details: <String, String>{
          'profileId': profile.id,
          'direction': direction.direction.label,
        },
      ),
    );

    final outcome = _deriveOutcome(
      signal: signal,
      amount: amount,
      direction: direction.direction,
    );

    return ParsedNotificationResult(
      payloadVersion: event.payloadVersion,
      parserRuleVersion: parserRuleVersion,
      parserProfileId: profile.id,
      sourcePackageName: event.packageName,
      sourceAppLabel: event.appLabel,
      notificationKey: event.notificationKey,
      notificationTag: event.tag,
      sourceChannelId: event.channelId,
      postedAt: event.postedAt,
      isOngoing: event.isOngoing,
      rawTitle: event.title,
      rawText: event.text,
      rawSubText: event.subText,
      rawExtras: event.extras,
      assembledText: textAssembly.assembledText,
      normalizedText: textAssembly.normalizedText,
      duplicateFingerprint: _buildFingerprint(
        sourcePackageName: event.packageName,
        amountMinor: amount?.amountMinor,
        normalizedText: _textAssembler.normalizeForFingerprint(
          textAssembly.normalizedText,
        ),
        merchantName: merchant,
      ),
      outcome: outcome,
      direction: direction.direction,
      amountMinor: amount?.amountMinor,
      currencyCode: amount?.currencyCode ?? profile.preferredCurrencyCode,
      merchantName: merchant,
      baseConfidenceScore: baseConfidence,
      confidenceScore: baseConfidence,
      duplicateLikelihood: DuplicateLikelihood.none,
      duplicateTransactionIds: const <int>[],
      stageTraces: traces,
    );
  }

  _SignalDetection _detectSignals({
    required String text,
    required ParserProfile profile,
    required bool isOngoing,
  }) {
    final transactionMatches = _collectKeywordMatches(
      text,
      profile.transactionKeywords,
    );
    final expenseMatches = _collectKeywordMatches(
      text,
      profile.expenseKeywords,
    );
    final incomeMatches = _collectKeywordMatches(text, profile.incomeKeywords);
    final suppressionMatches = _collectKeywordMatches(
      text,
      profile.suppressionKeywords,
    );

    var score = 0;
    score += transactionMatches.length * 2;
    score += expenseMatches.length * 2;
    score += incomeMatches.length * 2;
    score -= suppressionMatches.length * 2;
    if (isOngoing) {
      score -= 1;
    }

    final isTransactionLikely =
        (transactionMatches.isNotEmpty ||
            expenseMatches.isNotEmpty ||
            incomeMatches.isNotEmpty) &&
        score > 0;

    final summary = isTransactionLikely
        ? 'Transaction-like keywords were detected with a score of $score.'
        : 'Signals were too weak or too noisy to treat this as a transaction confidently.';

    return _SignalDetection(
      isTransactionLikely: isTransactionLikely,
      score: score,
      transactionMatches: transactionMatches,
      expenseMatches: expenseMatches,
      incomeMatches: incomeMatches,
      suppressionMatches: suppressionMatches,
      summary: summary,
    );
  }

  _DirectionClassification _classifyDirection({
    required String text,
    required ParserProfile profile,
    required _SignalDetection signal,
  }) {
    var expenseScore = signal.expenseMatches.length * 2;
    var incomeScore = signal.incomeMatches.length * 2;

    if (text.contains(' dr ')) {
      expenseScore += 1;
    }
    if (text.contains(' cr ')) {
      incomeScore += 1;
    }
    if (text.contains('sent to') || text.contains('transfer to')) {
      expenseScore += 1;
    }
    if (text.contains('received from') || text.contains('transfer from')) {
      incomeScore += 1;
    }
    final balancePenalty = _collectKeywordMatches(
      text,
      profile.balanceKeywords,
    ).length;
    expenseScore -= balancePenalty;
    incomeScore -= balancePenalty;

    final direction = switch ((expenseScore, incomeScore)) {
      (>= 2, final income) when expenseScore > income =>
        TransactionDirection.expense,
      (final expense, >= 2) when incomeScore > expense =>
        TransactionDirection.income,
      _ => TransactionDirection.unknown,
    };

    final summary = switch (direction) {
      TransactionDirection.expense =>
        'Direction classified as expense using debits, payment, or purchase language.',
      TransactionDirection.income =>
        'Direction classified as income using credit, deposit, or received language.',
      TransactionDirection.unknown =>
        'Direction stayed unknown because expense and income signals were too close.',
    };

    return _DirectionClassification(
      direction: direction,
      expenseScore: expenseScore,
      incomeScore: incomeScore,
      summary: summary,
    );
  }

  String? _extractMerchant({
    required String assembledText,
    required String? title,
    required TransactionDirection direction,
    required ParserProfile profile,
  }) {
    final markers = switch (direction) {
      TransactionDirection.expense => profile.expenseMerchantMarkers,
      TransactionDirection.income => profile.incomeMerchantMarkers,
      TransactionDirection.unknown => <String>[
        ...profile.expenseMerchantMarkers,
        ...profile.incomeMerchantMarkers,
      ],
    };

    for (final marker in markers) {
      final pattern = RegExp(
        '${RegExp.escape(marker)}\\s+([A-Za-z][A-Za-z0-9&.\\- ]{2,48})',
        caseSensitive: false,
      );
      final match = pattern.firstMatch(assembledText);
      final candidate = _cleanMerchantCandidate(match?.group(1));
      if (candidate != null) {
        return candidate;
      }
    }

    final titleCandidate = _cleanMerchantCandidate(title);
    if (titleCandidate != null &&
        !_containsAnyKeyword(titleCandidate.toLowerCase(), <String>[
          ...profile.transactionKeywords,
          ...profile.expenseKeywords,
          ...profile.incomeKeywords,
        ])) {
      return titleCandidate;
    }

    return null;
  }

  String? _cleanMerchantCandidate(String? raw) {
    if (raw == null) {
      return null;
    }

    final cleaned = raw
        .split(RegExp(r'\b(?:ref|trx|txn|balance|available|on|via)\b'))
        .first
        .replaceFirst(
          RegExp(r'\s+(?:etb|br|birr)\b.*$', caseSensitive: false),
          '',
        )
        .replaceAll(RegExp(r'\s+'), ' ')
        .replaceAll(RegExp(r'^[^A-Za-z]+|[^A-Za-z0-9]+$'), '')
        .trim();

    if (cleaned.length < 3 || cleaned.length > 40) {
      return null;
    }
    if (RegExp(r'\d{4,}').hasMatch(cleaned)) {
      return null;
    }
    if (RegExp(r'^(etb|br|birr)$', caseSensitive: false).hasMatch(cleaned)) {
      return null;
    }
    return cleaned;
  }

  double _scoreConfidence({
    required _SignalDetection signal,
    required ExtractedAmount? amount,
    required TransactionDirection direction,
    required String? merchant,
    required ParserProfile profile,
  }) {
    var score = 0.08;

    if (signal.isTransactionLikely) {
      score += 0.24;
    }
    if (amount != null) {
      score += amount.contextScore >= 2 ? 0.28 : 0.18;
    }
    if (direction != TransactionDirection.unknown) {
      score += 0.16;
    }
    if (merchant != null) {
      score += 0.12;
    }
    if (profile.id != 'generic_fallback_v1') {
      score += 0.08;
    }
    if (signal.suppressionMatches.isNotEmpty && !signal.isTransactionLikely) {
      score -= 0.16;
    }

    return _clamp(score, 0.0, 0.98);
  }

  ParserOutcome _deriveOutcome({
    required _SignalDetection signal,
    required ExtractedAmount? amount,
    required TransactionDirection direction,
  }) {
    if (!signal.isTransactionLikely && amount == null) {
      return ParserOutcome.ignoredNonTransaction;
    }
    if (amount == null) {
      return ParserOutcome.uncertainTransaction;
    }
    if (direction == TransactionDirection.expense) {
      return ParserOutcome.expenseCandidate;
    }
    if (direction == TransactionDirection.income) {
      return ParserOutcome.incomeCandidate;
    }
    return ParserOutcome.uncertainTransaction;
  }

  List<String> _collectKeywordMatches(String text, List<String> keywords) {
    final matches = <String>[];
    for (final keyword in keywords) {
      if (keyword.isEmpty) {
        continue;
      }
      if (text.contains(keyword.toLowerCase())) {
        matches.add(keyword);
      }
    }
    return matches;
  }

  bool _containsAnyKeyword(String text, List<String> keywords) {
    for (final keyword in keywords) {
      if (keyword.isNotEmpty && text.contains(keyword.toLowerCase())) {
        return true;
      }
    }
    return false;
  }

  String _buildFingerprint({
    required String sourcePackageName,
    required int? amountMinor,
    required String normalizedText,
    required String? merchantName,
  }) {
    final fingerprintSource =
        '$sourcePackageName|${amountMinor ?? 0}|$normalizedText|${merchantName?.toLowerCase() ?? ''}';

    var hash = 0x811C9DC5;
    for (final codeUnit in fingerprintSource.codeUnits) {
      hash ^= codeUnit;
      hash = (hash * 0x01000193) & 0x7fffffff;
    }
    return hash.toRadixString(16);
  }

  double _clamp(double value, double min, double max) {
    if (value < min) {
      return min;
    }
    if (value > max) {
      return max;
    }
    return value;
  }
}

class _SignalDetection {
  const _SignalDetection({
    required this.isTransactionLikely,
    required this.score,
    required this.transactionMatches,
    required this.expenseMatches,
    required this.incomeMatches,
    required this.suppressionMatches,
    required this.summary,
  });

  final bool isTransactionLikely;
  final int score;
  final List<String> transactionMatches;
  final List<String> expenseMatches;
  final List<String> incomeMatches;
  final List<String> suppressionMatches;
  final String summary;
}

class _DirectionClassification {
  const _DirectionClassification({
    required this.direction,
    required this.expenseScore,
    required this.incomeScore,
    required this.summary,
  });

  final TransactionDirection direction;
  final int expenseScore;
  final int incomeScore;
  final String summary;
}
