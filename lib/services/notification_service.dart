import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';

class NotificationService {
  NotificationService({FirebaseMessaging? messaging}) : _messaging = messaging;

  final FirebaseMessaging? _messaging;

  bool get isAvailable => !kIsWeb && Firebase.apps.isNotEmpty;

  FirebaseMessaging? get _instance {
    if (!isAvailable) {
      return null;
    }

    return _messaging ?? FirebaseMessaging.instance;
  }

  Future<NotificationSettings?> requestPermission() {
    return _instance?.requestPermission() ??
        Future<NotificationSettings?>.value();
  }

  Future<String?> getToken() {
    return _instance?.getToken() ?? Future<String?>.value();
  }

  Stream<RemoteMessage> get foregroundMessages {
    if (!isAvailable) {
      return const Stream<RemoteMessage>.empty();
    }

    return FirebaseMessaging.onMessage;
  }
}
