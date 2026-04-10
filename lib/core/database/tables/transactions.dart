import 'package:drift/drift.dart';
import 'package:expense_tracker/core/database/tables/categories.dart';
import 'package:expense_tracker/core/database/tables/source_apps.dart';

class Transactions extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get sourceAppId => integer().nullable().references(
    SourceApps,
    #id,
    onDelete: KeyAction.setNull,
  )();

  TextColumn get sourcePackageName => text().nullable()();

  TextColumn get sourceAppLabel => text().nullable()();

  TextColumn get sourceNotificationKey => text().nullable()();

  TextColumn get sourceNotificationTag => text().nullable()();

  IntColumn get payloadVersion => integer().nullable()();

  TextColumn get sourceChannelId => text().nullable()();

  BoolColumn get sourceIsOngoing =>
      boolean().withDefault(const Constant(false))();

  TextColumn get notificationFingerprint => text().nullable().unique()();

  TextColumn get rawTitle => text().nullable()();

  TextColumn get rawBody => text().nullable()();

  TextColumn get rawSubText => text().nullable()();

  TextColumn get rawExtrasJson => text().nullable()();

  TextColumn get normalizedText => text().nullable()();

  TextColumn get merchantDisplayName => text().nullable()();

  IntColumn get amountMinor => integer().nullable()();

  TextColumn get currencyCode => text().nullable()();

  DateTimeColumn get occurredAt => dateTime().nullable()();

  DateTimeColumn get capturedAt => dateTime().withDefault(currentDateAndTime)();

  IntColumn get categoryId => integer().nullable().references(
    Categories,
    #id,
    onDelete: KeyAction.setNull,
  )();

  TextColumn get parseStatus => text().withDefault(const Constant('pending'))();

  TextColumn get classificationStatus =>
      text().withDefault(const Constant('draft'))();

  TextColumn get reminderStatus =>
      text().withDefault(const Constant('notScheduled'))();

  TextColumn get parseRuleVersion => text().nullable()();

  TextColumn get parserProfileId => text().nullable()();

  TextColumn get parserOutcome => text().nullable()();

  RealColumn get parserConfidence => real().nullable()();

  TextColumn get parserNotes => text().nullable()();

  TextColumn get userNote => text().nullable()();

  BoolColumn get hasUserEdits => boolean().withDefault(const Constant(false))();

  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();

  IntColumn get reminderNotificationId => integer().nullable()();

  DateTimeColumn get reminderSentAt => dateTime().nullable()();

  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}
