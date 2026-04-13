import 'package:lm_labs_modules_secure_storage/lm_labs_modules_secure_storage.dart';
import 'package:lm_labs_modules_supabase/src/application/remote_config/supabase_remote_config.dart';
import 'package:lm_labs_modules_supabase/src/application/supabase_config.dart';
import 'package:lm_labs_modules_supabase/src/application/supabase_secure_storage.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:riverpod/riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'async_supabase.g.dart';

@Riverpod(keepAlive: true)
Future<Supabase> asyncSupabase(Ref ref) async {
  ref.onDispose(() {
    Supabase.instance.dispose().ignore();
  });

  final infos = await PackageInfo.fromPlatform();

  final config = ref.watch(supabaseConfigProvider);

  final supabase = await Supabase.initialize(
    url: config.url,
    anonKey: config.anonKey,
    headers: {
      'app_package': infos.packageName,
    },
    authOptions: FlutterAuthClientOptions(
      localStorage: SupabaseSecureStorage(
        ref.watch(secureStorageProvider),
      ),
    ),
  );

  if (supabase.client.auth.currentSession == null) {
    await supabase.client.auth.signInAnonymously(
      data: {
        'app_package': infos.packageName,
      },
    );
  }

  // Init Remote Config
  await SupabaseRemoteConfig.initialize(supabase.client, infos.packageName);
  // Fetch remote config
  final remoteConfig = SupabaseRemoteConfig.instance;
  await remoteConfig.setDefaults({
    'RECOMMENDED_VERSION': '0.0.0+0',
    'REQUIRED_VERSION': '0.0.0+0',
    'MAINTENANCE': false,
  });
  await remoteConfig.fetchAndActivate().timeout(const Duration(seconds: 15));

  return supabase;
}
