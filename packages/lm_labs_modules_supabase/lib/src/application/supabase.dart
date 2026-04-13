import 'package:lm_labs_modules_supabase/src/application/async_supabase.dart';
import 'package:riverpod/riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'supabase.g.dart';

@riverpod
Supabase supabase(Ref ref) => ref.watch(asyncSupabaseProvider).requireValue;
