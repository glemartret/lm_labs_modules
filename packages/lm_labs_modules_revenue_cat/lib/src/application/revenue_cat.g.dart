// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'revenue_cat.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Synchronous provider to ensure RevenueCat is ready (waits for asyncRevenueCat).

@ProviderFor(revenueCat)
const revenueCatProvider = RevenueCatProvider._();

/// Synchronous provider to ensure RevenueCat is ready (waits for asyncRevenueCat).

final class RevenueCatProvider extends $FunctionalProvider<void, void, void>
    with $Provider<void> {
  /// Synchronous provider to ensure RevenueCat is ready (waits for asyncRevenueCat).
  const RevenueCatProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'revenueCatProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$revenueCatHash();

  @$internal
  @override
  $ProviderElement<void> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  void create(Ref ref) {
    return revenueCat(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(void value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<void>(value),
    );
  }
}

String _$revenueCatHash() => r'88deef942e52a6ee228f1fed344f4e84e866a510';
