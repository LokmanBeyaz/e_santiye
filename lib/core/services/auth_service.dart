import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:e_santiye/core/constants/app_constants.dart';
import 'package:e_santiye/core/models/login_request_model.dart';
import 'package:e_santiye/core/models/user_model.dart';
import 'package:e_santiye/core/services/storage_service.dart';

class AuthService {
  final StorageService _storageService = StorageService();

  /// API'ye giriş isteği gönderir.
  Future<UserModel?> login(LoginRequestModel request) async {
    try {
      // 1. İstek Hazırla
      final url = Uri.parse(AppConstants.loginEndpoint);
      print('--- API İSTEĞİ BAŞLATILDI ---');
      print('URL: $url');
      print('Gövde: ${json.encode(request.toJson())}');

      // 2. Sunucuya Gönder (POST Metodu)
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: json.encode(request.toJson()),
      );

      // 3. Cevabı Kontrol Et (200 = Başarılı)
      print('SUNUCU CEVAP KODU: ${response.statusCode}');
      print('SUNUCU CEVAP GÖVDESİ: ${response.body}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseData = json.decode(response.body);

        // Sunucu bazen veriyi 'data' içinde gönderir, bazen direkt kendisidir.
        final actualData = responseData['data'] ?? responseData;
        print('GİRİŞ VERİSİ (DÜZELTİLMİŞ): $actualData');

        // Sunucudan gelen kullanıcı verisini modele çevir (Artık anaFirmalar da içinde)
        final user = UserModel.fromJson(actualData);

        // Token'ı bulmaya çalış (farklı anahtar isimleri olabilir)
        final token = actualData['token'] ?? responseData['token'];

        if (token != null) {
          await _storageService.saveToken(token.toString());
          print('TOKEN BAŞARIYLA KAYDEDİLDİ.');
        }

        return user;
      } else {
        // Hata durumunda (örn: 401 Yetkisiz) null döner
        return null;
      }
    } catch (e) {
      // İnternet yoksa veya teknik bir hata oluştuysa hata bas
      print('Giriş hatası: $e');
      return null;
    }
  }

  /// Seçilen firmaya göre yeni token alır ve kaydeder.
  Future<bool> generateNewToken(int anaFirmaId) async {
    try {
      final token = await _storageService.getToken();
      if (token == null) return false;

      final url = Uri.parse(
        AppConstants.generateNewTokenEndpoint,
      ).replace(queryParameters: {'AnaFirmaId': anaFirmaId.toString()});

      print('TOKEN YENİLEME İSTEĞİ: $url');

      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: json.encode({}),
      );

      print('TOKEN YENİLEME CEVAP KODU: ${response.statusCode}');
      print('TOKEN YENİLEME CEVAP GÖVDESİ: ${response.body}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        final newToken = data['token']?.toString();
        if (newToken != null) {
          await _storageService.saveToken(newToken);
          print('YENİ FİRMA TOKENI BAŞARIYLA KAYDEDİLDİ.');
          return true;
        }
      }
      return false;
    } catch (e) {
      print('Token yenileme hatası: $e');
      return false;
    }
  }

  /// Çıkış yaparken Token'ı temizler.
  Future<void> logout() async {
    await _storageService.deleteToken();
  }
}
