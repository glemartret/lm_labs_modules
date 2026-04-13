import 'package:lm_labs_modules_one_signal/src/application/async_one_signal.dart';
import 'package:riverpod/riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'one_signal.g.dart';

@Riverpod(keepAlive: true)
void oneSignal(Ref ref) => ref.watch(asyncOneSignalProvider).requireValue;
