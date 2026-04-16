import 'package:flutter/material.dart';
import 'package:e_santiye/core/models/company_model.dart';
import 'package:e_santiye/core/models/user_model.dart';
import 'package:e_santiye/core/services/auth_service.dart';

class CompanySelectionViewModel extends ChangeNotifier {
  final UserModel user;
  final AuthService _authService = AuthService();

  CompanyModel? _selectedCompany;
  bool _isLoading = false;

  CompanyModel? get selectedCompany => _selectedCompany;
  bool get isLoading => _isLoading;
  List<CompanyModel> get companies {
    final realCompanies = user.anaFirmalar ?? [];

    // Test amaçlı 15 adet uzun isimli firma ekliyoruz
    final mockCompanies = List.generate(
      15,
      (index) => CompanyModel(
        anaFirmaId: 999 + index,
        kisaUnvan: index % 2 == 0
            ? "Mega Dev Konsorsiyum Uluslararası İnşaat ve Yapı Malzemeleri Lojistik Daire Başkanlığı"
            : "Anadolu Global Altyapı Yatırımları Geliştirme ve Koordinasyon Merkezi Müdürlüğü - $index",
        anaFirmaTanim:
            "Mock Test Firması - Bu veri test bittikten sonra sililecektir.",
      ),
    );

    return [...realCompanies, ...mockCompanies];
  }

  CompanySelectionViewModel({required this.user});

  void selectCompany(CompanyModel company) {
    _selectedCompany = company;
    notifyListeners();
  }

  /// Seçilen firma için yeni token alır.
  Future<bool> fetchCompanyToken() async {
    if (_selectedCompany == null) return false;

    _isLoading = true;
    notifyListeners();

    try {
      final result = await _authService.generateNewToken(
        _selectedCompany!.anaFirmaId,
      );
      _isLoading = false;
      notifyListeners();
      return result;
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  bool get isSelectionValid => _selectedCompany != null;
}
