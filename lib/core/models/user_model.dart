import 'package:e_santiye/core/models/company_model.dart';

class UserModel {
  final int kullaniciId;
  final String? kullaniciGuid;
  final String? kullaniciAdi;
  final String? kullaniciAdSoyad;
  final String? email;
  final String? sifre;
  final bool? isPortal;
  final bool? isAdmin;
  final bool? crm;
  final bool? erp;
  final DateTime? refreshTokenExpiryTime;
  final String? yetkiGrupGuid;
  final String? token;
  final int? moduleId;
  final String? refreshToken;
  final String? firmaGuid;
  final String? refreshTokenExpiry;
  final List<CompanyModel>? anaFirmalar;

  UserModel({
    required this.kullaniciId,
    this.kullaniciGuid,
    this.kullaniciAdi,
    this.kullaniciAdSoyad,
    this.email,
    this.sifre,
    this.isPortal,
    this.isAdmin,
    this.crm,
    this.erp,
    this.refreshTokenExpiryTime,
    this.yetkiGrupGuid,
    this.token,
    this.moduleId,
    this.refreshToken,
    this.firmaGuid,
    this.refreshTokenExpiry,
    this.anaFirmalar,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    // API cevabında kullanıcı verisi 'kullanici' içinde gelir
    final Map<String, dynamic> userData = json['kullanici'] is Map
        ? Map<String, dynamic>.from(json['kullanici'])
        : {};

    return UserModel(
      kullaniciId: userData['kullaniciId'] as int? ?? 0,
      kullaniciGuid: userData['kullaniciGuid']?.toString(),
      kullaniciAdi: userData['kullaniciAdi']?.toString(),
      kullaniciAdSoyad: userData['kullaniciAdSoyad']?.toString(),
      email: userData['email']?.toString(),
      sifre: userData['sifre']?.toString(),
      isPortal: userData['isPortal'] == 1 || userData['isPortal'] == true,
      isAdmin: userData['isAdmin'] == 1 || userData['isAdmin'] == true,
      crm: userData['crm'] == 1 || userData['crm'] == true,
      erp: userData['erp'] == 1 || userData['erp'] == true,
      refreshTokenExpiryTime: userData['refreshTokenExpiryTime'] != null
          ? DateTime.tryParse(userData['refreshTokenExpiryTime'].toString())
          : null,
      yetkiGrupGuid: userData['yetkiGrupGuid']?.toString(),
      token: json['token']?.toString(),
      moduleId: json['moduleId'] as int? ?? userData['moduleId'] as int?,
      refreshToken: json['refreshToken']?.toString(),
      firmaGuid: json['firmaGuid']?.toString(),
      refreshTokenExpiry: json['refreshTokenExpiry']?.toString(),
      anaFirmalar: json['anaFirmalar'] != null
          ? (json['anaFirmalar'] as List<dynamic>)
                .map((e) => CompanyModel.fromJson(e))
                .toList()
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'kullanici': {
        'kullaniciId': kullaniciId,
        'kullaniciGuid': kullaniciGuid,
        'kullaniciAdi': kullaniciAdi,
        'kullaniciAdSoyad': kullaniciAdSoyad,
        'email': email,
        'sifre': sifre,
        'isPortal': isPortal,
        'isAdmin': isAdmin,
        'crm': crm,
        'erp': erp,
        'refreshTokenExpiryTime': refreshTokenExpiryTime?.toIso8601String(),
        'yetkiGrupGuid': yetkiGrupGuid,
      },
      'token': token,
      'moduleId': moduleId,
      'refreshToken': refreshToken,
      'firmaGuid': firmaGuid,
      'refreshTokenExpiry': refreshTokenExpiry,
      'anaFirmalar': anaFirmalar?.map((e) => e.toJson()).toList(),
    };
  }
}
