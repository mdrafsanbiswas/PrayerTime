import 'cache_key.dart';

abstract interface class CacheService {
  Future<String?> readString(CacheKey key);

  Future<bool> writeString(CacheKey key, String value);
}
