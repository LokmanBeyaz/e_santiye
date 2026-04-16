import 'package:e_santiye/core/utils/fade_route.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:e_santiye/features/view/company_selection/widgets/company_list_item.dart';
import 'package:e_santiye/core/extensions/responsive_helper.dart';
import 'package:e_santiye/features/view_model/company_selection/company_selection_view_model.dart';
import 'package:e_santiye/features/view/project_selection/project_selection_view.dart';
import 'package:e_santiye/features/view_model/project_selection/project_selection_view_model.dart';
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

                  // Üst Başlık (ProjectSelectionView hiyerarşisiyle uyumlu)
                  Center(
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: context.normalValue * 2,
                      ),
                      child: Text(
                        'İşlem yapmak istediğiniz ana firmayı seçerek devam edin.',
                        textAlign: TextAlign.center,
                        style: context.textTheme.bodyLarge?.copyWith(
                          color: context.colors.onSurface,
                          fontSize: context.dynamicFontSize(16),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),

                  // Şirket Listesi
                  Expanded(
                    child: viewModel.companies.isEmpty
                        ? _buildEmptyState(context)
                        : Scrollbar(
                            thumbVisibility: true,
                            child: GridView.builder(
                              physics: const BouncingScrollPhysics(),
                              padding: EdgeInsets.symmetric(
                                horizontal: 0,
                                vertical: context.lowValue,
                              ),
                              gridDelegate:
                                  SliverGridDelegateWithMaxCrossAxisExtent(
                                    maxCrossAxisExtent: 600,
                                    mainAxisExtent: context.isMobile
                                        ? 110
                                        : 150,

                                    mainAxisSpacing: 0,

                                    crossAxisSpacing: 0,
                                  ),
                              itemCount: viewModel.companies.length,
                              itemBuilder: (context, index) {
                                final company = viewModel.companies[index];
                                return CompanyListItem(
                                  index: (index + 1).toString(),
                                  company: company,
                                  isSelected:
                                      viewModel.selectedCompany?.anaFirmaId ==
                                      company.anaFirmaId,
                                  onTap: () => viewModel.selectCompany(company),
                                );
                              },
                            ),
                          ),
                  ),

                  // Alt Buton
                  Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: context.lowValue,
                      horizontal: context.normalValue,
                    ),

                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 800),
                        child: SizedBox(
                          width: double.infinity,
                          height: context.dynamicHeight(0.065).clamp(60, 80),
                          child: ElevatedButton(
                            onPressed:
                                viewModel.isSelectionValid &&
                                    !viewModel.isLoading
                                ? () async {
                                    final success = await viewModel
                                        .fetchCompanyToken();
                                    if (success) {
                                      if (!context.mounted) return;
                                      Navigator.push(
                                        context,
                                        FadeRoute(
                                          page: ChangeNotifierProvider(
                                            create: (_) =>
                                                ProjectSelectionViewModel(
                                                  user: viewModel.user,
                                                  selectedCompanyId:
                                                      viewModel
                                                          .selectedCompany
                                                          ?.anaFirmaId ??
                                                      0,
                                                ),
                                            child: ProjectSelectionView(
                                              user: viewModel.user,
                                              selectedCompanyId:
                                                  viewModel
                                                      .selectedCompany
                                                      ?.anaFirmaId ??
                                                  0,
                                            ),
                                          ),
                                        ),
                                      );
                                    } else {
                                      if (!context.mounted) return;
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        const SnackBar(
                                          content: Text(
                                            'Firmaya özel oturum açılamadı. Lütfen tekrar deneyin.',
                                          ),
                                          backgroundColor: Colors.red,
                                        ),
                                      );
                                    }
                                  }
                                : null,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: theme.colorScheme.primary,
                              foregroundColor: theme.colorScheme.onPrimary,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                  context.radiusM,
                                ),
                              ),
                              elevation: 4,
                            ),
                            child: AnimatedSwitcher(
                              duration: const Duration(milliseconds: 300),
                              child: viewModel.isLoading
                                  ? SizedBox(
                                      key: const ValueKey('loading'),
                                      height: context.dynamicHeight(0.03),
                                      width: context.dynamicHeight(0.03),
                                      child: const CircularProgressIndicator(
                                        color: Colors.white,
                                        strokeWidth: 2,
                                      ),
                                    )
                                  : Text(
                                      'Devam Et',
                                      key: const ValueKey('text'),
                                      style: TextStyle(
                                        fontSize: context.dynamicFontSize(18),
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  context.verticalSpaceNormal,
                ],
              );
            },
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

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.domain_disabled_rounded,
            size: 80,
            color: Theme.of(context).colorScheme.outline,
          ),
          const SizedBox(height: 16),
          Text(
            'Atanmış bir firma bulunamadı.',
            style: Theme.of(context).textTheme.titleLarge,
          ),
        ],
      ),
    );
  }
}
