import 'package:expense_tracker/core/database/app_database.dart';
import 'package:expense_tracker/core/database/seed/default_categories.dart';

class DatabaseSeeder {
  DatabaseSeeder(this._database);

  final AppDatabase _database;

  Future<void> initialize() async {
    await _database.ensurePreferencesRow();
    await _database.seedCategoriesIfEmpty(buildDefaultCategoryCompanions());
  }
}
