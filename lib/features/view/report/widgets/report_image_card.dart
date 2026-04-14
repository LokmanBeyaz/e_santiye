import 'package:flutter/material.dart';
import 'package:e_santiye/core/models/report/report_image_model.dart';
import 'package:e_santiye/features/view/report/widgets/report_section_card.dart';
import 'package:e_santiye/core/constants/app_constants.dart';

class ReportImageCard extends StatelessWidget {
  final ReportImageModel item;
  final VoidCallback? onDelete;
  final VoidCallback? onEdit;
  final VoidCallback? onTap;

  const ReportImageCard({
    super.key,
    required this.item,
    this.onDelete,
    this.onEdit,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // Liste boş değilse ilk görseli al
    final String? firstImageUrl = item.gorselUrlleri.isNotEmpty
        ? item.gorselUrlleri.first
        : null;
    final hasImage = firstImageUrl != null && firstImageUrl.isNotEmpty;

    return ReportSectionCard(
      title: 'Görsel Ekle',
      onAddPressed: onEdit,
      content: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppConstants.radiusM),
        child: Container(
          width: double.infinity,
          height: 200,
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(AppConstants.radiusM),
            image: hasImage
                ? DecorationImage(
                    image: AssetImage(firstImageUrl),
                    fit: BoxFit.cover,
                  )
                : null,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (!hasImage) ...[
                Icon(
                  Icons.add_a_photo_outlined,
                  size: 40,
                  color: Theme.of(context).colorScheme.primary,
                ),
                const SizedBox(height: 8),
                Text(
                  'Fotoğraf Seç',
                  style: Theme.of(context).textTheme.labelLarge,
                ),
              ],
              if (hasImage)
                Align(
                  alignment: Alignment.topRight,
                  child: IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: onDelete,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
