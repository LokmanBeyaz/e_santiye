import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class StorageService {
  // Singleton yapısı: Uygulama boyunca tektanımları bir servis nesnesi olmasını sağlar.
  static final StorageService _instance = StorageService._internal();
  factory StorageService() => _instance;
  StorageService._internal();

  final _storage = const FlutterSecureStorage();

  // Anahtar kelime (Key) tanımları
  static const String _tokenKey = 'auth_token';

  /// Token'ı güvenli depolama alanına yazar.
  Future<void> saveToken(String token) async {
    await _storage.write(key: _tokenKey, value: token);
  }

  /// Saklanan Token'ı okur. Bulamazsa null döner.
  Future<String?> getToken() async {
    return await _storage.read(key: _tokenKey);
  }

  /// Saklanan Token'ı siler (Çıkış yaparken kullanılır).
  Future<void> deleteToken() async {
    await _storage.delete(key: _tokenKey);
  }

  /// Tüm saklanan verileri temizler.
  Future<void> clearAll() async {
    await _storage.deleteAll();
  }
}
