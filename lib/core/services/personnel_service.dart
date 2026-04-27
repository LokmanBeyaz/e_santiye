import 'dart:convert';
import 'package:e_santiye/core/constants/app_constants.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:e_santiye/core/models/report/personnel_model.dart';
import 'package:e_santiye/core/models/report/role_model.dart';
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

      debugPrint('PERSONNEL_SERVICE GET_PERSONNEL: $url');

      final response = await http.get(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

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

  /// Tüm görev tanımlarını çeker.
  Future<List<RoleModel>> getRoles() async {
    try {
      final token = await _storageService.getToken();
      if (token == null) return [];

      final url = Uri.parse(AppConstants.rolesGetAllEndpoint);
      final response = await http.get(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      debugPrint('PERSONNEL_SERVICE GET_ROLES STATUS: ${response.statusCode}');

      if (response.statusCode == 200) {
        final dynamic decodedBody = json.decode(response.body);
        List<dynamic> dataList = [];

        if (decodedBody is List) {
          dataList = decodedBody;
        } else if (decodedBody is Map && decodedBody.containsKey('data')) {
          dataList = decodedBody['data'] as List<dynamic>;
        } else if (decodedBody is Map) {
          // Bazı API'ler doğrudan tekil nesne dönerse listeye çevir
          dataList = [decodedBody];
        }

        return dataList
            .map((e) => RoleModel.fromJson(e as Map<String, dynamic>))
            .toList();
      }
      return [];
    } catch (e) {
      debugPrint('PERSONNEL_SERVICE GET_ROLES ERROR: $e');
      return [];
    }
  }

  /// Sistemdeki tüm personelleri prosedür üzerinden çeker.
  Future<List<PersonnelModel>> getPersonnelListProcedure() async {
    try {
      final token = await _storageService.getToken();
      if (token == null) return [];

      final url = Uri.parse(AppConstants.personnelListProcedureEndpoint);
      final response = await http.get(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      debugPrint(
        'PERSONNEL_SERVICE GET_PROCEDURE STATUS: ${response.statusCode}',
      );

      if (response.statusCode == 200) {
        final dynamic decodedBody = json.decode(response.body);
        List<dynamic> dataList = [];

        if (decodedBody is List) {
          dataList = decodedBody;
        } else if (decodedBody is Map && decodedBody.containsKey('data')) {
          dataList = decodedBody['data'] as List<dynamic>;
        } else if (decodedBody is Map) {
          dataList = [decodedBody];
        }

        return dataList
            .map((e) => PersonnelModel.fromJson(e as Map<String, dynamic>))
            .toList();
      }
      return [];
    } catch (e) {
      debugPrint('PERSONNEL_SERVICE GET_PROCEDURE ERROR: $e');
      return [];
    }
  }

  /// Personel ekler veya günceller.
  Future<bool> insertOrUpdatePersonnel(PersonnelModel personnel) async {
    try {
      final token = await _storageService.getToken();
      if (token == null) return false;

      final url = Uri.parse(AppConstants.personnelInsertOrUpdateEndpoint);
      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: json.encode(personnel.toJson()),
      );

      return response.statusCode == 200 || response.statusCode == 201;
    } catch (e) {
      debugPrint('PERSONNEL_SERVICE INSERT ERROR: $e');
      return false;
    }
  }
}
