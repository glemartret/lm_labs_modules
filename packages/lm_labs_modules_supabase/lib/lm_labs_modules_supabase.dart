import 'package:lm_labs_modules_core/lm_labs_modules.dart';
import 'package:lm_labs_modules_supabase/src/application/async_supabase.dart';
import 'package:lm_labs_modules_supabase/src/application/supabase.dart';
import 'package:lm_labs_modules_supabase/src/application/supabase_config.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

export 'package:lm_labs_modules_supabase/src/application/remote_config/supabase_remote_config.dart';
export 'package:lm_labs_modules_supabase/src/application/supabase.dart';
export 'package:supabase_flutter/supabase_flutter.dart'
    show PostgrestQueryBuilder, Session, User;

class LmLabsModulesSupabase extends LmLabsModule {
  final String url;
  final String anonKey;

  const LmLabsModulesSupabase({required this.url, required this.anonKey});

  @override
  List<Override> get overrides => [
    supabaseConfigProvider.overrideWithValue(
      SupabaseConfig(url: url, anonKey: anonKey),
    ),
  ];

  @override
  Future<void> init(Ref ref) async => ref.watch(asyncSupabaseProvider.future);

  @override
  Future<void> onDispose(Ref ref) async {
    ref
      ..invalidate(asyncSupabaseProvider)
      ..invalidate(supabaseProvider);
  }
}
