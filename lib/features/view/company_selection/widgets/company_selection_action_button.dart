import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:e_santiye/core/extensions/responsive_helper.dart';
import 'package:e_santiye/core/utils/fade_route.dart';
import 'package:e_santiye/features/view_model/company_selection/company_selection_view_model.dart';
import 'package:e_santiye/features/view_model/project_selection/project_selection_view_model.dart';
import 'package:e_santiye/features/view/project_selection/project_selection_view.dart';

class CompanySelectionActionButton extends StatelessWidget {
  final CompanySelectionViewModel viewModel;

  const CompanySelectionActionButton({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    if (viewModel.companies.isEmpty) return const SizedBox.shrink();

    return Padding(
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
              onPressed: viewModel.isSelectionValid && !viewModel.isLoading
                  ? () => _handleContinue(context)
                  : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: context.colors.primary,
                foregroundColor: context.colors.onPrimary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(context.radiusM),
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
    );
  }

  Future<void> _handleContinue(BuildContext context) async {
    final success = await viewModel.fetchCompanyToken();
    if (success) {
      if (!context.mounted) return;
      Navigator.push(
        context,
        FadeRoute(
          page: ChangeNotifierProvider(
            create: (_) => ProjectSelectionViewModel(
              user: viewModel.user,
              selectedCompanyId: viewModel.selectedCompany?.anaFirmaId ?? 0,
            ),
            child: ProjectSelectionView(
              user: viewModel.user,
              selectedCompanyId: viewModel.selectedCompany?.anaFirmaId ?? 0,
            ),
          ),
        ),
      );
    } else {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Firmaya özel oturum açılamadı. Lütfen tekrar deneyin.'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }
}
