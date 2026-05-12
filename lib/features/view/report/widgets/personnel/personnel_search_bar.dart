import 'package:flutter/material.dart';
import 'package:e_santiye/core/extensions/responsive_helper.dart';

/// [PersonnelSearchBar] - Personel listesi içinde arama ve toplu aktarım işlemlerini yönetir.
class PersonnelSearchBar extends StatelessWidget {
  final TextEditingController controller;
  final String searchQuery;
  final Function(String) onSearchChanged;
  final VoidCallback? onTransferSelected;
  final int selectedCount;

  const PersonnelSearchBar({
    super.key,
    required this.controller,
    required this.searchQuery,
    required this.onSearchChanged,
    required this.onTransferSelected,
    required this.selectedCount,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: controller,
                onChanged: onSearchChanged,
                decoration: InputDecoration(
                  hintText: 'Personel Adı veya Görev ile ara...',
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: searchQuery.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear_rounded),
                          onPressed: () {
                            controller.clear();
                            onSearchChanged('');
                          },
                        )
                      : null,
                  fillColor: context.colors.surface,
                  filled: true,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                ),
              ),
            ),
            if (!context.isMobile) ...[
              const SizedBox(width: 16),
              _buildTransferButton(context),
            ],
          ],
        ),
        if (context.isMobile) ...[
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: _buildTransferButton(context),
          ),
        ],
      ],
    );
  }

  Widget _buildTransferButton(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 400),
      child: ElevatedButton.icon(
        onPressed: onTransferSelected,
        icon: const Icon(Icons.send_rounded, size: 18),
        label: Text(
          'Seçilenleri Aktar ($selectedCount)',
          overflow: TextOverflow.ellipsis,
          maxLines: 1,
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: context.colors.primaryContainer.withValues(alpha: 0.3),
          foregroundColor: context.colors.primary,
          elevation: 0,
          minimumSize: const Size(120, 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(color: context.colors.primary.withValues(alpha: 0.5)),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        ),
      ),
    );
  }
}
