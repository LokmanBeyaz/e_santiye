import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:e_santiye/core/constants/app_constants.dart';
import 'package:e_santiye/core/models/login_request_model.dart';
import 'package:e_santiye/core/models/user_model.dart';
import 'package:e_santiye/core/services/storage_service.dart';

class AuthService {
  final StorageService _storageService = StorageService();

  /// Authenticates the user against the configured API endpoint and persists the JWT.
  Future<UserModel?> login(LoginRequestModel request) async {
    try {
      final url = Uri.parse(AppConstants.loginEndpoint);
      debugPrint('AUTH_SERVICE: POST $url');

      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: json.encode(request.toJson()),
      );

      debugPrint('AUTH_SERVICE: login status=${response.statusCode}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseData = json.decode(response.body);
        final actualData = responseData['data'] ?? responseData;
        final user = UserModel.fromJson(actualData);
        final token = actualData['token'] ?? responseData['token'];

        if (token != null) {
          await _storageService.saveToken(token.toString());
        }

        return user;
      }
      return null;
    } catch (e) {
      debugPrint('AUTH_SERVICE: login error=$e');
      return null;
    }
  }

  /// Exchanges the current token for a company-scoped JWT.
  Future<bool> generateNewToken(int anaFirmaId) async {
    try {
      final token = await _storageService.getToken();
      if (token == null) return false;

      final url = Uri.parse(
        AppConstants.generateNewTokenEndpoint,
      ).replace(queryParameters: {'AnaFirmaId': anaFirmaId.toString()});

      debugPrint('AUTH_SERVICE: POST token refresh for company=$anaFirmaId');

      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: json.encode({}),
      );

      debugPrint('AUTH_SERVICE: token refresh status=${response.statusCode}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        final newToken = data['token']?.toString();
        if (newToken != null) {
          await _storageService.saveToken(newToken);
          return true;
        }
      }
      return false;
    } catch (e) {
      debugPrint('AUTH_SERVICE: token refresh error=$e');
      return false;
    }
  }

  /// Clears the stored authentication token.
  Future<void> logout() async {
    await _storageService.deleteToken();
  }
}
