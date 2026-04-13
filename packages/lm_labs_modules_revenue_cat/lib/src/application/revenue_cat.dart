import 'package:lm_labs_modules_revenue_cat/src/application/async_revenue_cat.dart';
import 'package:riverpod/riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'revenue_cat.g.dart';

/// Synchronous provider to ensure RevenueCat is ready (waits for asyncRevenueCat).
@riverpod
void revenueCat(Ref ref) => ref.watch(asyncRevenueCatProvider).requireValue;
