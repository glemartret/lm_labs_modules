// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'one_signal_config.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(oneSignalConfig)
const oneSignalConfigProvider = OneSignalConfigProvider._();

final class OneSignalConfigProvider
    extends
        $FunctionalProvider<OneSignalConfig, OneSignalConfig, OneSignalConfig>
    with $Provider<OneSignalConfig> {
  const OneSignalConfigProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'oneSignalConfigProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$oneSignalConfigHash();

  @$internal
  @override
  $ProviderElement<OneSignalConfig> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  OneSignalConfig create(Ref ref) {
    return oneSignalConfig(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(OneSignalConfig value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<OneSignalConfig>(value),
    );
  }
}

String _$oneSignalConfigHash() => r'd7795f9774cc56f0cb44a0e294c875953974a2fb';
