import 'package:e_santiye/core/utils/fade_route.dart';
import 'package:e_santiye/features/view/company_selection/widgets/company_grid_list.dart';
import 'package:e_santiye/features/view/company_selection/widgets/company_selection_action_button.dart';
import 'package:e_santiye/features/view/company_selection/widgets/company_selection_empty_state.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:e_santiye/core/extensions/responsive_helper.dart';
import 'package:e_santiye/features/view_model/company_selection/company_selection_view_model.dart';
import 'package:e_santiye/features/widget/common/confirm_dialog.dart';
import 'package:e_santiye/features/view/login/login_view.dart';

class CompanySelectionView extends StatelessWidget {
  const CompanySelectionView({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<CompanySelectionViewModel>();
    final theme = Theme.of(context);

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        _handleExit(context);
      },
      child: Scaffold(
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          centerTitle: true,
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new_rounded),
            onPressed: () => _handleExit(context),
          ),
          title: Text(
            'Firma Seçimi',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: theme.colorScheme.onSurface,
              fontSize: context.dynamicFontSize(20),
            ),
          ),
        ),
        body: SafeArea(
          child: ListenableBuilder(
            listenable: viewModel,
            builder: (context, child) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 16),
                  _buildHeaderSubtitle(context),
                  const SizedBox(height: 32),
                  Expanded(
                    child: viewModel.companies.isEmpty
                        ? const CompanySelectionEmptyState()
                        : CompanyGridList(viewModel: viewModel),
                  ),
                  CompanySelectionActionButton(viewModel: viewModel),
                  context.verticalSpaceNormal,
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildHeaderSubtitle(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: context.normalValue * 2),
        child: Text(
          'İşlem yapmak istediğiniz ana firmayı seçerek devam edin.',
          textAlign: TextAlign.center,
          style: context.textTheme.bodyLarge?.copyWith(
            color: context.colors.onSurface,
            fontSize: context.dynamicFontSize(16),
          ),
        ),
      ),
    );
  }

  void _handleExit(BuildContext context) {
    ConfirmDialog.show(
      context,
      title: 'Oturumu Kapat',
      message: 'Giriş ekranına dönmek istediğinize emin misiniz?',
      onConfirm: () {
        Navigator.pushAndRemoveUntil(
          context,
          FadeRoute(page: const LoginView()),
          (route) => false,
        );
      },
    );
  }
}
