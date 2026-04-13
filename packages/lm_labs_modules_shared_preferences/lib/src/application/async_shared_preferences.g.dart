// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'async_shared_preferences.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(asyncSharedPreferences)
const asyncSharedPreferencesProvider = AsyncSharedPreferencesProvider._();

final class AsyncSharedPreferencesProvider
    extends
        $FunctionalProvider<
          AsyncValue<SharedPreferences>,
          SharedPreferences,
          FutureOr<SharedPreferences>
        >
    with
        $FutureModifier<SharedPreferences>,
        $FutureProvider<SharedPreferences> {
  const AsyncSharedPreferencesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'asyncSharedPreferencesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$asyncSharedPreferencesHash();

  @$internal
  @override
  $FutureProviderElement<SharedPreferences> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<SharedPreferences> create(Ref ref) {
    return asyncSharedPreferences(ref);
  }
}

String _$asyncSharedPreferencesHash() =>
    r'895faa8adabaedef3a9de30b425985bcb88d46c1';
