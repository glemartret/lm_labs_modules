// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'revenue_cat_config.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(revenueCatConfig)
const revenueCatConfigProvider = RevenueCatConfigProvider._();

final class RevenueCatConfigProvider
    extends
        $FunctionalProvider<
          RevenueCatConfig,
          RevenueCatConfig,
          RevenueCatConfig
        >
    with $Provider<RevenueCatConfig> {
  const RevenueCatConfigProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'revenueCatConfigProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$revenueCatConfigHash();

  @$internal
  @override
  $ProviderElement<RevenueCatConfig> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  RevenueCatConfig create(Ref ref) {
    return revenueCatConfig(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(RevenueCatConfig value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<RevenueCatConfig>(value),
    );
  }
}

String _$revenueCatConfigHash() => r'43364c29e384d5effd329f3ab7ab68f8743c2699';
