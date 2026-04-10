import 'package:expense_tracker/features/notification_bridge/domain/normalized_notification_event.dart';

class NotificationTextAssembly {
  NotificationTextAssembly({
    required this.assembledText,
    required this.normalizedText,
    required List<String> segments,
    required List<String> includedExtraKeys,
  }) : segments = List<String>.unmodifiable(segments),
       includedExtraKeys = List<String>.unmodifiable(includedExtraKeys);

  final String assembledText;
  final String normalizedText;
  final List<String> segments;
  final List<String> includedExtraKeys;
}

class NotificationTextAssembler {
  static const List<String> _prioritizedExtraKeys = <String>[
    'android.bigText',
    'android.summaryText',
    'android.infoText',
    'android.title.big',
    'merchant',
    'description',
  ];

  NotificationTextAssembly assemble(NormalizedNotificationEvent event) {
    final segments = <String>[];
    final normalizedSegments = <String>{};
    final includedExtraKeys = <String>[];

    void addSegment(String? value) {
      final sanitized = _sanitizeSegment(value);
      if (sanitized.isEmpty) {
        return;
      }

      final normalized = _normalize(sanitized);
      if (normalized.isEmpty ||
          normalized == _normalize(event.packageName) ||
          normalized == _normalize(event.appLabel) ||
          !normalizedSegments.add(normalized)) {
        return;
      }

      segments.add(sanitized);
    }

    addSegment(event.title);
    addSegment(event.text);
    addSegment(event.subText);

    final usedExtraKeys = <String>{};
    for (final key in _prioritizedExtraKeys) {
      final value = event.extras[key];
      if (value == null) {
        continue;
      }
      addSegment(value);
      usedExtraKeys.add(key);
      includedExtraKeys.add(key);
    }

    final remainingEntries = event.extras.entries.toList()
      ..sort((left, right) => left.key.compareTo(right.key));
    for (final entry in remainingEntries) {
      if (usedExtraKeys.contains(entry.key)) {
        continue;
      }
      addSegment(entry.value);
      includedExtraKeys.add(entry.key);
    }

    final assembledText = segments.join(' | ');
    final normalizedText = _normalize(segments.join(' '));

    return NotificationTextAssembly(
      assembledText: assembledText,
      normalizedText: normalizedText,
      segments: segments,
      includedExtraKeys: includedExtraKeys,
    );
  }

  String normalizeForFingerprint(String text) {
    return _normalize(text).replaceAll(RegExp(r'[^a-z0-9 ]+'), ' ').trim();
  }

  String _sanitizeSegment(String? value) {
    if (value == null) {
      return '';
    }

    return value
        .replaceAll(RegExp(r'[\r\n\t]+'), ' ')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
  }

  String _normalize(String value) {
    return value
        .toLowerCase()
        .replaceAll(RegExp(r'[\r\n\t]+'), ' ')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
  }
}
