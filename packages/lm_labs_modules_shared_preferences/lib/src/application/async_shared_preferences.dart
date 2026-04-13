import 'package:riverpod/riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'async_shared_preferences.g.dart';

@Riverpod(keepAlive: true)
Future<SharedPreferences> asyncSharedPreferences(Ref ref) =>
    SharedPreferences.getInstance();
