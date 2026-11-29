import 'dart:async';
import 'dart:ui' show PlatformDispatcher;

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import '../../../core/navigation/app_navigator.dart';
import '../../../core/services/notification_service.dart';
import 'post_store.dart';
import 'post_strings.dart';

/// Push handling for incoming letters. Started only after the user agreed to Bushra's Post.
///  • app in background / closed: the system shows the FCM notification (channel `bushra_post`);
///    tapping it → onMessageOpenedApp / getInitialMessage → opens the letter.
///  • app in foreground: FCM shows nothing, so a local notification is shown instead.
class PostPush {
  PostPush._();

  static const channelId = 'bushra_post';
  static const _notificationId = 260001;
  static bool _started = false;
  static StreamSubscription<RemoteMessage>? _onMsg, _onOpen;
  static StreamSubscription<String>? _onToken;

  static Future<void> requestPermission() async {
    try {
      await FirebaseMessaging.instance.requestPermission();
    } catch (e) {
      debugPrint('PostPush.requestPermission: $e');
    }
  }

  static void start() {
    if (_started) return;
    _started = true;
    unawaited(_ensureChannel());

    _onToken = FirebaseMessaging.instance.onTokenRefresh.listen(
      (t) => unawaited(PostStore.instance.onTokenRefresh(t)),
    );

    _onMsg = FirebaseMessaging.onMessage.listen((m) async {
      if (m.data['type'] != 'post') return;
      await PostStore.instance.refresh(force: true);
      final s = PostStrings.forLang(PostStore.instance.lang);
      final name = PostStore.instance.birdName;
      await _showLocal(
        s.t('push_title', name: name),
        s.t('push_body'),
        m.data['letterId'] as String?,
      );
    });

    _onOpen = FirebaseMessaging.onMessageOpenedApp.listen((m) {
      if (m.data['type'] == 'post') _open(m.data['letterId'] as String?);
    });

    FirebaseMessaging.instance.getInitialMessage().then((m) {
      if (m != null && m.data['type'] == 'post')
        _open(m.data['letterId'] as String?);
    });
  }

  static void stop() {
    _onMsg?.cancel();
    _onOpen?.cancel();
    _onToken?.cancel();
    _started = false;
  }

  static void _open(String? id) {
    unawaited(PostStore.instance.refresh(force: true));
    AppRoutes.handle(id == null ? 'post' : 'post:$id');
  }

  static Future<void> _ensureChannel() async {
    try {
      final android = NotificationService().plugin
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >();
      final s = PostStrings.forLang(PostStore.instance.lang);
      final name = PostStore.instance.birdName;
      await android?.createNotificationChannel(
        AndroidNotificationChannel(
          channelId,
          s.t('notif_channel', name: name),
          description: s.t('notif_channel_desc', name: name),
          importance: Importance.high,
        ),
      );
    } catch (e) {
      debugPrint('PostPush._ensureChannel: $e');
    }
  }

  static Future<void> _showLocal(String title, String body, String? id) async {
    try {
      await NotificationService().plugin.show(
        id: _notificationId,
        title: title,
        body: body,
        notificationDetails: const NotificationDetails(
          android: AndroidNotificationDetails(
            channelId,
            'Boshra',
            importance: Importance.high,
            priority: Priority.high,
          ),
          iOS: DarwinNotificationDetails(),
        ),
        payload: id == null ? 'post' : 'post:$id',
      );
    } catch (e) {
      debugPrint('PostPush._showLocal: $e');
    }
  }
}

/// Current device language code without needing a BuildContext.
class WidgetsLang {
  static String get code => PlatformDispatcher.instance.locale.languageCode;
}
