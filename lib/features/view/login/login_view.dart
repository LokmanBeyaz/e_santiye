import 'package:e_santiye/core/models/login_request_model.dart';
import 'package:e_santiye/features/view/project_selection/project_selection_view.dart';
import 'package:flutter/material.dart';
import 'package:e_santiye/core/constants/app_constants.dart';
import 'package:e_santiye/core/constants/assets_constants.dart';
import 'package:e_santiye/core/extensions/responsive_helper.dart';
import 'package:e_santiye/features/view_model/login/login_view_model.dart';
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
          // 1. Arka Plan Resmi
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

          // 3. Login İçeriği (Organism: LoginCard)
          Center(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(
                context.lowValue * 2,
              ), // Responsive padding
              child: LoginCard(
                viewModel: _viewModel,
                usernameController: _usernameController,
                passwordController: _passwordController,
                onLoginPressed: () => _handleLogin(context),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Giriş işlemini tetikler.
  Future<void> _handleLogin(BuildContext context) async {
    final success = await _viewModel.login(
      LoginRequestModel(
        username: _usernameController.text,
        password: _passwordController.text,
      ),
    );
    if (success && mounted) {
      _usernameController.clear();
      _passwordController.clear();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Giriş Başarılı!'),
          backgroundColor: Colors.green,
        ),
      );
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ProjectSelectionView(user: _viewModel.user!),
        ),
      );
    } else if (mounted) {
      // Hata durumunda alanları temizle
      _usernameController.clear();
      _passwordController.clear();
    }
  }
}
