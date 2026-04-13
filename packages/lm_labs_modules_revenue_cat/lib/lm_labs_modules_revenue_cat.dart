import 'package:lm_labs_modules_core/lm_labs_modules.dart';
import 'package:lm_labs_modules_revenue_cat/src/application/async_revenue_cat.dart';
import 'package:lm_labs_modules_revenue_cat/src/application/revenue_cat.dart';
import 'package:lm_labs_modules_revenue_cat/src/application/revenue_cat_config.dart';
import 'package:lm_labs_modules_supabase/lm_labs_modules_supabase.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

export 'package:lm_labs_modules_revenue_cat/src/application/revenue_cat.dart';
export 'package:purchases_flutter/purchases_flutter.dart';

class LmLabsModulesRevenueCat extends LmLabsModule {
  final String apiKey;

  const LmLabsModulesRevenueCat({
    required this.apiKey,
  });

  @override
  List<Type> get dependencies => [
    LmLabsModulesSupabase,
  ];

  @override
  List<Override> get overrides => [
    revenueCatConfigProvider.overrideWithValue(
      RevenueCatConfig(apiKey: apiKey),
    ),
  ];

  @override
  Future<void> init(Ref ref) async => ref.watch(asyncRevenueCatProvider.future);

  @override
  Future<void> onDispose(Ref ref) async {
    ref
      ..invalidate(asyncRevenueCatProvider)
      ..invalidate(revenueCatProvider);
  }
}
