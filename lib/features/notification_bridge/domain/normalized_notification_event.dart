import 'package:flutter/foundation.dart';

import 'notification_payload_contract.dart';

@immutable
class NormalizedNotificationEvent {
  const NormalizedNotificationEvent({
    required this.payloadVersion,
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

  factory NormalizedNotificationEvent.fromMap(Map<Object?, Object?> payload) {
    final packageName = _readString(payload['packageName']);
    final postTime = _readInt(payload['postTime']);
    final appLabel = _readNullableString(payload['appLabel'])?.trim();
    final notificationKey = _readNullableString(
      payload['notificationKey'],
    )?.trim();

    return NormalizedNotificationEvent(
      payloadVersion: _readInt(payload['payloadVersion']),
      notificationKey: notificationKey != null && notificationKey.isNotEmpty
          ? notificationKey
          : '$packageName:$postTime',
      packageName: packageName,
      appLabel: appLabel != null && appLabel.isNotEmpty
          ? appLabel
          : packageName,
      title: _readNullableString(payload['title']),
      text: _readNullableString(payload['text']),
      subText: _readNullableString(payload['subText']),
      postTime: postTime,
      isOngoing: _readBool(payload['isOngoing']),
      channelId: _readNullableString(payload['channelId']),
      tag: _readNullableString(payload['tag']),
      extras: _readExtras(payload['extras']),
    );
  }

  final int payloadVersion;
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

  bool get isPayloadVersionSupported =>
      payloadVersion ==
      NotificationPayloadContract.normalizedNotificationPayloadVersion;

  DateTime get postedAt =>
      DateTime.fromMillisecondsSinceEpoch(postTime, isUtc: false);

  static String _readString(Object? value) =>
      _readNullableString(value)?.trim() ?? '';

  static String? _readNullableString(Object? value) {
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

  static int _readInt(Object? value) {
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

  static Map<String, String> _readExtras(Object? value) {
    if (value is! Map) {
      return const <String, String>{};
    }

    final extras = <String, String>{};
    value.forEach((Object? key, Object? rawValue) {
      final normalizedKey = _readNullableString(key)?.trim();
      final normalizedValue = _readNullableString(rawValue)?.trim();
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
