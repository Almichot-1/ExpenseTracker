import 'package:expense_tracker/features/notification_parser/domain/parser_profile.dart';

class ExtractedAmount {
  const ExtractedAmount({
    required this.amountMinor,
    required this.currencyCode,
    required this.matchedText,
    required this.contextScore,
  });

  final int amountMinor;
  final String currencyCode;
  final String matchedText;
  final int contextScore;
}

class AmountExtractor {
  static final RegExp _leadingCurrencyPattern = RegExp(
    r'(?<![A-Za-z0-9])((?:ETB|BR|BIRR))\s*([0-9]{1,3}(?:,[0-9]{3})*(?:\.[0-9]{1,2})?|[0-9]+(?:\.[0-9]{1,2})?)(?![0-9])',
    caseSensitive: false,
  );
  static final RegExp _trailingCurrencyPattern = RegExp(
    r'(?<![A-Za-z0-9])([0-9]{1,3}(?:,[0-9]{3})*(?:\.[0-9]{1,2})?|[0-9]+(?:\.[0-9]{1,2})?)\s*((?:ETB|BR|BIRR))(?![A-Za-z0-9])',
    caseSensitive: false,
  );

  ExtractedAmount? extract({
    required String text,
    required ParserProfile profile,
  }) {
    final candidates = <ExtractedAmount>[];

    void collect(Match match, {required bool currencyFirst}) {
      final currencyToken = currencyFirst ? match.group(1) : match.group(2);
      final amountToken = currencyFirst ? match.group(2) : match.group(1);
      if (currencyToken == null || amountToken == null) {
        return;
      }

      final amountMinor = _parseMinorUnits(amountToken);
      if (amountMinor == null) {
        return;
      }

      final context = _readContext(text, match.start, match.end).toLowerCase();
      var contextScore = 0;
      contextScore += _countMatches(context, profile.expenseKeywords) * 3;
      contextScore += _countMatches(context, profile.incomeKeywords) * 3;
      contextScore += _countMatches(context, profile.transactionKeywords) * 2;
      contextScore -= _countMatches(context, profile.balanceKeywords) * 3;
      contextScore -= _countMatches(context, profile.suppressionKeywords) * 2;

      candidates.add(
        ExtractedAmount(
          amountMinor: amountMinor,
          currencyCode: _normalizeCurrency(currencyToken),
          matchedText: match.group(0)?.trim() ?? '',
          contextScore: contextScore,
        ),
      );
    }

    for (final match in _leadingCurrencyPattern.allMatches(text)) {
      collect(match, currencyFirst: true);
    }
    for (final match in _trailingCurrencyPattern.allMatches(text)) {
      collect(match, currencyFirst: false);
    }

    if (candidates.isEmpty) {
      return null;
    }

    candidates.sort((left, right) {
      if (left.contextScore != right.contextScore) {
        return right.contextScore.compareTo(left.contextScore);
      }
      return right.amountMinor.compareTo(left.amountMinor);
    });
    return candidates.first;
  }

  int? _parseMinorUnits(String rawAmount) {
    final normalized = rawAmount.replaceAll(',', '').trim();
    final amount = double.tryParse(normalized);
    if (amount == null || amount <= 0) {
      return null;
    }
    return (amount * 100).round();
  }

  String _normalizeCurrency(String token) {
    final normalized = token.toUpperCase();
    if (normalized == 'BR' || normalized == 'BIRR') {
      return 'ETB';
    }
    return normalized;
  }

  String _readContext(String text, int start, int end) {
    final contextStart = start - 32 < 0 ? 0 : start - 32;
    final contextEnd = end + 32 > text.length ? text.length : end + 32;
    return text.substring(contextStart, contextEnd);
  }

  int _countMatches(String text, List<String> keywords) {
    var count = 0;
    for (final keyword in keywords) {
      if (keyword.isEmpty) {
        continue;
      }
      if (text.contains(keyword.toLowerCase())) {
        count += 1;
      }
    }
    return count;
  }
}
