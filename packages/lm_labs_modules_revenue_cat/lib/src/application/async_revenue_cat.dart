import 'package:lm_labs_modules_revenue_cat/src/application/revenue_cat_config.dart';
import 'package:lm_labs_modules_supabase/lm_labs_modules_supabase.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import 'package:riverpod/riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'async_revenue_cat.g.dart';

/// Async provider to initialize RevenueCat Purchases with the current Supabase user ID.
/// Use this in any feature to ensure RevenueCat is configured before paywall or purchase logic.
@Riverpod(keepAlive: true)
Future<void> asyncRevenueCat(Ref ref) async {
  final config = ref.watch(revenueCatConfigProvider);

  final userId = ref.watch(
    supabaseProvider.select((supabase) => supabase.client.auth.currentUser?.id),
  );
  if (userId == null) {
    throw Exception('No authenticated user found for RevenueCat.');
  }

  final configuration = PurchasesConfiguration(config.apiKey)
    ..appUserID = userId;

  await Purchases.setLogLevel(LogLevel.debug);
  await Purchases.configure(configuration);
  await Purchases.collectDeviceIdentifiers();

  await Purchases.restorePurchases();
}
