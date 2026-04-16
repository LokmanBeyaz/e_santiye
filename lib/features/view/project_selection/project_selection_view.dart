import 'package:e_santiye/core/utils/fade_route.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:e_santiye/core/extensions/responsive_helper.dart';
import 'package:e_santiye/core/models/project_model.dart';
import 'package:e_santiye/core/models/user_model.dart';
import 'package:e_santiye/features/view/report/daily_report_view.dart';
import 'package:e_santiye/features/view_model/project_selection/project_selection_view_model.dart';
import 'package:e_santiye/features/widget/project_selection/project_list_item.dart';

class ProjectSelectionView extends StatefulWidget {
  final UserModel user;
  final int selectedCompanyId;

  const ProjectSelectionView({
    super.key,
    required this.user,
    required this.selectedCompanyId,
  });

  @override
  State<ProjectSelectionView> createState() => _ProjectSelectionViewState();
}

class _ProjectSelectionViewState extends State<ProjectSelectionView> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      FocusScope.of(context).unfocus();
      context.read<ProjectSelectionViewModel>().fetchInitialProjects();
    });
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<ProjectSelectionViewModel>();
    final theme = Theme.of(context);

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Proje Seçimi',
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
          builder: (context, _) {
            if (viewModel.isLoading && viewModel.projects.isEmpty) {
              return const Center(child: CircularProgressIndicator());
            }

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                context.verticalSpaceNormal,

                // Üst Başlık
                Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 800),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: context.normalValue,
                      ),
                      child: Text(
                        'İşlem yapmak istediğiniz projeyi seçerek devam edin.',
                        textAlign: TextAlign.center,
                        style: context.textTheme.bodyLarge?.copyWith(
                          color: context.colors.onSurface,
                          fontSize: context.dynamicFontSize(16),
                        ),
                      ),
                    ),
                  ),
                ),
                context.verticalSpaceMedium,

                // Bağımsız Scroll Edilebilir Liste
                Expanded(
                  child: viewModel.projects.isEmpty
                      ? _buildEmptyState(context, viewModel)
                      : Scrollbar(
                          thumbVisibility: true,
                          child: GridView.builder(
                            physics: const BouncingScrollPhysics(),
                            padding: EdgeInsets.only(
                              bottom: context.mediumValue,
                            ),
                            gridDelegate:
                                SliverGridDelegateWithMaxCrossAxisExtent(
                                  maxCrossAxisExtent: 600,
                                  mainAxisExtent: context.isMobile ? 110 : 150,

                                  mainAxisSpacing: 0,
                                  crossAxisSpacing: 0,
                                ),

                            itemCount: viewModel.projects.length,
                            itemBuilder: (context, index) {
                              final project = viewModel.projects[index];
                              return ProjectListItem(
                                index: (index + 1).toString(),
                                name: project.projeTanim ?? 'İsimsiz Proje',
                                startDate: project.basTarih ?? '',
                                endDate: project.bitTarih ?? '',
                                isSelected:
                                    viewModel.selectedProject == project,
                                onTap: () {
                                  viewModel.setSelectedProject(project);
                                },
                              );
                            },
                          ),
                        ),
                ),

                // Sabit Alt Buton
                _buildBottomActionButton(context, viewModel),
                context.verticalSpaceNormal,
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildBottomActionButton(
    BuildContext context,
    ProjectSelectionViewModel viewModel,
  ) {
    if (viewModel.projects.isEmpty) return const SizedBox.shrink();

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
                  ? () {
                      if (viewModel.validateAndGo()) {
                        _navigateToDetail(context, viewModel.selectedProject!);
                      }
                    }
                  : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.primary,
                foregroundColor: Theme.of(context).colorScheme.onPrimary,
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(context.radiusM),
                ),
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
                        'Projeye Git',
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

  Widget _buildEmptyState(
    BuildContext context,
    ProjectSelectionViewModel viewModel,
  ) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.domain_disabled_rounded,
            size: context.dynamicHeight(0.1),
            color: context.colors.onSurface.withValues(alpha: 0.2),
          ),
          context.verticalSpaceNormal,
          Text(
            'Bu firmaya ait proje bulunamadı.',
            style: context.textTheme.titleMedium?.copyWith(
              color: context.colors.onSurface.withValues(alpha: 0.6),
              fontSize: context.dynamicFontSize(16),
            ),
          ),
          context.verticalSpaceMedium,
          Container(
            width: double.infinity,
            margin: EdgeInsets.symmetric(horizontal: context.normalValue * 2),
            child: ElevatedButton.icon(
              onPressed: () => viewModel.fetchInitialProjects(),
              icon: const Icon(Icons.refresh_rounded),
              label: const Text('Tekrar Dene'),
              style: ElevatedButton.styleFrom(
                minimumSize: Size(0, context.dynamicHeight(0.06)),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(context.radiusM),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _navigateToDetail(BuildContext context, ProjectModel project) {
    Navigator.push(
      context,
      FadeRoute(
        page: DailyReportView(
          user: widget.user,
          anaFirmaId: widget.selectedCompanyId,
          project: project,
        ),
      ),
    );
  }
}
