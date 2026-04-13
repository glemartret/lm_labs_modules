import 'package:lm_labs_modules_core/lm_labs_modules.dart';
import 'package:lm_labs_modules_shared_preferences/src/application/async_shared_preferences.dart';
import 'package:lm_labs_modules_shared_preferences/src/application/shared_preferences.dart';
import 'package:riverpod/riverpod.dart';

export 'package:lm_labs_modules_shared_preferences/src/application/shared_preferences.dart';

class LmLabsModulesSharedPreferences extends LmLabsModule {
  const LmLabsModulesSharedPreferences();

  @override
  Future<void> init(Ref ref) async =>
      ref.watch(asyncSharedPreferencesProvider.future);

  @override
  Future<void> onDispose(Ref ref) async {
    ref
      ..invalidate(asyncSharedPreferencesProvider)
      ..invalidate(sharedPreferencesProvider);
  }
}
