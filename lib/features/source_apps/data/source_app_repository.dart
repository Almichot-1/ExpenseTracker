import 'package:drift/drift.dart';
import 'package:expense_tracker/core/database/app_database.dart';
import 'package:expense_tracker/features/source_apps/domain/installed_source_app.dart';

class SourceAppRepository {
  SourceAppRepository(this._database);

  final AppDatabase _database;

  Stream<List<SourceApp>> watchSourceApps() {
    return _database.watchSourceApps();
  }

  Stream<Set<String>> watchEnabledPackageNames() {
    return _database.watchEnabledSourcePackages();
  }

  Future<Set<String>> getEnabledPackageNames() {
    return _database.getEnabledSourcePackages();
  }

  Future<int> countEnabled() {
    return _database.getEnabledSourceCount();
  }

  Future<void> syncInstalledApps(List<InstalledSourceApp> apps) async {
    final companions = apps
        .map((app) {
          return SourceAppsCompanion(
            packageName: Value(app.packageName),
            displayName: Value(app.displayName),
            isSupported: Value(app.isLikelyFinanceApp),
            updatedAt: Value(DateTime.now()),
          );
        })
        .toList(growable: false);

    await _database.syncInstalledSourceApps(companions);
  }

  Future<void> setSourceEnabled({
    required SourceApp sourceApp,
    required bool isEnabled,
  }) {
    return _database.saveSourceAppSelection(
      packageName: sourceApp.packageName,
      displayName: sourceApp.displayName,
      isEnabled: isEnabled,
      isSupported: sourceApp.isSupported,
    );
  }

  Future<void> markSeen({
    required String packageName,
    required String displayName,
    required DateTime seenAt,
  }) {
    return _database.markSourceAppSeen(
      packageName: packageName,
      displayName: displayName,
      seenAt: seenAt,
    );
  }
}
