import 'package:flutter/foundation.dart';

@immutable
class InstalledSourceApp {
  const InstalledSourceApp({
    required this.packageName,
    required this.displayName,
    required this.isLikelyFinanceApp,
    required this.isSystemApp,
    this.iconBytes,
  });

  final String packageName;
  final String displayName;
  final bool isLikelyFinanceApp;
  final bool isSystemApp;
  final Uint8List? iconBytes;

  factory InstalledSourceApp.fromMap(Map<Object?, Object?> map) {
    final packageName = _readString(map['packageName']);
    final displayName = _readString(map['appLabel']);

    return InstalledSourceApp(
      packageName: packageName,
      displayName: displayName.isEmpty ? packageName : displayName,
      isLikelyFinanceApp: _readBool(map['isLikelyFinanceApp']),
      isSystemApp: _readBool(map['isSystemApp']),
      iconBytes: _readBytes(map['iconBytes']),
    );
  }

  static String _readString(Object? value) {
    if (value is String) {
      return value.trim();
    }
    return '';
  }

  static bool _readBool(Object? value) {
    if (value is bool) {
      return value;
    }
    if (value is num) {
      return value != 0;
    }
    if (value is String) {
      return value.toLowerCase() == 'true' || value == '1';
    }
    return false;
  }

  static Uint8List? _readBytes(Object? value) {
    if (value is Uint8List) {
      return value;
    }
    if (value is List<int>) {
      return Uint8List.fromList(value);
    }
    return null;
  }
}
