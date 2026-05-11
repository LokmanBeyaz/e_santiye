import 'package:flutter/material.dart';
import 'package:e_santiye/core/extensions/responsive_helper.dart';

class ProjectSelectionEmptyState extends StatelessWidget {
  final VoidCallback onRetry;

  const ProjectSelectionEmptyState({super.key, required this.onRetry});

  @override
  Widget build(BuildContext context) {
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
              onPressed: onRetry,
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
}
