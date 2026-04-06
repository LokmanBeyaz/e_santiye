import 'package:flutter/material.dart';
import 'package:e_santiye/core/models/report/report_image_model.dart';
import 'report_shared_widgets.dart';
import 'report_image_card.dart';

class ReportImageTable extends StatelessWidget {
  final List<ReportImageModel>? items;
  final Function(int index)? onDelete;
  final Function(int index, ReportImageModel model)? onEdit;

  const ReportImageTable({super.key, this.items, this.onDelete, this.onEdit});

  /// Verileri kategorilerine göre gruplar.
  Map<String, List<MapEntry<int, ReportImageModel>>> _groupByCategory() {
    final Map<String, List<MapEntry<int, ReportImageModel>>> groups = {};
    if (items == null) return groups;

    for (int i = 0; i < items!.length; i++) {
      final item = items![i];
      final cat = item.category ?? 'Genel';
      if (!groups.containsKey(cat)) {
        groups[cat] = [];
      }
      groups[cat]!.add(MapEntry(i, item));
    }
    return groups;
  }

  @override
  Widget build(BuildContext context) {
    final groupedItems = _groupByCategory();

    if (groupedItems.isEmpty) {
      return const ReportEmptyState(message: 'Henüz görsel eklenmedi.');
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: groupedItems.entries
          .map(
            (group) => _CategorySection(
              category: group.key,
              entries: group.value,
              onDelete: onDelete,
              onEdit: onEdit,
            ),
          )
          .toList(),
    );
  }
}

class _CategorySection extends StatelessWidget {
  final String category;
  final List<MapEntry<int, ReportImageModel>> entries;
  final Function(int index)? onDelete;
  final Function(int index, ReportImageModel model)? onEdit;

  const _CategorySection({
    required this.category,
    required this.entries,
    this.onDelete,
    this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Kategori Başlığı
        Padding(
          padding: const EdgeInsets.only(top: 16, bottom: 12),
          child: Row(
            children: [
              Container(
                width: 4,
                height: 16,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primary,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                category.toUpperCase(),
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.1,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
            ],
          ),
        ),

        // Görsel Listesi (Yatay Kaydırmalı - Tek Satır)
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          child: Row(
            children: entries
                .map(
                  (entry) => Padding(
                    padding: const EdgeInsets.only(right: 12),
                    child: ImageGroupCard(
                      model: entry.value,
                      index: entry.key,
                      onDelete: onDelete,
                      onEdit: onEdit,
                    ),
                  ),
                )
                .toList(),
          ),
        ),
        const SizedBox(height: 8),
        Divider(
          color: Theme.of(
            context,
          ).colorScheme.onSurface.withValues(alpha: 0.05),
        ),
      ],
    );
  }
}
