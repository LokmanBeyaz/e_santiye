import 'package:flutter/material.dart';
import 'package:e_santiye/core/extensions/responsive_helper.dart';

class PersonnelTransferHeader extends StatelessWidget {
  final int personnelCount;
  final VoidCallback onClose;

  const PersonnelTransferHeader({
    super.key,
    required this.personnelCount,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(28, 28, 28, 20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: context.colors.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(
              Icons.auto_awesome_motion_rounded,
              color: context.colors.primary,
              size: 28,
            ),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Aktarım Süreci',
                  style: context.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: context.colors.onSurface,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '$personnelCount personel için rapor tarihi belirleyin.',
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: context.colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: onClose,
            icon: const Icon(Icons.close_rounded),
            style: IconButton.styleFrom(
              backgroundColor: context.colors.surfaceContainerHighest.withValues(alpha: 0.3),
              padding: const EdgeInsets.all(8),
            ),
          ),
        ],
      ),
    );
  }
}
