import 'package:flutter/material.dart';
import 'package:e_santiye/core/extensions/responsive_helper.dart';
import 'package:e_santiye/features/view_model/project_selection/project_selection_view_model.dart';

class ProjectSelectionActionButton extends StatelessWidget {
  final ProjectSelectionViewModel viewModel;
  final VoidCallback onPressed;

  const ProjectSelectionActionButton({
    super.key,
    required this.viewModel,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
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
                  ? onPressed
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
}
