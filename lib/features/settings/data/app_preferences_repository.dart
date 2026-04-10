import 'package:drift/drift.dart';
import 'package:expense_tracker/app/theme/app_theme_preference.dart';
import 'package:expense_tracker/core/database/app_database.dart';

class AppPreferencesRepository {
  AppPreferencesRepository(this._database);

  final AppDatabase _database;

  Stream<AppPreference?> watchPreferences() {
    return _database.watchPreferences();
  }

  Future<AppPreference> ensurePreferences() {
    return _database.ensurePreferencesRow();
  }

  Future<void> completeOnboarding() async {
    await _database.savePreferences(
      const AppPreferencesCompanion(
        hasCompletedOnboarding: Value(true),
        hasSeenPrivacyPrimer: Value(true),
        hasSeenNotificationPrimer: Value(true),
        monitoredAppsConfigured: Value(true),
      ),
    );
  }

  Future<void> resetOnboarding() async {
    await _database.savePreferences(
      const AppPreferencesCompanion(hasCompletedOnboarding: Value(false)),
    );
  }

  Future<void> updateThemePreference(AppThemePreference preference) async {
    await _database.savePreferences(
      AppPreferencesCompanion(themePreference: Value(preference.storageValue)),
    );
  }

  Future<void> markMonitoredAppsConfigured() async {
    await _database.savePreferences(
      const AppPreferencesCompanion(monitoredAppsConfigured: Value(true)),
    );
  }
}
