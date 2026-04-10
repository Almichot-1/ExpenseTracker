import 'package:flutter/foundation.dart';

@immutable
class NotificationFilterDecision {
  const NotificationFilterDecision({
    required this.packageName,
    required this.appLabel,
    required this.outcome,
    required this.reason,
    required this.evaluatedAt,
  });

  final String packageName;
  final String appLabel;
  final NotificationFilterOutcome outcome;
  final NotificationFilterReason reason;
  final DateTime evaluatedAt;

  String get statusLabel =>
      outcome == NotificationFilterOutcome.accepted ? 'Allowed' : 'Ignored';

  String get reasonLabel {
    switch (reason) {
      case NotificationFilterReason.accepted:
        return 'Matched monitored source';
      case NotificationFilterReason.unmonitoredSource:
        return 'Source app is not selected';
      case NotificationFilterReason.unsupportedPayloadVersion:
        return 'Unexpected payload version';
      case NotificationFilterReason.malformedPayload:
        return 'Malformed normalized payload';
    }
  }
}

enum NotificationFilterOutcome { accepted, ignored }

enum NotificationFilterReason {
  accepted,
  unmonitoredSource,
  unsupportedPayloadVersion,
  malformedPayload,
}
