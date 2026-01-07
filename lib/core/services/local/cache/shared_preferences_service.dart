import 'package:shared_preferences/shared_preferences.dart';
import 'package:tech_nest_admin/core/services/local/cache/cache_service.dart';

class SharedPreferencesService extends CacheService {
  final SharedPreferences _prefs;

  SharedPreferencesService(this._prefs);

  @override
  Future<bool> setData({required String key, required Object value}) async {
    if (value is String) {
      return await _prefs.setString(key, value);
    } else if (value is bool) {
      return await _prefs.setBool(key, value);
    } else if (value is int) {
      return await _prefs.setInt(key, value);
    } else if (value is double) {
      return await _prefs.setDouble(key, value);
    } else {
      throw UnsupportedError('Type not supported');
    }
  }

  @override
  Object? get(String key) => _prefs.get(key);

  @override
  bool containsKey(String key) => _prefs.containsKey(key);

  @override
  Future<bool> remove(String key) => _prefs.remove(key);

  @override
  Future<bool> clear() => _prefs.clear();
}
