import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import 'package:intl/intl.dart';
import 'package:e_santiye/core/constants/app_constants.dart';
import 'package:e_santiye/core/models/report/report_image_model.dart';
import 'package:e_santiye/core/services/storage_service.dart';

class ReportImageService {
  final StorageService _storageService = StorageService();

  /// Seçilen tarih aralığına ve projeGuid'e göre görselleri çeker.
  Future<List<ReportImageModel>> getImages({
    required DateTime startDate,
    required DateTime endDate,
    required String projeGuid,
  }) async {
    try {
      final token = await _storageService.getToken();

      final String startStr = DateFormat('yyyy-MM-dd').format(startDate);
      final String endStr = DateFormat('yyyy-MM-dd').format(endDate);

      final url =
          Uri.parse(
            '${AppConstants.apiBaseUrl}/ProjeSantiyeGunlukFiles/GetFilesByKategori',
          ).replace(
            queryParameters: {
              'tarihBaslangic': startStr,
              'tarihBitis': endStr,
              'projeGuid': projeGuid,
            },
          );

      debugPrint('REPORT_IMAGE_SERVICE GET REQUEST: $url');

      final response = await http.get(
        url,
        headers: {
          'Content-Type': 'application/json',
          if (token != null) 'Authorization': 'Bearer $token',
        },
      );

      debugPrint('REPORT_IMAGE_SERVICE GET STATUS: ${response.statusCode}');

      if (response.statusCode == 200) {
        return await compute(_parseImageList, response.body);
      }
      return [];
    } catch (e) {
      debugPrint('REPORT_IMAGE_SERVICE GET ERROR: $e');
      return [];
    }
  }

  /// Görseli sunucudan kalıcı olarak siler.
  Future<bool> deleteImage(int fileId) async {
    try {
      final token = await _storageService.getToken();
      final url = Uri.parse(
        '${AppConstants.apiBaseUrl}/ProjeSantiyeGunlukFiles/hard-delete/$fileId',
      );

      debugPrint('REPORT_IMAGE_SERVICE DELETE REQUEST: $url');

      final response = await http.delete(
        url,
        headers: {
          'Content-Type': 'application/json',
          if (token != null) 'Authorization': 'Bearer $token',
        },
      );

      debugPrint('REPORT_IMAGE_SERVICE DELETE STATUS: ${response.statusCode}');
      return response.statusCode == 200 || response.statusCode == 204;
    } catch (e) {
      debugPrint('REPORT_IMAGE_SERVICE DELETE ERROR: $e');
      return false;
    }
  }

  /// Sunucuya görsel yükler.
  Future<bool> uploadImage({
    required String filePath,
    required String kategori,
    required int projeId,
    required String projeGuid,
  }) async {
    try {
      final token = await _storageService.getToken();

      // Dosya uzantısına göre Content-Type belirleme
      final extension = filePath.split('.').last.toLowerCase();
      String mimeType = 'image/jpeg';
      if (extension == 'png') {
        mimeType = 'image/png';
      } else if (extension == 'gif') {
        mimeType = 'image/gif';
      }

      // Model binding uyumluluğu için parametreleri query parameter olarak ekliyoruz
      final url =
          Uri.parse(
            '${AppConstants.apiBaseUrl}/ProjeSantiyeGunlukFiles/UploadFile',
          ).replace(
            queryParameters: {
              'fileKategori': kategori,
              'projeId': projeId.toString(),
              'projeGuid': projeGuid,
            },
          );

      debugPrint('REPORT_IMAGE_SERVICE UPLOAD REQUEST: $url');

      var request = http.MultipartRequest('POST', url);

      if (token != null) {
        request.headers['Authorization'] = 'Bearer $token';
      }

      // Model binding uyumluluğu için form-data alanları (casing esnekliği için)
      request.fields['fileKategori'] = kategori;
      request.fields['FileKategori'] = kategori;
      request.fields['projeId'] = projeId.toString();
      request.fields['ProjeId'] = projeId.toString();
      request.fields['projeGuid'] = projeGuid;
      request.fields['ProjeGuid'] = projeGuid;

      // Dosya parametresi (Strictly tek bir dosya ve doğru content-type/filename ile)
      var file = await http.MultipartFile.fromPath(
        'file',
        filePath,
        filename: filePath.split('/').last,
        contentType: MediaType.parse(mimeType),
      );

      request.files.add(file);

      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);

      debugPrint('REPORT_IMAGE_SERVICE UPLOAD STATUS: ${response.statusCode}');
      debugPrint('REPORT_IMAGE_SERVICE UPLOAD BODY: ${response.body}');

      return response.statusCode == 200 || response.statusCode == 201;
    } catch (e) {
      debugPrint('REPORT_IMAGE_SERVICE UPLOAD ERROR: $e');
      return false;
    }
  }

  static List<ReportImageModel> _parseImageList(String responseBody) {
    final dynamic decodedBody = json.decode(responseBody);
    List<dynamic> list = [];

    if (decodedBody is List) {
      list = decodedBody;
    } else if (decodedBody is Map && decodedBody.containsKey('data')) {
      list = decodedBody['data'] as List<dynamic>;
    }

    return list
        .map((e) => ReportImageModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
