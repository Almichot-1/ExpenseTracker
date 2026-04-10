import 'package:drift/drift.dart';

class Categories extends Table {
  IntColumn get id => integer().autoIncrement()();

  TextColumn get name => text().unique()();

  TextColumn get description => text().nullable()();

  TextColumn get iconName => text().withDefault(const Constant('category'))();

  IntColumn get colorValue => integer()();

  IntColumn get sortOrder => integer().withDefault(const Constant(0))();

  BoolColumn get isSystem => boolean().withDefault(const Constant(true))();

  BoolColumn get isArchived => boolean().withDefault(const Constant(false))();

  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}
