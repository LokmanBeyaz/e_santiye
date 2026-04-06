class LoginRequestModel {
  final String username;
  final String password;
  final String companyCode; // Yeni: Firma Kodu

  LoginRequestModel({
    required this.username,
    required this.password,
    required this.companyCode,
  });

  /// API isteği için JSON formatına dönüştürür.
  Map<String, dynamic> toJson() {
    return {
      'username': username,
      'password': password,
      'companyCode': companyCode,
    };
  }
}
