import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:e_santiye/core/models/report/subcontractor_model.dart';
import 'package:intl/intl.dart';
import 'package:e_santiye/core/constants/app_constants.dart';
import 'package:e_santiye/core/services/storage_service.dart';

class SubcontractorService {
  final String _baseUrl = AppConstants.subcontractorSelectEndpoint;
  final StorageService _storageService = StorageService();

  /// Seçilen tarih aralığına göre taşeron personelleri çeker.
  Future<List<SubcontractorModel>> getSubcontractors(
    DateTime startDate,
    DateTime endDate,
  ) async {
    try {
      final token = await _storageService.getToken();

      final String startStr = DateFormat('yyyy-MM-dd').format(startDate);
      final String endStr = DateFormat('yyyy-MM-dd').format(endDate);

      final url = Uri.parse(_baseUrl).replace(
        queryParameters: {'tarihBaslangic': startStr, 'tarihBitis': endStr},
      );

      debugPrint('SUBCONTRACTOR_SERVICE REQUEST: $url');

      final response = await http.get(
        url,
        headers: {
          'Content-Type': 'application/json',
          if (token != null) 'Authorization': 'Bearer $token',
        },
      );

      debugPrint('SUBCONTRACTOR_SERVICE STATUS: ${response.statusCode}');

      if (response.statusCode == 200) {
        final dynamic decodedBody = json.decode(response.body);
        List<dynamic> dataList = [];

        if (decodedBody is List) {
          dataList = decodedBody;
        } else if (decodedBody is Map) {
          if (decodedBody.containsKey('data') && decodedBody['data'] is List) {
            dataList = decodedBody['data'] as List<dynamic>;
          } else if (decodedBody.containsKey('value') &&
              decodedBody['value'] is List) {
            dataList = decodedBody['value'] as List<dynamic>;
          }
        }

        debugPrint('SUBCONTRACTOR_SERVICE: ${dataList.length} adet veri çekildi.');
        return dataList
            .map((e) => SubcontractorModel.fromJson(e as Map<String, dynamic>))
            .toList();
      }
      return [];
    } catch (e) {
      debugPrint('SUBCONTRACTOR_SERVICE ERROR: $e');
      return [];
    }
  }
}
