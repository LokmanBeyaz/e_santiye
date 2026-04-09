import 'package:e_santiye/core/utils/fade_route.dart';
import 'package:e_santiye/core/models/login_request_model.dart';
import 'package:e_santiye/core/models/user_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:e_santiye/core/constants/app_constants.dart';
import 'package:e_santiye/core/constants/assets_constants.dart';
import 'package:e_santiye/core/extensions/responsive_helper.dart';
import 'package:e_santiye/features/view_model/login/login_view_model.dart';
import 'package:e_santiye/features/view/company_selection/company_selection_view.dart';
import 'package:e_santiye/features/view_model/company_selection/company_selection_view_model.dart';
import 'package:e_santiye/features/view/project_selection/project_selection_view.dart';
import 'package:e_santiye/features/view_model/project_selection/project_selection_view_model.dart';
import 'package:e_santiye/features/widget/login_widget/login_card.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final LoginViewModel _viewModel = LoginViewModel();

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Stack(
        children: [
          // 1. Arka Plan Resmi (Sabit kalır)
          Positioned.fill(
            child: Image.asset(
              AssetsConstants.backgroundImage,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) =>
                  Container(color: context.theme.scaffoldBackgroundColor),
            ),
          ),

          // 2. Koyu Overlay
          Positioned.fill(
            child: Container(
              color: AppColors.overlayColor.withValues(
                alpha: AppConstants.opacityLow,
              ),
            ),
          ),

          // 3. Login İçeriği (Klavye geldiğinde içeriği iter ama arkadaki resmi bozmaz)
          Positioned.fill(
            child: Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom,
              ),
              child: Center(
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(context.lowValue * 2),
                  child: LoginCard(
                    viewModel: _viewModel,
                    usernameController: _usernameController,
                    passwordController: _passwordController,
                    onLoginPressed: () => _handleLogin(context),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Giriş işlemini tetikler.
  Future<void> _handleLogin(BuildContext context) async {
    print('LOGIN VIEW: Butona basıldı, ViewModel çağrılıyor...');
    final success = await _viewModel.login(
      LoginRequestModel(
        username: _usernameController.text.trim(),
        password: _passwordController.text.trim(),
      ),
    );
    if (success && mounted) {
      final user = _viewModel.user!;
      final companies = user.anaFirmalar ?? [];

      // Akıllı Yönlendirme Mantığı
      if (companies.length == 1) {
        // 1. Tek firma varsa otomatik token al ve direkt projelere git
        final companyId = companies.first.anaFirmaId;
        final tokenSuccess = await _viewModel.generateCompanyToken(companyId);

        if (tokenSuccess && mounted) {
          Navigator.pushReplacement(
            context,
            FadeRoute(
              page: ChangeNotifierProvider(
                create: (_) => ProjectSelectionViewModel(
                  user: user,
                  selectedCompanyId: companyId,
                ),
                child: ProjectSelectionView(
                  user: user,
                  selectedCompanyId: companyId,
                ),
              ),
            ),
          );
        } else if (mounted) {
          // Token alınamazsa yine de firma seçimine gönder (hata yönetimi için)
          _navigateToCompanySelection(context, user);
        }
      } else {
        // 2. Birden fazla firma varsa seçim ekranına git
        _navigateToCompanySelection(context, user);
      }

      _usernameController.clear();
      _passwordController.clear();
    } else if (mounted) {
      _usernameController.clear();
      _passwordController.clear();
    }
  }

  /// Firma seçim sayfasına yönlendirir.
  void _navigateToCompanySelection(BuildContext context, UserModel user) {
    Navigator.push(
      context,
      FadeRoute(
        page: ChangeNotifierProvider(
          create: (context) => CompanySelectionViewModel(user: user),
          child: const CompanySelectionView(),
        ),
      ),
    );
  }
}
