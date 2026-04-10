import 'package:drift/drift.dart';

class AppPreferences extends Table {
  IntColumn get id => integer().withDefault(const Constant(1))();

  BoolColumn get hasCompletedOnboarding =>
      boolean().withDefault(const Constant(false))();

  BoolColumn get hasSeenPrivacyPrimer =>
      boolean().withDefault(const Constant(false))();

  BoolColumn get hasSeenNotificationPrimer =>
      boolean().withDefault(const Constant(false))();

  BoolColumn get monitoredAppsConfigured =>
      boolean().withDefault(const Constant(false))();

  TextColumn get defaultCurrencyCode => text().nullable()();

  TextColumn get themePreference =>
      text().withDefault(const Constant('system'))();

  DateTimeColumn get lastCategorySeededAt => dateTime().nullable()();

  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
