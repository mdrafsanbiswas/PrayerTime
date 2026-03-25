import 'package:shared_preferences/shared_preferences.dart';

import 'cache_key.dart';
import 'cache_service.dart';

final class SharedPreferencesService implements CacheService {
  SharedPreferencesService(this.preferences);

  final SharedPreferences preferences;

  @override
  Future<String?> readString(CacheKey key) async {
    return preferences.getString(key.name);
  }

  @override
  Future<bool> writeString(CacheKey key, String value) async {
    return preferences.setString(key.name, value);
  }
}
