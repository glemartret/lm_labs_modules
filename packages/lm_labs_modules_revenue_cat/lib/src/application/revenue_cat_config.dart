import 'package:riverpod/riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'revenue_cat_config.g.dart';

@riverpod
RevenueCatConfig revenueCatConfig(Ref ref) =>
    throw UnimplementedError('RevenueCatConfig must be overridden');

class RevenueCatConfig {
  final String apiKey;

  const RevenueCatConfig({required this.apiKey});
}
