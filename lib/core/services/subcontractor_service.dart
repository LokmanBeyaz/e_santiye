import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:e_santiye/core/models/report/subcontractor_model.dart';
import 'package:intl/intl.dart';
import 'package:e_santiye/core/constants/app_constants.dart';
import 'package:e_santiye/core/services/storage_service.dart';
import 'package:e_santiye/core/models/report/subcontractor_cari_model.dart';
import 'package:e_santiye/core/models/report/subcontractor_task_model.dart';
import 'package:e_santiye/core/models/report/subcontractor_personnel_model.dart';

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
        return await compute(_parseSubcontractorList, response.body);
      }
      return [];
    } catch (e) {
      debugPrint('SUBCONTRACTOR_SERVICE ERROR: $e');
      return [];
    }
  }

  /// Tüm cari kartları (taşeronlar için) çeker.
  Future<List<SubcontractorCariModel>> getSubcontractorCaris() async {
    try {
      final token = await _storageService.getToken();
      final url = Uri.parse(AppConstants.subcontractorCariListEndpoint);

      debugPrint('SUBCONTRACTOR_SERVICE GET_CARIS: $url');

      final response = await http.get(
        url,
        headers: {
          'Content-Type': 'application/json',
          if (token != null) 'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        return await compute(_parseCariList, response.body);
      }
      return [];
    } catch (e) {
      debugPrint('SUBCONTRACTOR_SERVICE CARI ERROR: $e');
      return [];
    }
  }

  /// Tüm görev tiplerini çeker.
  Future<List<SubcontractorTaskModel>> getTasks() async {
    try {
      final token = await _storageService.getToken();
      final url = Uri.parse(AppConstants.subcontractorTasksEndpoint);

      final response = await http.get(
        url,
        headers: {
          'Content-Type': 'application/json',
          if (token != null) 'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        return await compute(_parseTaskList, response.body);
      }
      return [];
    } catch (e) {
      debugPrint('SUBCONTRACTOR_SERVICE TASKS ERROR: $e');
      return [];
    }
  }

  /// Cari ID'sine göre taşeron personellerini çeker.
  Future<List<SubcontractorPersonnelModel>> getPersonnelByCari(
    int cariId,
  ) async {
    try {
      final token = await _storageService.getToken();
      final url = Uri.parse(
        AppConstants.subcontractorPersonnelSelectEndpoint,
      ).replace(queryParameters: {'cariId': cariId.toString()});

      final response = await http.get(
        url,
        headers: {
          'Content-Type': 'application/json',
          if (token != null) 'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        return await compute(_parsePersonnelList, response.body);
      }
      return [];
    } catch (e) {
      debugPrint('SUBCONTRACTOR_SERVICE PERSONNEL ERROR: $e');
      return [];
    }
  }

  /// Yeni taşeron personel ekler veya günceller.
  Future<bool> insertOrUpdatePersonnel(
    SubcontractorPersonnelModel model,
  ) async {
    try {
      final token = await _storageService.getToken();
      final url = Uri.parse(AppConstants.subcontractorPersonnelInsertEndpoint);

      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
          if (token != null) 'Authorization': 'Bearer $token',
        },
        body: json.encode(model.toJson()),
      );

      debugPrint('SUBCONTRACTOR_INSERT STATUS: ${response.statusCode}');
      return response.statusCode == 200 || response.statusCode == 201;
    } catch (e) {
      debugPrint('SUBCONTRACTOR_INSERT ERROR: $e');
      return false;
    }
  }

  /// Taşeron personeli sistemden siler.
  Future<bool> deletePersonnel(int id) async {
    try {
      final token = await _storageService.getToken();
      final url = Uri.parse(
        AppConstants.subcontractorPersonnelDeleteEndpoint,
      ).replace(queryParameters: {'id': id.toString()});

      final response = await http.delete(
        url,
        headers: {
          'Content-Type': 'application/json',
          if (token != null) 'Authorization': 'Bearer $token',
        },
      );

      debugPrint('SUBCONTRACTOR_DELETE STATUS: ${response.statusCode}');
      return response.statusCode == 200 || response.statusCode == 201;
    } catch (e) {
      debugPrint('SUBCONTRACTOR_DELETE ERROR: $e');
      return false;
    }
  }

  /// Taşeron personeli projeye atar (Rapor kaydı oluşturur).
  Future<bool> assignPersonnelToProject({
    required int personnelId,
    required int cariId,
    required int projeId,
    required int anaFirmaId,
    required String tarih,
  }) async {
    try {
      final token = await _storageService.getToken();
      final url = Uri.parse(AppConstants.subcontractorAssignmentInsertEndpoint);

      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
          if (token != null) 'Authorization': 'Bearer $token',
        },
        body: json.encode([
          {
            'taseronPersonelId': personnelId,
            'cariId': cariId,
            'projeId': projeId,
            'anaFirmaId': anaFirmaId,
            'tarih': tarih,
            'aktif': 1,
          },
        ]),
      );

      debugPrint('SUBCONTRACTOR_ASSIGN STATUS: ${response.statusCode}');
      return response.statusCode == 200 || response.statusCode == 201;
    } catch (e) {
      debugPrint('SUBCONTRACTOR_ASSIGN ERROR: $e');
      return false;
    }
  }

  /// Taşeron personel atamasını (rapor kaydını) siler.
  Future<bool> deleteSubcontractorAssignment(int id) async {
    try {
      final token = await _storageService.getToken();
      final url = Uri.parse(
        AppConstants.subcontractorAssignmentDeleteEndpoint,
      ).replace(queryParameters: {'id': id.toString()});

      final response = await http.delete(
        url,
        headers: {
          'Content-Type': 'application/json',
          if (token != null) 'Authorization': 'Bearer $token',
        },
      );

      debugPrint('SUBCONTRACTOR_ASSIGN_DELETE STATUS: ${response.statusCode}');
      return response.statusCode == 200 || response.statusCode == 201;
    } catch (e) {
      debugPrint('SUBCONTRACTOR_ASSIGN_DELETE ERROR: $e');
      return false;
    }
  }

  /// Arka planda taşeron listesini parse eder.
  static List<SubcontractorModel> _parseSubcontractorList(String responseBody) {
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
        .map((e) => SubcontractorModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  /// Arka planda cari listesini parse eder.
  static List<SubcontractorCariModel> _parseCariList(String responseBody) {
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
        .map((e) => SubcontractorCariModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  /// Arka planda görev listesini parse eder.
  static List<SubcontractorTaskModel> _parseTaskList(String responseBody) {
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
        .map((e) => SubcontractorTaskModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  /// Arka planda personel listesini parse eder.
  static List<SubcontractorPersonnelModel> _parsePersonnelList(
    String responseBody,
  ) {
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
        .map(
          (e) =>
              SubcontractorPersonnelModel.fromJson(e as Map<String, dynamic>),
        )
        .toList();
  }
}
