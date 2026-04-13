import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:hooks_riverpod/misc.dart';

abstract class LmLabsModule {
  const LmLabsModule();

  List<Type> get dependencies => <Type>[];

  List<Override> get overrides => <Override>[];

  Future<void> init(Ref ref) async {}

  Future<void> onDispose(Ref ref);
}
