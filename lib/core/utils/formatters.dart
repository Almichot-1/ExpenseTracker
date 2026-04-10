import 'package:intl/intl.dart';

String formatCurrencyMinor(int? amountMinor, {String? currencyCode}) {
  if (amountMinor == null) {
    return 'Amount pending';
  }

  final normalizedCode = currencyCode?.trim();
  final amount = amountMinor / 100;

  if (normalizedCode == null || normalizedCode.isEmpty) {
    return amount.toStringAsFixed(2);
  }

  try {
    return NumberFormat.currency(
      name: normalizedCode,
      decimalDigits: 2,
    ).format(amount);
  } catch (_) {
    return '$normalizedCode ${amount.toStringAsFixed(2)}';
  }
}

String formatDateTime(DateTime? dateTime) {
  if (dateTime == null) {
    return 'Not captured yet';
  }

  return DateFormat('MMM d, y - h:mm a').format(dateTime.toLocal());
}
