import 'package:expense_tracker/features/notification_parser/domain/parsed_notification_result.dart';

abstract interface class NotificationParserRepository {
  Future<void> start();

  Stream<ParsedNotificationResult> watchParsedNotifications();

  Stream<List<ParsedNotificationResult>> watchRecentResults();

  void dispose();
}
