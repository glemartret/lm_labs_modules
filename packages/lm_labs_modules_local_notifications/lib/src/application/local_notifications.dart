import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:lm_labs_modules_local_notifications/src/application/async_local_notifications.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'local_notifications.g.dart';

@Riverpod(keepAlive: true)
FlutterLocalNotificationsPlugin localNotifications(Ref ref) =>
    ref.watch(asyncLocalNotificationsProvider).requireValue;
