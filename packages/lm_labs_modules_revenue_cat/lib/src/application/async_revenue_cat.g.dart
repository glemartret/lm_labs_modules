// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'async_revenue_cat.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Async provider to initialize RevenueCat Purchases with the current Supabase user ID.
/// Use this in any feature to ensure RevenueCat is configured before paywall or purchase logic.

@ProviderFor(asyncRevenueCat)
const asyncRevenueCatProvider = AsyncRevenueCatProvider._();

/// Async provider to initialize RevenueCat Purchases with the current Supabase user ID.
/// Use this in any feature to ensure RevenueCat is configured before paywall or purchase logic.

final class AsyncRevenueCatProvider
    extends $FunctionalProvider<AsyncValue<void>, void, FutureOr<void>>
    with $FutureModifier<void>, $FutureProvider<void> {
  /// Async provider to initialize RevenueCat Purchases with the current Supabase user ID.
  /// Use this in any feature to ensure RevenueCat is configured before paywall or purchase logic.
  const AsyncRevenueCatProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'asyncRevenueCatProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$asyncRevenueCatHash();

  @$internal
  @override
  $FutureProviderElement<void> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<void> create(Ref ref) {
    return asyncRevenueCat(ref);
  }
}

String _$asyncRevenueCatHash() => r'c34f8ae4e81b092238e7d77aec426922bb4efb28';
