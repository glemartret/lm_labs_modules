import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseSecureStorage extends LocalStorage {
  static const supabasePersistSessionKey = 'SUPABASE_PERSIST_SESSION_KEY';

  final FlutterSecureStorage storage;

  SupabaseSecureStorage(this.storage);

  @override
  Future<String?> accessToken() async =>
      storage.read(key: supabasePersistSessionKey);

  @override
  Future<bool> hasAccessToken() async =>
      storage.containsKey(key: supabasePersistSessionKey);

  @override
  Future<void> initialize() async {}

  @override
  Future<void> persistSession(String persistSessionString) async => storage
      .write(key: supabasePersistSessionKey, value: persistSessionString);

  @override
  Future<void> removePersistedSession() async =>
      storage.delete(key: supabasePersistSessionKey);
}
