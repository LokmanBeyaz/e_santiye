import 'package:e_santiye/core/utils/fade_route.dart';
import 'package:e_santiye/features/widget/project_selection/project_grid_list.dart';
import 'package:e_santiye/features/widget/project_selection/project_selection_action_button.dart';
import 'package:e_santiye/features/widget/project_selection/project_selection_empty_state.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:e_santiye/core/extensions/responsive_helper.dart';
import 'package:e_santiye/core/models/project_model.dart';
import 'package:e_santiye/core/models/user_model.dart';
import 'package:e_santiye/features/view/report/daily_report_view.dart';
import 'package:e_santiye/features/view_model/project_selection/project_selection_view_model.dart';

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
                _buildHeaderSubtitle(context),
                context.verticalSpaceMedium,
                Expanded(
                  child: viewModel.projects.isEmpty
                      ? ProjectSelectionEmptyState(
                          onRetry: () => viewModel.fetchInitialProjects(),
                        )
                      : ProjectGridList(viewModel: viewModel),
                ),
                ProjectSelectionActionButton(
                  viewModel: viewModel,
                  onPressed: () {
                    if (viewModel.validateAndGo()) {
                      _navigateToDetail(context, viewModel.selectedProject!);
                    }
                  },
                ),
                context.verticalSpaceNormal,
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildHeaderSubtitle(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 800),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: context.normalValue),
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
