import 'package:expense_tracker/core/database/app_database.dart';

class CategoryRepository {
  CategoryRepository(this._database);

  final AppDatabase _database;

  Stream<List<Category>> watchActiveCategories() {
    return _database.watchActiveCategories();
  }

  Future<List<Category>> fetchActiveCategories() {
    return _database.getActiveCategories();
  }
}
