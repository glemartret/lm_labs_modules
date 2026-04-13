import 'package:lm_labs_modules_core/lm_labs_modules.dart';
import 'package:lm_labs_modules_secure_storage/src/application/secure_storage.dart';
import 'package:riverpod/riverpod.dart';

export 'package:lm_labs_modules_secure_storage/src/application/secure_storage.dart';

class LmLabsModulesSecureStorage extends LmLabsModule {
  const LmLabsModulesSecureStorage();

  @override
  Future<void> init(Ref ref) async {
    ref.watch(secureStorageProvider);
  }

  @override
  Future<void> onDispose(Ref ref) async {
    ref.invalidate(secureStorageProvider);
  }
}
