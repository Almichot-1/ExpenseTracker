import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../application/notification_bridge_debug_controller.dart';
import '../application/notification_bridge_debug_state.dart';
import '../domain/models/normalized_notification.dart';

class NotificationBridgeDebugApp extends StatelessWidget {
  const NotificationBridgeDebugApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const NotificationBridgeDebugScreen();
  }
}

class NotificationBridgeDebugScreen extends ConsumerStatefulWidget {
  const NotificationBridgeDebugScreen({super.key});

  @override
  ConsumerState<NotificationBridgeDebugScreen> createState() =>
      _NotificationBridgeDebugScreenState();
}

class _NotificationBridgeDebugScreenState
    extends ConsumerState<NotificationBridgeDebugScreen> {
  late final AppLifecycleListener _appLifecycleListener;

  @override
  void initState() {
    super.initState();
    _appLifecycleListener = AppLifecycleListener(
      onResume: ref
          .read(notificationBridgeDebugControllerProvider.notifier)
          .refreshPermissionStatus,
    );
  }

  @override
  void dispose() {
    _appLifecycleListener.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(notificationBridgeDebugControllerProvider);
    final controller = ref.read(
      notificationBridgeDebugControllerProvider.notifier,
    );
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notification Bridge'),
        actions: [
          IconButton(
            tooltip: 'Refresh permission status',
            onPressed: controller.refreshPermissionStatus,
            icon: const Icon(Icons.refresh_rounded),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: [
          _StatusCard(state: state),
          const SizedBox(height: 16),
          if (state.lastErrorMessage != null) ...[
            _InlineErrorCard(message: state.lastErrorMessage!),
            const SizedBox(height: 16),
          ],
          if (!state.isPermissionResolved)
            const _LoadingCard()
          else if (!state.isPermissionGranted)
            _PermissionEmptyState(
              onOpenSettings: controller.openNotificationListenerSettings,
              isOpeningSettings: state.isOpeningSettings,
            )
          else if (state.recentEvents.isEmpty)
            const _NoEventsState()
          else ...[
            Text(
              'Recent normalized events',
              style: theme.textTheme.headlineSmall,
            ),
            const SizedBox(height: 12),
            for (final event in state.recentEvents) ...[
              _NotificationEventCard(event: event),
              const SizedBox(height: 12),
            ],
          ],
        ],
      ),
    );
  }
}

class _StatusCard extends StatelessWidget {
  const _StatusCard({required this.state});

  final NotificationBridgeDebugState state;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final accessLabel = !state.isPermissionResolved
        ? 'Checking access'
        : state.isPermissionGranted
        ? 'Access enabled'
        : 'Access disabled';
    final listeningLabel = state.isListening ? 'Listening' : 'Idle';
    final statusColor = state.isPermissionGranted
        ? const Color(0xFF1D7A67)
        : const Color(0xFFA95C21);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Android notification bridge',
              style: theme.textTheme.headlineMedium,
            ),
            const SizedBox(height: 8),
            Text(
              'This screen verifies that Kotlin notification capture is reaching Flutter through the explicit channel bridge.',
              style: theme.textTheme.bodyLarge,
            ),
            const SizedBox(height: 20),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _StatusChip(label: accessLabel, color: statusColor),
                _StatusChip(
                  label: listeningLabel,
                  color: state.isListening
                      ? const Color(0xFF2D6A4F)
                      : const Color(0xFF5F6C68),
                ),
                _StatusChip(
                  label: '${state.recentEvents.length} event(s)',
                  color: const Color(0xFF375A7F),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _PermissionEmptyState extends StatelessWidget {
  const _PermissionEmptyState({
    required this.onOpenSettings,
    required this.isOpeningSettings,
  });

  final Future<void> Function() onOpenSettings;
  final bool isOpeningSettings;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Notification access is off',
              style: theme.textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text(
              'Enable Android notification access so the app can receive normalized transaction events from supported finance apps.',
              style: theme.textTheme.bodyLarge,
            ),
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: isOpeningSettings ? null : onOpenSettings,
              icon: const Icon(Icons.settings_rounded),
              label: Text(
                isOpeningSettings
                    ? 'Opening settings...'
                    : 'Open Android settings',
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NoEventsState extends StatelessWidget {
  const _NoEventsState();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Bridge is ready', style: theme.textTheme.headlineSmall),
            const SizedBox(height: 8),
            Text(
              'Notification access is enabled. Trigger a transaction notification on the device to verify that normalized events appear here.',
              style: theme.textTheme.bodyLarge,
            ),
          ],
        ),
      ),
    );
  }
}

class _LoadingCard extends StatelessWidget {
  const _LoadingCard();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            const SizedBox.square(
              dimension: 24,
              child: CircularProgressIndicator(strokeWidth: 2.5),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                'Checking Android notification access...',
                style: theme.textTheme.bodyLarge,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InlineErrorCard extends StatelessWidget {
  const _InlineErrorCard({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFFFFF1E8),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.warning_amber_rounded, color: Color(0xFFA95C21)),
            const SizedBox(width: 12),
            Expanded(child: Text(message)),
          ],
        ),
      ),
    );
  }
}

class _NotificationEventCard extends StatelessWidget {
  const _NotificationEventCard({required this.event});

  final NormalizedNotification event;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final extrasPreview = event.extras.entries.take(4).toList(growable: false);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(event.appLabel, style: theme.textTheme.titleMedium),
                      const SizedBox(height: 2),
                      Text(
                        event.packageName,
                        style: theme.textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  _formatTimestamp(event.postedAt),
                  style: theme.textTheme.bodyMedium,
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(event.displayTitle, style: theme.textTheme.titleMedium),
            const SizedBox(height: 6),
            Text(event.displayText, style: theme.textTheme.bodyLarge),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                Chip(label: Text('key ${event.notificationKey}')),
                if (event.channelId != null && event.channelId!.isNotEmpty)
                  Chip(label: Text('channel ${event.channelId}')),
                if (event.tag != null && event.tag!.isNotEmpty)
                  Chip(label: Text('tag ${event.tag}')),
                Chip(label: Text(event.isOngoing ? 'ongoing' : 'posted')),
              ],
            ),
            if (extrasPreview.isNotEmpty) ...[
              const SizedBox(height: 16),
              Text('Extras', style: theme.textTheme.titleMedium),
              const SizedBox(height: 8),
              for (final entry in extrasPreview) ...[
                Text(
                  '${entry.key}: ${entry.value}',
                  style: theme.textTheme.bodyMedium,
                ),
                const SizedBox(height: 4),
              ],
              if (event.extras.length > extrasPreview.length)
                Text(
                  '+ ${event.extras.length - extrasPreview.length} more extra field(s)',
                  style: theme.textTheme.bodyMedium,
                ),
            ],
          ],
        ),
      ),
    );
  }

  static String _formatTimestamp(DateTime dateTime) {
    final local = dateTime.toLocal();
    final month = local.month.toString().padLeft(2, '0');
    final day = local.day.toString().padLeft(2, '0');
    final hour = local.hour.toString().padLeft(2, '0');
    final minute = local.minute.toString().padLeft(2, '0');
    final second = local.second.toString().padLeft(2, '0');
    return '${local.year}-$month-$day $hour:$minute:$second';
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Text(
          label,
          style: TextStyle(color: color, fontWeight: FontWeight.w700),
        ),
      ),
    );
  }
}
