import 'package:flutter/material.dart';

IconData iconForCategoryName(String iconName) {
  switch (iconName) {
    case 'restaurant':
      return Icons.restaurant_rounded;
    case 'directions_car':
      return Icons.directions_car_rounded;
    case 'shopping_bag':
      return Icons.shopping_bag_rounded;
    case 'receipt_long':
      return Icons.receipt_long_rounded;
    case 'wifi':
      return Icons.wifi_rounded;
    case 'health_and_safety':
      return Icons.health_and_safety_rounded;
    case 'school':
      return Icons.school_rounded;
    case 'movie':
      return Icons.movie_rounded;
    case 'more_horiz':
      return Icons.more_horiz_rounded;
    default:
      return Icons.category_rounded;
  }
}

Color colorFromCategoryValue(int colorValue) {
  return Color(colorValue);
}
