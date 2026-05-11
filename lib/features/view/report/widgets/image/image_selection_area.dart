import 'dart:io';
import 'package:flutter/material.dart';
import 'package:e_santiye/core/extensions/responsive_helper.dart';
import 'package:e_santiye/features/view/report/widgets/report_image_elements.dart';

class ImageSelectionArea extends StatelessWidget {
  final List<String> selectedImages;
  final VoidCallback onPickImages;
  final Function(int) onDelete;
  final Function(int) onSetCover;

  const ImageSelectionArea({
    super.key,
    required this.selectedImages,
    required this.onPickImages,
    required this.onDelete,
    required this.onSetCover,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 100,
          child: ImagePickerButton(
            icon: Icons.add_a_photo_outlined,
            label: 'Seç',
            color: context.colors.primary,
            onTap: onPickImages,
          ),
        ),
        const SizedBox(width: 12),
        if (selectedImages.isNotEmpty)
          Expanded(
            child: SizedBox(
              height: 120,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: selectedImages.length,
                itemBuilder: (context, index) => ImagePreviewItem(
                  file: File(selectedImages[index]),
                  isCover: index == 0,
                  onDelete: () => onDelete(index),
                  onSetCover: () => onSetCover(index),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
