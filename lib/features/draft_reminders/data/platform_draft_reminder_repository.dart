import 'package:expense_tracker/features/draft_reminders/data/draft_reminder_repository.dart';
import 'package:expense_tracker/features/draft_reminders/data/platform_draft_reminder_client.dart';
import 'package:expense_tracker/features/draft_reminders/domain/draft_reminder_request.dart';
import 'package:expense_tracker/features/draft_reminders/domain/draft_reminder_result.dart';
import 'package:expense_tracker/features/draft_reminders/domain/draft_reminder_tap.dart';

class PlatformDraftReminderRepository implements DraftReminderRepository {
  PlatformDraftReminderRepository({
    required PlatformDraftReminderClient client,
  }) : _client = client;

  final PlatformDraftReminderClient _client;

  @override
  Future<DraftReminderResult> postDraftReminder(DraftReminderRequest request) {
    return _client.postDraftReminder(request);
  }

  @override
  Stream<DraftReminderTap> watchReminderTaps() {
    return _client.watchReminderTaps();
  }

  @override
  void dispose() {}
}
