import 'package:flutter/material.dart';
import 'package:e_santiye/core/extensions/responsive_helper.dart';
import 'package:e_santiye/features/view_model/login/login_view_model.dart';
import 'package:e_santiye/features/widget/common/glass_container.dart';
import 'login_header.dart';
import 'login_text_field.dart';
import 'login_button.dart';

class LoginCard extends StatelessWidget {
  const LoginCard({
    super.key,
    required this.viewModel,
    required this.companyController,
    required this.usernameController,
    required this.passwordController,
    required this.onLoginPressed,
  });

  final LoginViewModel viewModel;
  final TextEditingController companyController;
  final TextEditingController usernameController;
  final TextEditingController passwordController;
  final VoidCallback onLoginPressed;

  @override
  Widget build(BuildContext context) {
    return GlassContainer(
      width: context.isMobile ? context.dynamicWidth(0.9) : 500,
      padding: EdgeInsets.symmetric(
        horizontal: context.normalValue,
        vertical: context.mediumValue,
      ),
      child: ListenableBuilder(
        listenable: viewModel,
        builder: (context, _) {
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const LoginHeader(),
              SizedBox(height: context.mediumValue),
              LoginTextField(
                label: 'FİRMA KODU',
                hint: 'Firma kodunu girin ',
                icon: Icons.business_outlined,
                controller: companyController,
                textInputAction: TextInputAction.next,
              ),
              SizedBox(height: context.normalValue),
              LoginTextField(
                label: 'KULLANICI ADI',
                hint: 'Kullanıcı adınızı girin',
                icon: Icons.person_outline,
                controller: usernameController,
                textInputAction: TextInputAction.next,
              ),
              SizedBox(height: context.normalValue),
              LoginTextField(
                label: 'ŞİFRE',
                hint: 'Şifrenizi girin',
                icon: Icons.lock_outline,
                controller: passwordController,
                isPassword: true,
                isPasswordVisible: viewModel.isPasswordVisible,
                onSuffixIconTap: viewModel.togglePasswordVisibility,
                textInputAction: TextInputAction.done,
                onSubmitted: (_) => onLoginPressed(),
              ),
              if (viewModel.errorMessage != null)
                Padding(
                  padding: EdgeInsets.only(top: context.lowValue),
                  child: Text(
                    viewModel.errorMessage!,
                    style: context.textTheme.labelSmall?.copyWith(
                      color: context.colors.error,
                    ),
                  ),
                ),
              SizedBox(height: context.mediumValue),
              LoginButton(
                isLoading: viewModel.isLoading,
                onPressed: onLoginPressed,
              ),
            ],
          );
        },
      ),
    );
  }
}
