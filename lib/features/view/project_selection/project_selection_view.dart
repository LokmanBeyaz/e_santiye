import 'package:flutter/material.dart';
import 'package:e_santiye/core/extensions/responsive_helper.dart';
import 'package:e_santiye/core/models/project_model.dart';
import 'package:e_santiye/core/models/user_model.dart';
import 'package:e_santiye/features/view/report/daily_report_view.dart';
import 'package:e_santiye/features/view_model/project_selection/project_selection_view_model.dart';
import 'package:e_santiye/features/widget/project_selection/project_selection_widgets.dart';
import 'package:e_santiye/features/widget/common/confirm_dialog.dart';
import 'package:e_santiye/features/widget/common/success_dialog.dart';

class ProjectSelectionView extends StatefulWidget {
  final UserModel user;
  final bool showSuccessToast;
  const ProjectSelectionView({
    super.key,
    required this.user,
    this.showSuccessToast = false,
  });

  @override
  State<ProjectSelectionView> createState() => _ProjectSelectionViewState();
}

class _ProjectSelectionViewState extends State<ProjectSelectionView> {
  late final ProjectSelectionViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = ProjectSelectionViewModel(
      username: widget.user.username ?? '',
    );

    if (widget.showSuccessToast) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        SuccessDialog.show(context, 'Giriş Başarılı!');
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        _handleExit(context);
      },
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          centerTitle: false,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new_rounded),
            onPressed: () => _handleExit(context),
          ),
          title: Text(
            widget.user.name ?? '',
            style: context.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: context.colors.onSurface,
            ),
          ),
          actions: [
            Padding(
              padding: EdgeInsets.only(right: context.normalValue),
              child: Center(
                child: Text(
                  'e-Şantiye',
                  style: context.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w900,
                    color: context.colors.primary,
                  ),
                ),
              ),
            ),
          ],
        ),
        body: ListenableBuilder(
          listenable: _viewModel,
          builder: (context, _) {
            return SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                children: [
                  SizedBox(height: context.normalValue),

                  // 2. Başlık ve Açıklama
                  _buildTitleSection(context),

                  // 3. Filtreleme Kartı
                  ProjectFilterCard(viewModel: _viewModel),

                  // 4. Proje Listesi
                  if (_viewModel.isLoading)
                    const Padding(
                      padding: EdgeInsets.all(32),
                      child: CircularProgressIndicator(),
                    )
                  else
                    Column(
                      children: _viewModel.projects.map((project) {
                        return ProjectListItem(
                          index: project.index,
                          name: project.name,
                          startDate: project.startDate,
                          endDate: project.endDate,
                          onTap: () => _navigateToDetail(context, project),
                        );
                      }).toList(),
                    ),

                  SizedBox(height: context.normalValue),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  void _navigateToDetail(BuildContext context, ProjectModel project) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DailyReportView(
          user: widget.user,
          projectId: project.id,
          projectName: project.name,
        ),
      ),
    );
  }

  void _handleExit(BuildContext context) {
    ConfirmDialog.show(
      context,
      title: 'Oturumu Kapat',
      message: 'Giriş ekranına dönmek istediğinize emin misiniz? ',
      onConfirm: () {
        Navigator.pop(context);
      },
    );
  }

  Widget _buildTitleSection(BuildContext context) {
    return Column(
      children: [
        Text(
          'Proje Seçimi',
          style: context.textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: context.colors.onSurface,
          ),
        ),
        SizedBox(height: context.lowValue),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: context.dynamicWidth(0.15)),
          child: Text(
            'Lütfen devam etmek istediğiniz şantiyeyi seçin.',
            textAlign: TextAlign.center,
            style: context.textTheme.bodyMedium?.copyWith(
              color: context.colors.onSurface.withValues(alpha: 0.6),
            ),
          ),
        ),
        SizedBox(height: context.lowValue),
      ],
    );
  }
}
