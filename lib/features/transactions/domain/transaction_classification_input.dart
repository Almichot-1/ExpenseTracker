class TransactionClassificationInput {
  const TransactionClassificationInput({
    required this.categoryId,
    required this.amountMinor,
    this.merchantName,
    this.userNote,
  });

  final int categoryId;
  final int amountMinor;
  final String? merchantName;
  final String? userNote;
}

String formatAmountInput(int? amountMinor) {
  if (amountMinor == null) {
    return '';
  }

  return (amountMinor / 100).toStringAsFixed(2);
}

int? parseAmountInputToMinor(String input) {
  final sanitized = input
      .replaceAll(',', '')
      .replaceAll(RegExp(r'[^0-9.]'), '');
  if (sanitized.isEmpty) {
    return null;
  }

  final parts = sanitized.split('.');
  if (parts.length > 2) {
    return null;
  }

  if (parts.length == 2 && parts[1].length > 2) {
    return null;
  }

  final parsedValue = double.tryParse(sanitized);
  if (parsedValue == null || parsedValue <= 0) {
    return null;
  }

  return (parsedValue * 100).round();
}

String? normalizeOptionalTransactionText(String? value) {
  final normalized = value?.replaceAll(RegExp(r'\s+'), ' ').trim();
  if (normalized == null || normalized.isEmpty) {
    return null;
  }

  return normalized;
}
