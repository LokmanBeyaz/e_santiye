import 'package:e_santiye/core/models/project_model.dart';

class UserModel {
  final String id;
  final String? username;
  final String? companyCode; // Yeni: Firma Kodu
  final String? name;
  final String? email;
  final String? token;
  final List<ProjectModel>? projects; // Yeni: Kullanıcıya atanmış projeler

  UserModel({
    required this.id,
    this.username,
    this.companyCode,
    this.name,
    this.email,
    this.token,
    this.projects,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['username'] as String, // username'i id olarak kullandık
      username: json['username'] as String?,
      companyCode: json['companyCode'] as String?,
      name: json['name'] as String?,
      email: json['email'] as String?,
      token: json['token'] as String?,
      projects: json['projects'] != null
          ? (json['projects'] as List<dynamic>)
                .map((e) => ProjectModel.fromJson(e))
                .toList()
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'username': username,
      'companyCode': companyCode,
      'name': name,
      'email': email,
      'token': token,
      'projects': projects?.map((e) => e.toJson()).toList(),
    };
  }
}
