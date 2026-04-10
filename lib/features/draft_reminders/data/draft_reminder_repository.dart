import 'package:expense_tracker/features/draft_reminders/domain/draft_reminder_request.dart';
import 'package:expense_tracker/features/draft_reminders/domain/draft_reminder_result.dart';
import 'package:expense_tracker/features/draft_reminders/domain/draft_reminder_tap.dart';

abstract interface class DraftReminderRepository {
  Future<DraftReminderResult> postDraftReminder(DraftReminderRequest request);

  Stream<DraftReminderTap> watchReminderTaps();

  void dispose();
}
