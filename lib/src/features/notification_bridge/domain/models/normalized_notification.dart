import 'package:flutter/foundation.dart';

@immutable
class NormalizedNotification {
  const NormalizedNotification({
    required this.notificationKey,
    required this.packageName,
    required this.appLabel,
    required this.title,
    required this.text,
    required this.subText,
    required this.postTime,
    required this.isOngoing,
    required this.channelId,
    required this.tag,
    required this.extras,
  });

  factory NormalizedNotification.fromMap(Map<Object?, Object?> payload) {
    final packageName = _stringValue(payload['packageName']);
    final postTime = _intValue(payload['postTime']);
    final appLabel = _nullableStringValue(payload['appLabel'])?.trim();
    final notificationKey = _nullableStringValue(
      payload['notificationKey'],
    )?.trim();

    return NormalizedNotification(
      notificationKey: notificationKey != null && notificationKey.isNotEmpty
          ? notificationKey
          : '$packageName:$postTime',
      packageName: packageName,
      appLabel: appLabel != null && appLabel.isNotEmpty
          ? appLabel
          : packageName,
      title: _nullableStringValue(payload['title']),
      text: _nullableStringValue(payload['text']),
      subText: _nullableStringValue(payload['subText']),
      postTime: postTime,
      isOngoing: _boolValue(payload['isOngoing']),
      channelId: _nullableStringValue(payload['channelId']),
      tag: _nullableStringValue(payload['tag']),
      extras: _extrasValue(payload['extras']),
    );
  }

  final String notificationKey;
  final String packageName;
  final String appLabel;
  final String? title;
  final String? text;
  final String? subText;
  final int postTime;
  final bool isOngoing;
  final String? channelId;
  final String? tag;
  final Map<String, String> extras;

  DateTime get postedAt =>
      DateTime.fromMillisecondsSinceEpoch(postTime, isUtc: false);

  String get displayTitle =>
      title?.trim().isNotEmpty == true ? title!.trim() : '(No title)';

  String get displayText {
    final candidates = <String?>[
      text,
      extras['android.bigText'],
      extras['android.summaryText'],
      subText,
    ];

    for (final candidate in candidates) {
      if (candidate?.trim().isNotEmpty == true) {
        return candidate!.trim();
      }
    }

    return 'No readable body text';
  }

  static String _stringValue(Object? value) =>
      _nullableStringValue(value)?.trim() ?? '';

  static String? _nullableStringValue(Object? value) {
    if (value == null) {
      return null;
    }

    if (value is String) {
      return value;
    }

    if (value is num || value is bool) {
      return value.toString();
    }

    return null;
  }

  static int _intValue(Object? value) {
    if (value is int) {
      return value;
    }

    if (value is num) {
      return value.toInt();
    }

    if (value is String) {
      return int.tryParse(value) ?? 0;
    }

    return 0;
  }

  static bool _boolValue(Object? value) {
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

  static Map<String, String> _extrasValue(Object? value) {
    if (value is! Map) {
      return const <String, String>{};
    }

    final extras = <String, String>{};
    value.forEach((Object? key, Object? rawValue) {
      final normalizedKey = _nullableStringValue(key)?.trim();
      final normalizedValue = _nullableStringValue(rawValue)?.trim();
      if (normalizedKey == null || normalizedKey.isEmpty) {
        return;
      }
      if (normalizedValue == null || normalizedValue.isEmpty) {
        return;
      }

      extras[normalizedKey] = normalizedValue;
    });

    return Map.unmodifiable(extras);
  }
}
