// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'async_supabase.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(asyncSupabase)
const asyncSupabaseProvider = AsyncSupabaseProvider._();

final class AsyncSupabaseProvider
    extends
        $FunctionalProvider<AsyncValue<Supabase>, Supabase, FutureOr<Supabase>>
    with $FutureModifier<Supabase>, $FutureProvider<Supabase> {
  const AsyncSupabaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'asyncSupabaseProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$asyncSupabaseHash();

  @$internal
  @override
  $FutureProviderElement<Supabase> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Supabase> create(Ref ref) {
    return asyncSupabase(ref);
  }
}

String _$asyncSupabaseHash() => r'b0fc943be9c03f9a80d5021be11cd21a4b61413c';
