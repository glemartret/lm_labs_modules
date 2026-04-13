// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'one_signal.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(oneSignal)
const oneSignalProvider = OneSignalProvider._();

final class OneSignalProvider extends $FunctionalProvider<void, void, void>
    with $Provider<void> {
  const OneSignalProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'oneSignalProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$oneSignalHash();

  @$internal
  @override
  $ProviderElement<void> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  void create(Ref ref) {
    return oneSignal(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(void value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<void>(value),
    );
  }
}

String _$oneSignalHash() => r'32ab8d4737229d1bfa3b34b58889c10db495e126';
