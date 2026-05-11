import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:e_santiye/core/models/report/work_model.dart';
import 'package:intl/intl.dart';
import 'package:e_santiye/core/constants/app_constants.dart';
import 'package:e_santiye/core/services/storage_service.dart';

class WorkService {
  final String _baseUrl = AppConstants.metrajRaporEndpoint;
  final StorageService _storageService = StorageService();

  /// Seçilen tarih aralığına ve projeGuid'e göre yapılan işleri (metraj) çeker.
  Future<List<WorkModel>> getWorks(
    DateTime startDate,
    DateTime endDate,
    String projeGuid,
  ) async {
    try {
      final token = await _storageService.getToken();

      final String startStr = DateFormat('yyyy-MM-dd').format(startDate);
      final String endStr = DateFormat('yyyy-MM-dd').format(endDate);

      final url = Uri.parse(_baseUrl).replace(
        queryParameters: {
          'tarihBaslangic': startStr,
          'tarihBitis': endStr,
          'projeGuid': projeGuid,
        },
      );

      debugPrint('WORK_SERVICE REQUEST: $url');

      final response = await http.get(
        url,
        headers: {
          'Content-Type': 'application/json',
          if (token != null) 'Authorization': 'Bearer $token',
        },
      );

      debugPrint('WORK_SERVICE STATUS: ${response.statusCode}');

      if (response.statusCode == 200) {
        return await compute(_parseWorkList, response.body);
      }
      return [];
    } catch (e) {
      debugPrint('WORK_SERVICE ERROR: $e');
      return [];
    }
  }

  /// Arka planda iş listesini (metraj) parse eder.
  static List<WorkModel> _parseWorkList(String responseBody) {
    final dynamic decodedBody = json.decode(responseBody);
    List<dynamic> dataList = [];

    if (decodedBody is List) {
      dataList = decodedBody;
    } else if (decodedBody is Map) {
      if (decodedBody.containsKey('data') && decodedBody['data'] is List) {
        dataList = decodedBody['data'] as List<dynamic>;
      } else if (decodedBody.containsKey('value') && decodedBody['value'] is List) {
        dataList = decodedBody['value'] as List<dynamic>;
      }
    }

    return dataList.map((e) => WorkModel.fromJson(e as Map<String, dynamic>)).toList();
  }
}
