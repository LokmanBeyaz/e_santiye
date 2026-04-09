class LoginRequestModel {
  final String username;
  final String password;

  LoginRequestModel({required this.username, required this.password});

  /// API isteği için JSON formatına dönüştürür.
  Map<String, dynamic> toJson() {
    return {'kullaniciAdi': username, 'kullaniciSifre': password};
  }
}
