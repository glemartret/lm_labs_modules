// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'async_one_signal.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(asyncOneSignal)
const asyncOneSignalProvider = AsyncOneSignalProvider._();

final class AsyncOneSignalProvider
    extends $FunctionalProvider<AsyncValue<void>, void, FutureOr<void>>
    with $FutureModifier<void>, $FutureProvider<void> {
  const AsyncOneSignalProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'asyncOneSignalProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$asyncOneSignalHash();

  @$internal
  @override
  $FutureProviderElement<void> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<void> create(Ref ref) {
    return asyncOneSignal(ref);
  }
}

String _$asyncOneSignalHash() => r'4de1c3026ed63e4df512ba69099658923dd1b3d1';
