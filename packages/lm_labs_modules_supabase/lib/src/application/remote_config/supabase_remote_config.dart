import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:lm_labs_modules_supabase/src/domain/remote_config_update.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseRemoteConfig {
  /// Mimics `FirebaseRemoteConfig.instance`
  static SupabaseRemoteConfig? _instance;
  static SupabaseRemoteConfig get instance {
    if (_instance == null) {
      throw Exception(
        'SupabaseRemoteConfig is not initialized. Call initialize() first.',
      );
    }
    return _instance!;
  }

  final SupabaseClient _supabaseClient;
  final Map<String, dynamic> _config = {};
  final Map<String, dynamic> _defaultConfig = {};
  final StreamController<RemoteConfigUpdate> _configUpdatedController =
      StreamController.broadcast();
  bool _hasFetched = false;

  final String _appPackage;

  SupabaseRemoteConfig(this._supabaseClient, this._appPackage);

  /// Mimic FirebaseRemoteConfig.onConfigUpdated Stream
  Stream<RemoteConfigUpdate> get onConfigUpdated =>
      _configUpdatedController.stream;

  /// Activate the latest fetched values
  Future<bool> activate() async {
    if (!_hasFetched) {
      return false; // No new values fetched yet
    }

    try {
      final response = await _supabaseClient
          .from('remote_config')
          .select()
          .eq('app_package', _appPackage);
      var updated = false;
      final updatedKeys = <String>[];

      for (final item in response) {
        final key = item['key'];
        final newValue = item['value'];
        if (_config[key] != newValue) {
          _config[key] = newValue;
          updatedKeys.add(key);
          updated = true;
        }
      }

      if (updated) {
        _configUpdatedController.add(
          RemoteConfigUpdate(updatedKeys: updatedKeys),
        );
      }

      return updated;
    } catch (e) {
      debugPrint('Error activating remote config: $e');
    }

    return false;
  }

  /// Fetch and activate remote config
  Future<void> fetchAndActivate() async {
    try {
      final response = await _supabaseClient
          .from('remote_config')
          .select()
          .eq('app_package', _appPackage);
      if (response.isNotEmpty) {
        for (final item in response) {
          _config[item['key']] = item['value'];
        }
      }
    } catch (e) {
      debugPrint('Error fetching remote config: $e');
    }
    _hasFetched = true;
    _setupRealtimeListener();
  }

  bool getBool(String key) =>
      (_config[key]?.toString().toLowerCase() ??
          _defaultConfig[key]?.toString().toLowerCase() ??
          'false') ==
      'true';

  double getDouble(String key) =>
      double.tryParse(
        _config[key]?.toString() ?? _defaultConfig[key]?.toString() ?? '',
      ) ??
      0.0;

  int getInt(String key) =>
      int.tryParse(
        _config[key]?.toString() ?? _defaultConfig[key]?.toString() ?? '',
      ) ??
      0;

  String getString(String key) =>
      _config[key]?.toString() ?? _defaultConfig[key]?.toString() ?? '';

  Future<void> setDefaults(Map<String, dynamic> defaultParameters) async {
    _defaultConfig.addAll(defaultParameters);
  }

  /// Set up real-time listener for config updates
  void _setupRealtimeListener() {
    _supabaseClient
        .from('remote_config')
        .stream(primaryKey: ['key'])
        .eq('app_package', _appPackage)
        .listen((data) {
          final updatedKeys = <String>[];

          for (final item in data) {
            _config[item['key']] = item['value'];
            updatedKeys.add(item['key']);
          }

          if (updatedKeys.isNotEmpty) {
            _configUpdatedController.add(
              RemoteConfigUpdate(updatedKeys: updatedKeys),
            );
          }
        });
  }

  static Future<void> initialize(
    SupabaseClient client,
    String appPackage,
  ) async {
    _instance = SupabaseRemoteConfig(client, appPackage);
    await _instance!.fetchAndActivate();
  }
}
