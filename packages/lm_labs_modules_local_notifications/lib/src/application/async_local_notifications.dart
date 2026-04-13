import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:timezone/data/latest_10y.dart';
import 'package:timezone/timezone.dart';

part 'async_local_notifications.g.dart';

@Riverpod(keepAlive: true)
Future<FlutterLocalNotificationsPlugin> asyncLocalNotifications(
  Ref ref,
) async {
  final plugin = FlutterLocalNotificationsPlugin();

  await plugin.initialize(
    InitializationSettings(
      iOS: DarwinInitializationSettings(
        requestAlertPermission: false,
        requestBadgePermission: false,
        requestSoundPermission: false,
      ),
    ),
  );

  initializeTimeZones();

  final currentTimeZone = await FlutterTimezone.getLocalTimezone();

  setLocalLocation(getLocation(currentTimeZone));

  return plugin;
}
