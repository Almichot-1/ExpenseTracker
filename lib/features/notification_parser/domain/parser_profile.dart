import 'package:flutter/foundation.dart';

@immutable
class ParserProfile {
  const ParserProfile({
    required this.id,
    required this.label,
    required this.packageKeywords,
    required this.transactionKeywords,
    required this.expenseKeywords,
    required this.incomeKeywords,
    required this.suppressionKeywords,
    required this.balanceKeywords,
    required this.expenseMerchantMarkers,
    required this.incomeMerchantMarkers,
    this.preferredCurrencyCode = 'ETB',
  });

  final String id;
  final String label;
  final List<String> packageKeywords;
  final List<String> transactionKeywords;
  final List<String> expenseKeywords;
  final List<String> incomeKeywords;
  final List<String> suppressionKeywords;
  final List<String> balanceKeywords;
  final List<String> expenseMerchantMarkers;
  final List<String> incomeMerchantMarkers;
  final String preferredCurrencyCode;

  bool matchesPackage(String packageName) {
    final normalizedPackage = packageName.toLowerCase();
    return packageKeywords.any(normalizedPackage.contains);
  }
}
