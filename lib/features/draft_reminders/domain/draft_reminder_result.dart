enum DraftReminderDeliveryStatus {
  posted,
  permissionDenied,
  notificationsDisabled,
  failed,
}

class DraftReminderResult {
  const DraftReminderResult({
    required this.status,
    required this.notificationId,
  });

  final DraftReminderDeliveryStatus status;
  final int? notificationId;

  bool get wasPosted => status == DraftReminderDeliveryStatus.posted;

  factory DraftReminderResult.fromMap(Map<Object?, Object?> payload) {
    final statusValue = '${payload['status'] ?? ''}';
    return DraftReminderResult(
      status: switch (statusValue) {
        'posted' => DraftReminderDeliveryStatus.posted,
        'permissionDenied' => DraftReminderDeliveryStatus.permissionDenied,
        'notificationsDisabled' =>
          DraftReminderDeliveryStatus.notificationsDisabled,
        _ => DraftReminderDeliveryStatus.failed,
      },
      notificationId: switch (payload['notificationId']) {
        final int value => value,
        final num value => value.toInt(),
        final String value => int.tryParse(value),
        _ => null,
      },
    );
  }
}
