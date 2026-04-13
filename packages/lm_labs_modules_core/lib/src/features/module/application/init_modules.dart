import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:lm_labs_modules_core/lm_labs_modules.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'init_modules.g.dart';

@Riverpod(keepAlive: true)
Future<void> initModules(
  Ref ref, {
  List<LmLabsModule> modules = const [],
}) async {
  ref.onDispose(() {
    final dependentsMap = <Type, List<LmLabsModule>>{};

    for (final module in modules) {
      for (final dependency in module.dependencies) {
        dependentsMap.putIfAbsent(dependency, () => []).add(module);
      }
    }

    final disposeFutures = {};

    Future<void> safeOnDisposeModule(LmLabsModule module) async {
      // If already disposing or disposed, return the existing future.
      if (disposeFutures.containsKey(module.runtimeType)) {
        return disposeFutures[module.runtimeType];
      }

      final deps = dependentsMap[module.runtimeType] ?? [];
      await deps.map(safeOnDisposeModule).wait;

      final future = module.onDispose(ref);
      disposeFutures[module.runtimeType] = future;
      return future;
    }

    modules.map(safeOnDisposeModule);
  });

  final initFutures = {};

  Future<void> safeInitModule(LmLabsModule module) async {
    // If already initializing or initialized, return the existing future.
    if (initFutures.containsKey(module.runtimeType)) {
      return initFutures[module.runtimeType];
    }

    final deps = module.dependencies.map(
      (depType) => modules.firstWhere((e) => e.runtimeType == depType),
    );
    await deps.map(safeInitModule).wait;

    final future = module.init(ref);
    initFutures[module.runtimeType] = future;
    return future;
  }

  await modules.map(safeInitModule).wait;
}
