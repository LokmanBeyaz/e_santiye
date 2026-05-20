import 'package:flutter/material.dart';
import 'package:e_santiye/core/extensions/responsive_helper.dart';
import 'package:e_santiye/core/models/report/report_image_model.dart';
import 'package:e_santiye/features/view/report/widgets/report_shared_widgets.dart';
import 'package:e_santiye/features/view/report/widgets/image_viewer_dialog.dart';

class ReportImageTable extends StatelessWidget {
  final List<ReportImageModel> items;
  final Function(ReportImageModel)? onImageDelete;
  final Function(String)? onCategoryDelete;
  final Function(String)? onAddImageToCategory;

  const ReportImageTable({
    super.key,
    required this.items,
    this.onImageDelete,
    this.onCategoryDelete,
    this.onAddImageToCategory,
  });

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return const ReportEmptyState(message: 'Henüz görsel eklenmemiş.');
    }

    // Görselleri kategorilerine göre grupla
    final Map<String, List<ReportImageModel>> groupedItems = {};
    for (var item in items) {
      final cat = item.fileKategori ?? 'Genel';
      groupedItems.putIfAbsent(cat, () => []).add(item);
    }

    return Column(
      children: [
        for (var entry in groupedItems.entries) ...[
          CategoryGroupWidget(
            categoryName: entry.key,
            images: entry.value,
            onAddPressed: () {
              if (onAddImageToCategory != null) {
                onAddImageToCategory!(entry.key);
              }
            },
            onCategoryDelete: () {
              if (onCategoryDelete != null) {
                onCategoryDelete!(entry.key);
              }
            },
            onImageDelete: (img) {
              if (onImageDelete != null) {
                onImageDelete!(img);
              }
            },
          ),
          const SizedBox(height: 16),
        ],
      ],
    );
  }
}

class CategoryGroupWidget extends StatefulWidget {
  final String categoryName;
  final List<ReportImageModel> images;
  final VoidCallback onAddPressed;
  final VoidCallback onCategoryDelete;
  final Function(ReportImageModel) onImageDelete;

  const CategoryGroupWidget({
    super.key,
    required this.categoryName,
    required this.images,
    required this.onAddPressed,
    required this.onCategoryDelete,
    required this.onImageDelete,
  });

  @override
  State<CategoryGroupWidget> createState() => _CategoryGroupWidgetState();
}

class _CategoryGroupWidgetState extends State<CategoryGroupWidget> {
  bool _isExpanded = true;

  @override
  Widget build(BuildContext context) {
    final primaryColor = context.colors.primary; // Turuncu ana renk

    return Container(
      decoration: BoxDecoration(
        color: context.colors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: context.colors.outlineVariant.withValues(alpha: 0.3),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Kategori Başlık Satırı
          InkWell(
            onTap: () {
              setState(() {
                _isExpanded = !_isExpanded;
              });
            },
            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 14.0,
              ),
              child: Row(
                children: [
                  // Yön Oku (Expansion Indicator)
                  AnimatedRotation(
                    turns: _isExpanded ? 0.25 : 0.0,
                    duration: const Duration(milliseconds: 200),
                    child: Icon(
                      Icons.keyboard_arrow_right_rounded,
                      color: context.colors.onSurface.withValues(alpha: 0.6),
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 8),

                  // Kategori Adı
                  Text(
                    widget.categoryName,
                    style: context.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: context.colors.onSurface,
                    ),
                  ),
                  const SizedBox(width: 10),

                  // Artı Butonu (Bu kategoriye özel görsel eklemek için)
                  Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: widget.onAddPressed,
                      customBorder: const CircleBorder(),
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: primaryColor.withValues(alpha: 0.08),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(Icons.add, color: primaryColor, size: 16),
                      ),
                    ),
                  ),

                  const Spacer(),

                  // Kategori Silme Butonu (Çöp Kutusu)
                  IconButton(
                    onPressed: widget.onCategoryDelete,
                    icon: const Icon(Icons.delete_outline_rounded),
                    color: Colors.redAccent,
                    iconSize: 22,
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                    splashRadius: 22,
                  ),
                ],
              ),
            ),
          ),

          // Görsel Listesi (Yatay Kaydırılabilir Grid / Row)
          AnimatedCrossFade(
            firstChild: const SizedBox(width: double.infinity),
            secondChild: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Divider(height: 1, thickness: 1),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    children: [
                      for (var img in widget.images) ...[
                        _buildImageCard(context, img),
                        const SizedBox(width: 14),
                      ],
                    ],
                  ),
                ),
              ],
            ),
            crossFadeState: _isExpanded
                ? CrossFadeState.showSecond
                : CrossFadeState.showFirst,
            duration: const Duration(milliseconds: 200),
          ),
        ],
      ),
    );
  }

  Widget _buildImageCard(BuildContext context, ReportImageModel image) {
    return Container(
      width: 150,
      decoration: BoxDecoration(
        color: context.colors.surfaceContainerHighest.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: context.colors.outlineVariant.withValues(alpha: 0.2),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Görsel Önizleme Alanı
          Stack(
            children: [
              GestureDetector(
                onTap: () {
                  if (image.fileUrlGoster != null &&
                      image.fileUrlGoster!.isNotEmpty) {
                    showDialog(
                      context: context,
                      builder: (context) => ImageViewerDialog(
                        urls: [image.fileUrlGoster!],
                        description: image.fileName,
                      ),
                    );
                  }
                },
                child: Container(
                  height: 120,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(12),
                    ),
                    color: context.colors.surfaceContainerHighest.withValues(
                      alpha: 0.3,
                    ),
                  ),
                  child: ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(12),
                    ),
                    child: Image.network(
                      image.fileUrlGoster ?? '',
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Container(
                        color: context.colors.primary.withValues(alpha: 0.05),
                        child: Icon(
                          Icons.broken_image_outlined,
                          color: context.colors.primary.withValues(alpha: 0.5),
                          size: 32,
                        ),
                      ),
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) return child;
                        return const Center(
                          child: SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),
              // Tekil Resim Silme Butonu (Kapatma / Çöp Kutusu İkonu)
              Positioned(
                top: 6,
                right: 6,
                child: GestureDetector(
                  onTap: () => widget.onImageDelete(image),
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Colors.black54,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.close_rounded,
                      color: Colors.white,
                      size: 14,
                    ),
                  ),
                ),
              ),
            ],
          ),

          // Dosya Adı Alt Başlığı
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              image.fileName ?? 'İsimsiz Görsel',
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: context.textTheme.labelMedium?.copyWith(
                fontWeight: FontWeight.w500,
                color: context.colors.onSurface.withValues(alpha: 0.8),
                fontSize: 11,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
