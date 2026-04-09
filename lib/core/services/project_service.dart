import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:e_santiye/core/constants/app_constants.dart';
import 'package:e_santiye/core/models/project_model.dart';
import 'package:e_santiye/core/services/storage_service.dart';

class ProjectService {
  final StorageService _storageService = StorageService();

  /// API üzerinden seçilen ana firmaya ait projeleri çeker.
  Future<List<ProjectModel>> getProjects(int anaFirmaId) async {
    try {
      // 1. Kasadan Anahtarı (Token) Al
      final token = await _storageService.getToken();
      if (token == null) {
        debugPrint('PROJECT_SERVICE: Token bulunamadı!');
        return [];
      }

      // 2. İstek Adresini Hazırla
      // Ana Firmaya göre projeleri listelemek için 'AnaFirmaId' parametresi kullanılır.
      final url = Uri.parse(
        AppConstants.getProjectsByAnaFirmaIdEndpoint,
      ).replace(queryParameters: {'AnaFirmaId': anaFirmaId.toString()});
      debugPrint('PROJECT_SERVICE REQUEST: $url');

      // 3. Anahtarla Beraber Sunucuya Sor
      final response = await http.get(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      debugPrint('PROJECT_SERVICE STATUS: ${response.statusCode}');
      debugPrint('PROJECT_SERVICE BODY: ${response.body}');

      if (response.statusCode == 200) {
        final dynamic decodedBody = json.decode(response.body);
        List<dynamic> projectsList = [];

        if (decodedBody is List) {
          projectsList = decodedBody;
        } else if (decodedBody is Map && decodedBody.containsKey('data')) {
          projectsList = decodedBody['data'] as List<dynamic>;
        } else if (decodedBody is Map) {
          // Eğer tek bir obje gelirse veya farklı bir sarmalayıcı varsa
          debugPrint(
            'PROJECT_SERVICE: Beklenmeyen JSON yapısı, liste aranıyor...',
          );
        }

        debugPrint(
          'PROJECT_SERVICE: ${projectsList.length} proje işleniyor...',
        );
        return projectsList
            .map((e) => ProjectModel.fromJson(e as Map<String, dynamic>))
            .toList();
      }
      return [];
    } catch (e, stackTrace) {
      debugPrint('PROJECT_SERVICE ERROR: $e');
      debugPrint('PROJECT_SERVICE STACKTRACE: $stackTrace');
      return [];
    }
  }
}
