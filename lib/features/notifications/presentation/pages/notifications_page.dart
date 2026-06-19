import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../services/service_providers.dart';
import '../../../../shared/widgets/adaptive_content.dart';
import '../../../../shared/widgets/empty_state.dart';
import '../providers/notification_providers.dart';

class NotificationsPage extends ConsumerStatefulWidget {
  const NotificationsPage({super.key});

  @override
  ConsumerState<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends ConsumerState<NotificationsPage> {
  NotificationSettings? _settings;
  final List<RemoteMessage> _messages = [];

  Future<void> _requestPermission() async {
    final settings = await ref
        .read(notificationServiceProvider)
        .requestPermission();
    if (!mounted) {
      return;
    }

    setState(() => _settings = settings);
    await ref
        .read(analyticsServiceProvider)
        .logNotificationPermission(
          settings?.authorizationStatus.name ?? 'unavailable',
        );
    ref.invalidate(notificationTokenProvider);
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(foregroundMessagesProvider, (previous, next) {
      final message = next.asData?.value;
      if (message == null) {
        return;
      }

      setState(() => _messages.insert(0, message));
    });

    final theme = Theme.of(context);
    final isAvailable = ref.watch(notificationAvailabilityProvider);
    final token = ref
        .watch(notificationTokenProvider)
        .maybeWhen(data: (value) => value, orElse: () => null);
    final status =
        _settings?.authorizationStatus.name ??
        (isAvailable ? 'not requested' : 'Firebase not configured');

    return Scaffold(
      appBar: AppBar(title: const Text('Notifications')),
      body: SafeArea(
        child: AdaptiveContent(
          maxWidth: 820,
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              DecoratedBox(
                decoration: BoxDecoration(
                  color: theme.colorScheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.notifications_active_outlined,
                            color: theme.colorScheme.primary,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              'Push Notification Status',
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text('Permission: $status'),
                      const SizedBox(height: 8),
                      Text(
                        token == null ? 'Token: unavailable' : 'Token: $token',
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 16),
                      FilledButton.icon(
                        onPressed: isAvailable ? _requestPermission : null,
                        icon: const Icon(Icons.notifications_outlined),
                        label: const Text('Enable Notifications'),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Text(
                'Foreground Messages',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 10),
              if (_messages.isEmpty)
                const EmptyState(
                  icon: Icons.mark_email_unread_outlined,
                  title: 'No messages yet',
                  message: 'Foreground push messages will appear here.',
                )
              else
                for (final message in _messages) _MessageTile(message: message),
            ],
          ),
        ),
      ),
    );
  }
}

class _MessageTile extends StatelessWidget {
  const _MessageTile({required this.message});

  final RemoteMessage message;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final notification = message.notification;

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: theme.colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(8),
        ),
        child: ListTile(
          leading: const Icon(Icons.notifications_outlined),
          title: Text(notification?.title ?? message.messageId ?? 'Message'),
          subtitle: Text(notification?.body ?? message.data.toString()),
        ),
      ),
    );
  }
}
