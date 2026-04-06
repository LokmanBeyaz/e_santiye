import 'package:flutter/material.dart';
import 'package:e_santiye/core/models/user_model.dart';
import 'package:e_santiye/core/models/login_request_model.dart';
import 'package:e_santiye/core/services/project_service.dart';

class LoginViewModel extends ChangeNotifier {
  final ProjectService _projectService = ProjectService();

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
    _setLoading(true);
    _setErrorMessage(null);

    // Gerçek API gecikmesi simülasyonu
    await Future.delayed(const Duration(seconds: 1));

    try {
      // JSON Verisinden Doğrulama Yap
      final authenticatedUser = await _projectService.validateLogin(
        request.companyCode,
        request.username,
        request.password,
      );

      if (authenticatedUser != null) {
        _user = authenticatedUser;
        _setLoading(false);
        return true;
      } else {
        _setErrorMessage('Firma kodu, kullanıcı adı veya şifre hatalı.');
        _setLoading(false);
        return false;
      }
    } catch (e) {
      _setErrorMessage('Giriş yapılırken teknik bir hata oluştu.');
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
