import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Thin wrapper around the platform secure storage.
///
/// This is intentionally not used for private-key/seed storage yet.
/// Before handling real wallet keys, the wallet/key-management design
/// should be reviewed and tested separately.
class SecureStore {
  SecureStore()
      : _storage = const FlutterSecureStorage();

  final FlutterSecureStorage _storage;

  Future<void> write(String key, String value) {
    return _storage.write(key: key, value: value);
  }

  Future<String?> read(String key) {
    return _storage.read(key: key);
  }

  Future<void> delete(String key) {
    return _storage.delete(key: key);
  }
}
