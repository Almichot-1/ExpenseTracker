enum TransactionParseStatus {
  pending('pending'),
  parsedExpense('parsed_expense'),
  needsReview('needs_review'),
  failedParse('failed_parse'),
  ignored('ignored');

  const TransactionParseStatus(this.storageValue);

  final String storageValue;

  static TransactionParseStatus fromStorage(String? value) {
    for (final status in values) {
      if (status.storageValue == value) {
        return status;
      }
    }
    return pending;
  }
}

enum TransactionClassificationStatus {
  draft('draft'),
  unclassified('unclassified'),
  classified('classified'),
  ignored('ignored');

  const TransactionClassificationStatus(this.storageValue);

  final String storageValue;

  static TransactionClassificationStatus fromStorage(String? value) {
    for (final status in values) {
      if (status.storageValue == value) {
        return status;
      }
    }
    return draft;
  }
}

enum TransactionReminderStatus {
  notScheduled('notScheduled'),
  posted('posted'),
  opened('opened'),
  suppressedDuplicate('suppressedDuplicate'),
  suppressedNoPermission('suppressedNoPermission'),
  suppressedNotificationsDisabled('suppressedNotificationsDisabled'),
  failed('failed');

  const TransactionReminderStatus(this.storageValue);

  final String storageValue;

  static TransactionReminderStatus fromStorage(String? value) {
    for (final status in values) {
      if (status.storageValue == value) {
        return status;
      }
    }
    return notScheduled;
  }
}
