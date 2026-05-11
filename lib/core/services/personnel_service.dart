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
        return await compute(_parsePersonnelList, response.body);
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
        return await compute(_parseRoleList, response.body);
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
        return await compute(_parsePersonnelList, response.body);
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

  /// Personeli projeye atar (Aktarır).
  Future<bool> assignPersonnelToProject({
    required int personelId,
    required int projeId,
    required int anaFirmaId,
    required String tarih,
  }) async {
    try {
      final token = await _storageService.getToken();
      if (token == null) {
        debugPrint('PERSONNEL_SERVICE: TOKEN IS NULL');
        return false;
      }

      final url = Uri.parse(AppConstants.personnelBaglantiInsertEndpoint);
      final body = {
        'personelId': personelId,
        'projeId': projeId,
        'anaFirmaId': anaFirmaId,
        'tarih': tarih,
        'aktif': 1,
      };

      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: json.encode([body]), // API Liste bekliyor
      );

      return response.statusCode == 200 || response.statusCode == 201;
    } catch (e) {
      debugPrint('PERSONNEL_SERVICE ASSIGN ERROR: $e');
      return false;
    }
  }

  /// Personeli projeden siler (Bağlantısını koparır).
  Future<bool> deletePersonnelAssignment(int id) async {
    try {
      final token = await _storageService.getToken();
      if (token == null) return false;

      final url = Uri.parse(AppConstants.personnelBaglantiDeleteEndpoint).replace(
        queryParameters: {'id': id.toString()},
      );

      debugPrint('PERSONNEL_SERVICE DELETE REQ: $url');

      final response = await http.delete(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      debugPrint('PERSONNEL_SERVICE DELETE STATUS: ${response.statusCode}');
      debugPrint('PERSONNEL_SERVICE DELETE RESPONSE: ${response.body}');

      return response.statusCode == 200 || response.statusCode == 201;
    } catch (e) {
      debugPrint('PERSONNEL_SERVICE DELETE ERROR: $e');
      return false;
    }
  }

  /// Arka planda personel listesini parse eder.
  static List<PersonnelModel> _parsePersonnelList(String responseBody) {
    final dynamic decodedBody = json.decode(responseBody);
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

  /// Arka planda görev listesini parse eder.
  static List<RoleModel> _parseRoleList(String responseBody) {
    final dynamic decodedBody = json.decode(responseBody);
    List<dynamic> dataList = [];

    if (decodedBody is List) {
      dataList = decodedBody;
    } else if (decodedBody is Map && decodedBody.containsKey('data')) {
      dataList = decodedBody['data'] as List<dynamic>;
    } else if (decodedBody is Map) {
      dataList = [decodedBody];
    }

    return dataList
        .map((e) => RoleModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
