import 'dart:async';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:storage_view_plus/storage_view_plus.dart';

class SharedPreferencesAsyncDriver implements StorageDriver {
  final SharedPreferencesAsync _sharedPreferences;

  const SharedPreferencesAsyncDriver(this._sharedPreferences);

  @override
  Future<Set<String>> getKeys() async => await _sharedPreferences.getKeys();

  @override
  Future<T?> read<T>(String key) async => switch (T) {
        const (int) => await _sharedPreferences.getInt(key) as T?,
        const (double) => await _sharedPreferences.getDouble(key) as T?,
        const (String) => await _sharedPreferences.getString(key) as T?,
        const (List<String>) =>
          await _sharedPreferences.getStringList(key) as T?,
        const (bool) => await _sharedPreferences.getBool(key) as T?,
        _ => throw UnsupportedError(
            'Unsupported type: $T. Supported types are int, double, String, List<String>, and bool.',
          ),
      };

  @override
  Future<void> write<T>({required String key, required T value}) async {
    return switch (value) {
      int value => await _sharedPreferences.setInt(key, value),
      double value => await _sharedPreferences.setDouble(key, value),
      String value => await _sharedPreferences.setString(key, value),
      List<String> value => await _sharedPreferences.setStringList(key, value),
      bool value => await _sharedPreferences.setBool(key, value),
      _ => throw UnsupportedError(
          'Unsupported type: $T. Supported types are int, double, String, List<String>, and bool.',
        ),
    };
  }

  @override
  Future<void> delete(String key) async {
    await _sharedPreferences.remove(key);
  }
}
