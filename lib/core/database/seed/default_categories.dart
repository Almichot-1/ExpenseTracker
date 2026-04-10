import 'package:drift/drift.dart';
import 'package:expense_tracker/core/database/app_database.dart';

class DefaultCategorySeed {
  const DefaultCategorySeed({
    required this.name,
    required this.description,
    required this.iconName,
    required this.colorValue,
    required this.sortOrder,
  });

  final String name;
  final String description;
  final String iconName;
  final int colorValue;
  final int sortOrder;

  CategoriesCompanion toCompanion() {
    return CategoriesCompanion.insert(
      name: name,
      description: Value(description),
      iconName: Value(iconName),
      colorValue: colorValue,
      sortOrder: Value(sortOrder),
      isSystem: const Value(true),
    );
  }
}

const defaultCategorySeeds = <DefaultCategorySeed>[
  DefaultCategorySeed(
    name: 'Food',
    description: 'Meals, groceries, snacks, and coffee runs.',
    iconName: 'restaurant',
    colorValue: 0xFFE76F51,
    sortOrder: 0,
  ),
  DefaultCategorySeed(
    name: 'Transport',
    description: 'Rides, fuel, transit, parking, and tolls.',
    iconName: 'directions_car',
    colorValue: 0xFF4F7CAC,
    sortOrder: 1,
  ),
  DefaultCategorySeed(
    name: 'Shopping',
    description: 'Retail, ecommerce, household, and personal goods.',
    iconName: 'shopping_bag',
    colorValue: 0xFF8D5A97,
    sortOrder: 2,
  ),
  DefaultCategorySeed(
    name: 'Bills',
    description: 'Utilities, subscriptions, rent, and monthly payments.',
    iconName: 'receipt_long',
    colorValue: 0xFF577590,
    sortOrder: 3,
  ),
  DefaultCategorySeed(
    name: 'Airtime/Data',
    description: 'Mobile top-ups, bundles, and connectivity costs.',
    iconName: 'wifi',
    colorValue: 0xFF0F766E,
    sortOrder: 4,
  ),
  DefaultCategorySeed(
    name: 'Health',
    description: 'Pharmacy, appointments, medical bills, and wellness.',
    iconName: 'health_and_safety',
    colorValue: 0xFF2A9D8F,
    sortOrder: 5,
  ),
  DefaultCategorySeed(
    name: 'Education',
    description: 'Fees, books, classes, and learning tools.',
    iconName: 'school',
    colorValue: 0xFFF4A261,
    sortOrder: 6,
  ),
  DefaultCategorySeed(
    name: 'Entertainment',
    description: 'Streaming, games, events, and social spending.',
    iconName: 'movie',
    colorValue: 0xFF9B5DE5,
    sortOrder: 7,
  ),
  DefaultCategorySeed(
    name: 'Other',
    description: 'Catch-all for anything that does not fit elsewhere.',
    iconName: 'more_horiz',
    colorValue: 0xFF6B7280,
    sortOrder: 8,
  ),
];

List<CategoriesCompanion> buildDefaultCategoryCompanions() {
  return defaultCategorySeeds.map((seed) => seed.toCompanion()).toList();
}
