import 'package:lm_labs_modules_core/lm_labs_modules.dart';
import 'package:lm_labs_modules_one_signal/src/application/async_one_signal.dart';
import 'package:lm_labs_modules_one_signal/src/application/one_signal.dart';
import 'package:lm_labs_modules_one_signal/src/application/one_signal_config.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

export 'package:lm_labs_modules_one_signal/src/application/one_signal.dart';
export 'package:onesignal_flutter/onesignal_flutter.dart';

class LmLabsModulesOneSignal extends LmLabsModule {
  final String appId;

  const LmLabsModulesOneSignal({
    required this.appId,
  });

  @override
  List<Override> get overrides => [
    oneSignalConfigProvider.overrideWithValue(
      OneSignalConfig(appId: appId),
    ),
  ];

  @override
  Future<void> init(Ref ref) async => ref.watch(asyncOneSignalProvider.future);

  @override
  Future<void> onDispose(Ref ref) async {
    ref
      ..invalidate(asyncOneSignalProvider)
      ..invalidate(oneSignalProvider);
  }
}
