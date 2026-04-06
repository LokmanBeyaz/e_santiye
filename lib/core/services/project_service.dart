import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:e_santiye/core/models/project_model.dart';
import 'package:e_santiye/core/models/report/daily_report_model.dart';
import 'package:e_santiye/core/models/user_model.dart';

class ProjectService {
  // Uygulama oturumu boyunca verileri korumak için statik önbellek
  static List<dynamic>? _cachedUsers;

  /// Assets içindeki ham listeyi çeker veya önbellekten döner.
  Future<List<dynamic>> _getRawData() async {
    if (_cachedUsers != null) return _cachedUsers!;

    final String response = await rootBundle.loadString(
      'assets/mock/projects.json',
    );
    _cachedUsers = await json.decode(response) as List<dynamic>;
    return _cachedUsers!;
  }

  /// Aktif bir kullanıcının projelerini yükler.
  Future<List<ProjectModel>> getProjectsByUsername(String username) async {
    try {
      final List<dynamic> users = await _getRawData();
      final userMatch = users.firstWhere(
        (u) => u['username'] == username,
        orElse: () => null,
      );

      if (userMatch != null && userMatch['projects'] != null) {
        final List<dynamic> projectsJson = userMatch['projects'];
        return projectsJson.map((e) => ProjectModel.fromJson(e)).toList();
      }
      return [];
    } catch (e) {
      return [];
    }
  }

  /// Projenin raporunu önbellekte günceller.
  Future<void> updateProjectReport(
    String username,
    String projectId,
    DailyReportModel? report,
  ) async {
    if (_cachedUsers == null) return;

    final userIndex = _cachedUsers!.indexWhere(
      (u) => u['username'] == username,
    );
    if (userIndex != -1) {
      final projects = _cachedUsers![userIndex]['projects'] as List;
      final projectIndex = projects.indexWhere((p) => p['id'] == projectId);

      if (projectIndex != -1) {
        // Raporu JSON formatına çevirip önbelleğe yaz (basitlik için model üzerinden gitmiyoruz, direkt set ediyoruz)
        _cachedUsers![userIndex]['projects'][projectIndex]['dailyReport'] =
            report?.toJson();
      }
    }
  }

  /// Kullanıcı Doğrulaması (Firma Kodu, Kullanıcı Adı ve Şifre ile)
  Future<UserModel?> validateLogin(
    String companyCode,
    String username,
    String password,
  ) async {
    try {
      final List<dynamic> users = await _getRawData();

      final userMatch = users.firstWhere(
        (u) => 
          u['companyCode']?.toString().toLowerCase() == companyCode.toLowerCase() && 
          u['username']?.toString().toLowerCase() == username.toLowerCase() && 
          u['password'] == password,
        orElse: () => null,
      );

      if (userMatch != null) {
        return UserModel.fromJson(userMatch);
      }
      return null;
    } catch (e) {
      return null;
    }
  }
}
