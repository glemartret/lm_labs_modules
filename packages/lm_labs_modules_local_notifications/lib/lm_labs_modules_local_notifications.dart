import 'package:lm_labs_modules_core/lm_labs_modules.dart';
import 'package:lm_labs_modules_local_notifications/src/application/async_local_notifications.dart';
import 'package:lm_labs_modules_local_notifications/src/application/local_notifications.dart';
import 'package:riverpod/riverpod.dart';

export 'package:flutter_local_notifications/flutter_local_notifications.dart';
export 'package:lm_labs_modules_local_notifications/src/application/local_notifications.dart';
export 'package:timezone/timezone.dart';

class LmLabsModulesLocalNotifications extends LmLabsModule {
  const LmLabsModulesLocalNotifications();

  @override
  Future<void> init(Ref ref) async {
    ref.watch(asyncLocalNotificationsProvider);
  }

  @override
  Future<void> onDispose(Ref ref) async {
    ref
      ..invalidate(asyncLocalNotificationsProvider)
      ..invalidate(localNotificationsProvider);
  }
}
