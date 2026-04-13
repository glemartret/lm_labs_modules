import 'package:riverpod/riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'one_signal_config.g.dart';

@riverpod
OneSignalConfig oneSignalConfig(Ref ref) =>
    throw UnimplementedError('OneSignalConfig must be overridden');

class OneSignalConfig {
  final String appId;

  const OneSignalConfig({required this.appId});
}
