import 'package:flutter/material.dart';
import 'package:e_santiye/core/extensions/responsive_helper.dart';

class ImageCategorySelector extends StatelessWidget {
  final String selectedCategory;
  final Function(String) onChanged;

  const ImageCategorySelector({
    super.key,
    required this.selectedCategory,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final List<String> categories = [
      'Genel',
      'Hava Durumu',
      'Malzeme',
      'Personel',
      'İş Makineleri',
      'Diğer',
    ];

    // selectedCategory listede yoksa ilk elemanı varsayılan yap
    final String initialVal = categories.contains(selectedCategory)
        ? selectedCategory
        : categories.first;

    return DropdownButtonFormField<String>(
      initialValue: initialVal,
      decoration: _inputDecoration(context, label: 'Kategori'),
      items: categories
          .map(
            (cat) => DropdownMenuItem(value: cat, child: Text(cat)),
          )
          .toList(),
      onChanged: (val) {
        if (val != null) onChanged(val);
      },
    );
  }

  InputDecoration _inputDecoration(
    BuildContext context, {
    required String label,
  }) {
    return InputDecoration(
      labelText: label,
      prefixIcon: const Icon(Icons.category_outlined),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(context.radiusM),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(context.radiusM),
        borderSide: BorderSide(
          color: context.colors.outlineVariant.withValues(alpha: 0.5),
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(context.radiusM),
        borderSide: BorderSide(color: context.colors.primary, width: 2),
      ),
    );
  }
}
