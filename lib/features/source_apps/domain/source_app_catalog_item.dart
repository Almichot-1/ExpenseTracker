import 'package:flutter/foundation.dart';

@immutable
class SourceAppCatalogItem {
  const SourceAppCatalogItem({
    required this.packageName,
    required this.displayName,
    required this.isEnabled,
    required this.isLikelyFinanceApp,
    required this.isInstalled,
    required this.isSystemApp,
    required this.iconBytes,
    required this.lastSeenAt,
  });

  final String packageName;
  final String displayName;
  final bool isEnabled;
  final bool isLikelyFinanceApp;
  final bool isInstalled;
  final bool isSystemApp;
  final Uint8List? iconBytes;
  final DateTime? lastSeenAt;

  bool get canEnable => isInstalled;
}
