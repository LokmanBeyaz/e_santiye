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

    return [...realCompanies];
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
