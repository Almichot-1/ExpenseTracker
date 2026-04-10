class DraftReminderTap {
  const DraftReminderTap({
    required this.transactionId,
    required this.notificationId,
    required this.receivedAt,
  });

  final int transactionId;
  final int notificationId;
  final DateTime receivedAt;

  factory DraftReminderTap.fromMap(Map<Object?, Object?> payload) {
    final transactionId = switch (payload['transactionId']) {
      final int value => value,
      final num value => value.toInt(),
      final String value => int.tryParse(value) ?? 0,
      _ => 0,
    };
    final notificationId = switch (payload['notificationId']) {
      final int value => value,
      final num value => value.toInt(),
      final String value => int.tryParse(value) ?? transactionId,
      _ => transactionId,
    };
    final receivedAtMillis = switch (payload['receivedAt']) {
      final int value => value,
      final num value => value.toInt(),
      final String value => int.tryParse(value) ?? 0,
      _ => 0,
    };

    return DraftReminderTap(
      transactionId: transactionId,
      notificationId: notificationId,
      receivedAt: DateTime.fromMillisecondsSinceEpoch(receivedAtMillis),
    );
  }
}
