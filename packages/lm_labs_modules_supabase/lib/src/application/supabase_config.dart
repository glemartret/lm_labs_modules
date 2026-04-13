import 'package:riverpod/riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'supabase_config.g.dart';

@riverpod
SupabaseConfig supabaseConfig(Ref ref) =>
    throw UnimplementedError('SupabaseConfig must be overridden');

class SupabaseConfig {
  final String url;
  final String anonKey;
  const SupabaseConfig({required this.url, required this.anonKey});
}
