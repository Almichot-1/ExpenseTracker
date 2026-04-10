class DraftReminderRequest {
  const DraftReminderRequest({
    required this.transactionId,
    required this.notificationId,
    required this.title,
    required this.body,
  });

  final int transactionId;
  final int notificationId;
  final String title;
  final String body;

  Map<String, Object?> toMap() {
    return <String, Object?>{
      'transactionId': transactionId,
      'notificationId': notificationId,
      'title': title,
      'body': body,
    };
  }
}
