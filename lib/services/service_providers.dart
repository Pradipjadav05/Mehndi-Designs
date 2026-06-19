import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'ad_service.dart';
import 'analytics_service.dart';
import 'firestore_service.dart';
import 'local_storage_service.dart';
import 'notification_service.dart';

final firestoreServiceProvider = Provider<FirestoreService>((ref) {
  return FirestoreService();
});

final localStorageServiceProvider = Provider<LocalStorageService>((ref) {
  return const LocalStorageService();
});

final analyticsServiceProvider = Provider<AnalyticsService>((ref) {
  return AnalyticsService();
});

final notificationServiceProvider = Provider<NotificationService>((ref) {
  return NotificationService();
});

final adServiceProvider = Provider<AdService>((ref) {
  return AdService();
});

