import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:e_santiye/core/models/project_model.dart';
import 'package:e_santiye/core/models/user_model.dart';

class ProjectService {
  /// Assets içindeki ham listeyi çeker.
  Future<List<dynamic>> _getRawData() async {
    final String response = await rootBundle.loadString('assets/mock/projects.json');
    return await json.decode(response) as List<dynamic>;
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

  /// Kullanıcı Doğrulaması (Projelerle birlikte döner)
  Future<UserModel?> validateLogin(String username, String password) async {
    try {
      final List<dynamic> users = await _getRawData();
      
      final userMatch = users.firstWhere(
        (u) => u['username'] == username && u['password'] == password,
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
