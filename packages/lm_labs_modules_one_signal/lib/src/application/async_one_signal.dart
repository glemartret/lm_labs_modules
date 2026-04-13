import 'package:flutter/foundation.dart';
import 'package:lm_labs_modules_one_signal/src/application/one_signal_config.dart';
import 'package:lm_labs_modules_supabase/lm_labs_modules_supabase.dart';
import 'package:onesignal_flutter/onesignal_flutter.dart';
import 'package:riverpod/riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'async_one_signal.g.dart';

@Riverpod(keepAlive: true)
Future<void> asyncOneSignal(Ref ref) async {
  final config = ref.watch(oneSignalConfigProvider);

  if (kDebugMode) {
    await OneSignal.Debug.setLogLevel(OSLogLevel.verbose);
  }

  OneSignal.initialize(config.appId);

  final userId = ref.watch(
    supabaseProvider.select((supabase) => supabase.client.auth.currentUser?.id),
  );
  if (userId != null) {
    await OneSignal.login(userId);
  }
}
