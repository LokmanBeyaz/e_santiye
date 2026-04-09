import 'package:flutter/material.dart';
import 'package:e_santiye/core/models/user_model.dart';
import 'package:e_santiye/core/models/login_request_model.dart';
import 'package:e_santiye/core/services/auth_service.dart';

class LoginViewModel extends ChangeNotifier {
  final AuthService _authService = AuthService();

  // Durum değişkenleri (State Variables)
  bool _isLoading = false;
  String? _errorMessage;
  bool _isPasswordVisible = false;
  UserModel? _user;

  // Getters
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get isPasswordVisible => _isPasswordVisible;
  UserModel? get user => _user;

  /// Şifre görünürlüğünü değiştirir.
  void togglePasswordVisibility() {
    _isPasswordVisible = !_isPasswordVisible;
    notifyListeners();
  }

  /// Kullanıcı Giriş İşlemi (JSON üzerinden dinamik kontrol)
  Future<bool> login(LoginRequestModel request) async {
    print('LOGIN VIEWMODEL: Giriş süreci tetiklendi.');
    _setLoading(true);
    _setErrorMessage(null);

    try {
      // JSON Verisinden Doğrulama Yap (Artık Gerçek API'den Bakıyoruz)
      final authenticatedUser = await _authService.login(request);

      if (authenticatedUser != null) {
        _user = authenticatedUser;
        _setLoading(false);
        return true;
      } else {
        _setErrorMessage('Kullanıcı adı veya şifre hatalı.');
        _setLoading(false);
        return false;
      }
    } catch (e) {
      _setErrorMessage('Giriş yapılırken teknik bir hata oluştu.');
      _setLoading(false);
      return false;
    }
  }

  /// Belirli bir firma için token alır.
  Future<bool> generateCompanyToken(int companyId) async {
    _setLoading(true);
    try {
      final success = await _authService.generateNewToken(companyId);
      _setLoading(false);
      return success;
    } catch (e) {
      _setLoading(false);
      return false;
    }
  }

  // Helper methods to set state and notify
  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void _setErrorMessage(String? value) {
    _errorMessage = value;
    notifyListeners();
  }
}
