import 'package:drift/drift.dart';

class SourceApps extends Table {
  IntColumn get id => integer().autoIncrement()();

  TextColumn get packageName => text().unique()();

  TextColumn get displayName => text()();

  BoolColumn get isEnabled => boolean().withDefault(const Constant(false))();

  BoolColumn get isSupported => boolean().withDefault(const Constant(false))();

  DateTimeColumn get lastSeenAt => dateTime().nullable()();

  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}
