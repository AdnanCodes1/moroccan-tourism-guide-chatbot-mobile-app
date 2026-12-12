import 'package:flutter_secure_storage/flutter_secure_storage.dart';

abstract interface class SecureValueStore {
  Future<String?> read(String key);
  Future<void> write(String key, String value);
  Future<void> delete(String key);
}

class FlutterSecureValueStore implements SecureValueStore {
  FlutterSecureValueStore(this._storage);

  final FlutterSecureStorage _storage;

  @override
  Future<String?> read(String key) => _storage.read(key: key);

  @override
  Future<void> write(String key, String value) =>
      _storage.write(key: key, value: value);

  @override
  Future<void> delete(String key) => _storage.delete(key: key);
}

class TokenStorage {
  TokenStorage(this._storage);

  static const _tokenKey = 'access_token';
  final SecureValueStore _storage;
  String? _token;

  String? get token => _token;

  Future<String?> load() async {
    _token = await _storage.read(_tokenKey);
    return _token;
  }

  Future<void> save(String token) async {
    _token = token;
    await _storage.write(_tokenKey, token);
  }

  Future<void> clear() async {
    _token = null;
    await _storage.delete(_tokenKey);
  }
}
