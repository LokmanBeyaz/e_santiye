import 'dart:io';
import 'package:e_santiye/core/utils/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:e_santiye/core/extensions/responsive_helper.dart';
import 'package:e_santiye/core/models/report/report_image_model.dart';
import 'package:e_santiye/features/view/report/widgets/report_image_elements.dart';

/// [ReportImageBottomSheet] - Görsel ekleme ve düzenleme işlemlerini yöneten bileşen.
class ReportImageBottomSheet extends StatefulWidget {
  final ReportImageModel? initialModel;
  final Function(ReportImageModel model) onSave;

  const ReportImageBottomSheet({
    super.key,
    this.initialModel,
    required this.onSave,
  });

  static void show({
    required BuildContext context,
    ReportImageModel? initialModel,
    required Function(ReportImageModel model) onSave,
  }) {
    UiHelpers.showFadeBottomSheet(
      context: context,
      child: ReportImageBottomSheet(initialModel: initialModel, onSave: onSave),
    );
  }

  @override
  State<ReportImageBottomSheet> createState() => _ReportImageBottomSheetState();
}

class _ReportImageBottomSheetState extends State<ReportImageBottomSheet> {
  late String _selectedCategory;
  late List<String> _selectedImages;
  late TextEditingController _descriptionController;

  @override
  void initState() {
    super.initState();
    _selectedCategory = widget.initialModel?.kategori ?? 'A';
    _selectedImages = List.from(widget.initialModel?.gorselUrlleri ?? []);
    _descriptionController = TextEditingController(
      text: widget.initialModel?.aciklama,
    );
  }

  @override
  void dispose() {
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      behavior: HitTestBehavior.opaque,
      child: Container(
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        ),
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom + 24,
          left: 20,
          right: 20,
          top: 12,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildDragHandle(context),
            const SizedBox(height: 16),
            _buildHeader(context),
            const SizedBox(height: 24),
            _buildCategoryDropdown(context),
            const SizedBox(height: 20),
            _buildImageSelectionArea(context),
            const SizedBox(height: 20),
            _buildDescriptionField(context),
            const SizedBox(height: 32),
            _buildActionButtons(context),
          ],
        ),
      ),
    );
  }

  Widget _buildDragHandle(BuildContext context) {
    return Center(
      child: Container(
        width: 40,
        height: 4,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.outlineVariant,
          borderRadius: BorderRadius.circular(context.radiusM),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          widget.initialModel != null ? 'Görseli Düzenle' : 'Görsel Ekle',
          style: context.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        if (_selectedImages.isNotEmpty)
          SelectionCounter(count: _selectedImages.length),
      ],
    );
  }

  Widget _buildCategoryDropdown(BuildContext context) {
    return DropdownButtonFormField<String>(
      value: _selectedCategory,
      decoration: _inputDecoration(context, label: 'Kategori'),
      items: ['A', 'B', 'C']
          .map(
            (cat) => DropdownMenuItem(value: cat, child: Text('Kategori $cat')),
          )
          .toList(),
      onChanged: (val) => setState(() => _selectedCategory = val!),
    );
  }

  Widget _buildImageSelectionArea(BuildContext context) {
    final theme = Theme.of(context).colorScheme;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 100,
          child: ImagePickerButton(
            icon: Icons.add_a_photo_outlined,
            label: 'Seç',
            color: theme.primary,
            onTap: _pickImages,
          ),
        ),
        const SizedBox(width: 12),
        if (_selectedImages.isNotEmpty)
          Expanded(
            child: SizedBox(
              height: 120,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: _selectedImages.length,
                itemBuilder: (context, index) => ImagePreviewItem(
                  file: File(_selectedImages[index]),
                  isCover: index == 0,
                  onDelete: () =>
                      setState(() => _selectedImages.removeAt(index)),
                  onSetCover: () => _setAsCover(index),
                ),
              ),
            ),
          ),
      ],
    );
  }

  Future<void> _pickImages() async {
    if (Platform.isAndroid || (await Permission.photos.request().isGranted)) {
      final List<XFile> images = await ImagePicker().pickMultiImage();
      if (images.isNotEmpty) {
        setState(() => _selectedImages.addAll(images.map((f) => f.path)));
      }
    }
  }

  void _setAsCover(int index) {
    if (index == 0) return;
    setState(() {
      final item = _selectedImages.removeAt(index);
      _selectedImages.insert(0, item);
    });
  }

  Widget _buildDescriptionField(BuildContext context) {
    return TextField(
      controller: _descriptionController,
      maxLines: 4,
      minLines: 2,
      decoration: _inputDecoration(
        context,
        label: 'Açıklama',
        hint: 'Görsel açıklaması giriniz...',
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('İPTAL'),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: ElevatedButton(
            onPressed: _selectedImages.isEmpty
                ? null
                : () {
                    widget.onSave(
                      ReportImageModel(
                        kategori: _selectedCategory,
                        gorselUrlleri: _selectedImages,
                        aciklama: _descriptionController.text,
                      ),
                    );
                    Navigator.pop(context);
                  },
            style: ElevatedButton.styleFrom(
              backgroundColor: context.colors.primary,
              foregroundColor: context.colors.onPrimary,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(context.radiusM),
              ),
            ),
            child: Text(
              widget.initialModel != null ? 'KAYDET' : 'GÖRSELİ EKLE',
            ),
          ),
        ),
      ],
    );
  }

  InputDecoration _inputDecoration(
    BuildContext context, {
    required String label,
    String? hint,
  }) {
    return InputDecoration(
      labelText: label,
      hintText: hint,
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
