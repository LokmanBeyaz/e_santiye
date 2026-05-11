import 'package:flutter/material.dart';
import 'package:e_santiye/core/extensions/responsive_helper.dart';

class ImageActionButtons extends StatelessWidget {
  final bool isEdit;
  final bool hasImages;
  final VoidCallback onCancel;
  final VoidCallback onSave;

  const ImageActionButtons({
    super.key,
    required this.isEdit,
    required this.hasImages,
    required this.onCancel,
    required this.onSave,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TextButton(
            onPressed: onCancel,
            child: const Text('İPTAL'),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: ElevatedButton(
            onPressed: hasImages ? onSave : null,
            style: ElevatedButton.styleFrom(
              backgroundColor: context.colors.primary,
              foregroundColor: context.colors.onPrimary,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(context.radiusM),
              ),
            ),
            child: Text(isEdit ? 'KAYDET' : 'GÖRSELİ EKLE'),
          ),
        ),
      ],
    );
  }
}
