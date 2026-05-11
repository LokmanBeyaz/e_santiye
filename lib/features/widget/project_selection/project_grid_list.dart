import 'package:flutter/material.dart';
import 'package:e_santiye/core/extensions/responsive_helper.dart';
import 'package:e_santiye/features/view_model/project_selection/project_selection_view_model.dart';
import 'package:e_santiye/features/widget/project_selection/project_list_item.dart';

class ProjectGridList extends StatelessWidget {
  final ProjectSelectionViewModel viewModel;

  const ProjectGridList({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return Scrollbar(
      thumbVisibility: true,
      child: GridView.builder(
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.only(bottom: context.mediumValue),
        gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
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
            isSelected: viewModel.selectedProject == project,
            onTap: () => viewModel.setSelectedProject(project),
          );
        },
      ),
    );
  }
}
