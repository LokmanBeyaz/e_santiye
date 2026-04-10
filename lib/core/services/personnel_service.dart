import 'dart:convert';
import 'package:e_santiye/core/constants/app_constants.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:e_santiye/core/models/report/personnel_model.dart';
import 'package:e_santiye/core/services/storage_service.dart';

class PersonnelService {
  final StorageService _storageService = StorageService();

  /// API üzerinden belirli bir tarih aralığına ait personelleri çeker.
  Future<List<PersonnelModel>> getPersonnel(
    DateTime startDate,
    DateTime endDate,
  ) async {
    try {
      final token = await _storageService.getToken();
      if (token == null) return [];

      final DateFormat formatter = DateFormat('yyyy-MM-dd');
      final String startStr = formatter.format(startDate);
      final String endStr = formatter.format(endDate);

      final url = Uri.parse(AppConstants.personnelSelectEndpoint).replace(
        queryParameters: {'tarihBaslangic': startStr, 'tarihBitis': endStr},
      );

      debugPrint('PERSONNEL_SERVICE REQUEST: $url');

      final response = await http.get(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      debugPrint('PERSONNEL_SERVICE STATUS: ${response.statusCode}');

      if (response.statusCode == 200) {
        final dynamic decodedBody = json.decode(response.body);
        List<dynamic> dataList = [];

        if (decodedBody is List) {
          dataList = decodedBody;
        } else if (decodedBody is Map && decodedBody.containsKey('data')) {
          dataList = decodedBody['data'] as List<dynamic>;
        }

        return dataList
            .map((e) => PersonnelModel.fromJson(e as Map<String, dynamic>))
            .toList();
      }
      return [];
    } catch (e) {
      debugPrint('PERSONNEL_SERVICE ERROR: $e');
      return [];
    }
  }
}
