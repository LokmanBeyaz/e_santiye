import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:e_santiye/core/models/report/weather_model.dart';
import 'package:intl/intl.dart';
import 'package:e_santiye/core/constants/app_constants.dart';
import 'package:e_santiye/core/services/storage_service.dart';

class WeatherService {
  final String _baseUrl = AppConstants.weatherSelectEndpoint;
  final StorageService _storageService = StorageService();

  /// Seçilen tarih aralığına göre hava durumu verilerini çeker.
  Future<List<WeatherModel>> getWeather(
    DateTime startDate,
    DateTime endDate,
  ) async {
    try {
      // 1. Token'ı al
      final token = await _storageService.getToken();

      // Tarih formatını ayarla: 2026-04-09
      final String startStr = DateFormat('yyyy-MM-dd').format(startDate);
      final String endStr = DateFormat('yyyy-MM-dd').format(endDate);

      final url = Uri.parse(_baseUrl).replace(
        queryParameters: {'tarihBaslangic': startStr, 'tarihBitis': endStr},
      );

      debugPrint('WEATHER_SERVICE REQUEST: $url');

      // 2. İstek gönder (Token ile birlikte)
      final response = await http.get(
        url,
        headers: {
          'Content-Type': 'application/json',
          if (token != null) 'Authorization': 'Bearer $token',
        },
      );

      debugPrint('WEATHER_SERVICE STATUS: ${response.statusCode}');

      if (response.statusCode == 200) {
        final dynamic decodedBody = json.decode(response.body);
        List<dynamic> dataList = [];

        if (decodedBody is List) {
          dataList = decodedBody;
        } else if (decodedBody is Map) {
          // Yaygın kullanılan anahtarları kontrol et: 'data', 'items', 'list', 'value'
          if (decodedBody.containsKey('data') && decodedBody['data'] is List) {
            dataList = decodedBody['data'] as List<dynamic>;
          } else if (decodedBody.containsKey('value') &&
              decodedBody['value'] is List) {
            dataList = decodedBody['value'] as List<dynamic>;
          } else if (decodedBody.containsKey('list') &&
              decodedBody['list'] is List) {
            dataList = decodedBody['list'] as List<dynamic>;
          } else if (decodedBody.containsKey('items') &&
              decodedBody['items'] is List) {
            dataList = decodedBody['items'] as List<dynamic>;
          }
        }

        debugPrint('WEATHER_SERVICE: ${dataList.length} adet veri çekildi.');
        return dataList
            .map((e) => WeatherModel.fromJson(e as Map<String, dynamic>))
            .toList();
      } else if (response.statusCode == 401) {
        debugPrint(
          'WEATHER_SERVICE ERROR: Yetkisiz erişim (401). Token geçersiz olabilir.',
        );
      }
      return [];
    } catch (e) {
      debugPrint('WEATHER_SERVICE ERROR: $e');
      return [];
    }
  }
}
