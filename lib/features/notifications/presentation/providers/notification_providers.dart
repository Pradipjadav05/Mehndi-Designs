import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../services/service_providers.dart';

final notificationAvailabilityProvider = Provider<bool>((ref) {
  return ref.watch(notificationServiceProvider).isAvailable;
});

final notificationTokenProvider = FutureProvider<String?>((ref) {
  return ref.watch(notificationServiceProvider).getToken();
});

final foregroundMessagesProvider = StreamProvider<RemoteMessage>((ref) {
  return ref.watch(notificationServiceProvider).foregroundMessages;
});
