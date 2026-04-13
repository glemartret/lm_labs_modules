// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'supabase.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(supabase)
const supabaseProvider = SupabaseProvider._();

final class SupabaseProvider
    extends $FunctionalProvider<Supabase, Supabase, Supabase>
    with $Provider<Supabase> {
  const SupabaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'supabaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$supabaseHash();

  @$internal
  @override
  $ProviderElement<Supabase> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Supabase create(Ref ref) {
    return supabase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Supabase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Supabase>(value),
    );
  }
}

String _$supabaseHash() => r'0eaf4eb4454ad5fce635b5c1b45b8fb5b37858b1';
