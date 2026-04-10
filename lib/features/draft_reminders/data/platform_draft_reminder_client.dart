import 'package:expense_tracker/features/draft_reminders/domain/draft_reminder_request.dart';
import 'package:expense_tracker/features/draft_reminders/domain/draft_reminder_result.dart';
import 'package:expense_tracker/features/draft_reminders/domain/draft_reminder_tap.dart';
import 'package:flutter/services.dart';

abstract final class DraftReminderChannels {
  static const String commandChannel =
      'com.expensetracker.expense_tracker/draft_reminders/methods';
  static const String eventChannel =
      'com.expensetracker.expense_tracker/draft_reminders/events';
}

class PlatformDraftReminderClient {
  static const MethodChannel _commandChannel = MethodChannel(
    DraftReminderChannels.commandChannel,
  );
  static const EventChannel _eventChannel = EventChannel(
    DraftReminderChannels.eventChannel,
  );

  Future<DraftReminderResult> postDraftReminder(
    DraftReminderRequest request,
  ) async {
    final payload = await _commandChannel.invokeMethod<Map<Object?, Object?>>(
      'postDraftReminderNotification',
      request.toMap(),
    );

    return DraftReminderResult.fromMap(payload ?? const <Object?, Object?>{});
  }

  Stream<DraftReminderTap> watchReminderTaps() {
    return _eventChannel.receiveBroadcastStream().map((dynamic event) {
      if (event is! Map) {
        throw const FormatException(
          'Reminder bridge emitted an unexpected payload.',
        );
      }

      return DraftReminderTap.fromMap(Map<Object?, Object?>.from(event));
    });
  }
}
