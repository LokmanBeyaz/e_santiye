import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:e_santiye/core/models/report/equipment_model.dart';
import 'package:intl/intl.dart';
import 'package:e_santiye/core/constants/app_constants.dart';
import 'package:e_santiye/core/services/storage_service.dart';

class MachineService {
  final String _baseUrl = AppConstants.machineSelectEndpoint;
  final StorageService _storageService = StorageService();

  /// Seçilen tarih aralığına göre iş makine çalışma (ekipman) verilerini çeker.
  Future<List<EquipmentModel>> getMachines(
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

      debugPrint('MACHINE_SERVICE REQUEST: $url');

      final response = await http.get(
        url,
        headers: {
          'Content-Type': 'application/json',
          if (token != null) 'Authorization': 'Bearer $token',
        },
      );

      debugPrint('MACHINE_SERVICE STATUS: ${response.statusCode}');

      if (response.statusCode == 200) {
        return await compute(_parseEquipmentList, response.body);
      }
      return [];
    } catch (e) {
      debugPrint('MACHINE_SERVICE ERROR: $e');
      return [];
    }
  }

  /// Yeni iş makine çalışması ekler veya günceller.
  Future<bool> insertOrUpdateMachine(EquipmentModel model) async {
    try {
      final token = await _storageService.getToken();
      final url = Uri.parse(AppConstants.machineInsertOrUpdateEndpoint);

      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
          if (token != null) 'Authorization': 'Bearer $token',
        },
        body: json.encode(model.toJson()),
      );

      debugPrint('MACHINE_INSERT STATUS: ${response.statusCode}');
      return response.statusCode == 200 || response.statusCode == 201;
    } catch (e) {
      debugPrint('MACHINE_INSERT ERROR: $e');
      return false;
    }
  }

  /// İş makine çalışmasını siler (SoftDelete).
  Future<bool> deleteMachine(int id) async {
    try {
      final token = await _storageService.getToken();
      final url = Uri.parse(
        AppConstants.machineDeleteEndpoint,
      ).replace(queryParameters: {'id': id.toString()});

      debugPrint('MACHINE_DELETE REQ: $url');

      final response = await http.delete(
        url,
        headers: {
          'Content-Type': 'application/json',
          if (token != null) 'Authorization': 'Bearer $token',
        },
      );

      debugPrint('MACHINE_DELETE STATUS: ${response.statusCode}');
      debugPrint('MACHINE_DELETE RESPONSE: ${response.body}');
      return response.statusCode == 200 || response.statusCode == 201;
    } catch (e) {
      debugPrint('MACHINE_DELETE ERROR: $e');
      return false;
    }
  }

  /// Arka planda ekipman listesini parse eder.
  static List<EquipmentModel> _parseEquipmentList(String responseBody) {
    final dynamic decodedBody = json.decode(responseBody);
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

    return dataList
        .map((e) => EquipmentModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
