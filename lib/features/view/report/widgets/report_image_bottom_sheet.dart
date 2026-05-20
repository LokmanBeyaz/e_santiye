import 'package:e_santiye/core/utils/ui_helpers.dart';
import 'package:e_santiye/features/view/report/widgets/image/image_action_buttons.dart';
import 'package:e_santiye/features/view/report/widgets/image/image_category_selector.dart';
import 'package:e_santiye/features/view/report/widgets/image/image_selection_area.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:e_santiye/core/extensions/responsive_helper.dart';
import 'package:e_santiye/core/models/report/report_image_model.dart';
import 'package:e_santiye/features/view/report/widgets/report_image_elements.dart';
import 'dart:io';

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
    _selectedCategory = widget.initialModel?.kategori ?? 'Genel';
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
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      behavior: HitTestBehavior.opaque,
      child: Container(
        decoration: BoxDecoration(
          color: context.colors.surface,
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
            ImageCategorySelector(
              selectedCategory: _selectedCategory,
              onChanged: (val) => setState(() => _selectedCategory = val),
            ),
            const SizedBox(height: 20),
            ImageSelectionArea(
              selectedImages: _selectedImages,
              onPickImages: _pickImages,
              onDelete: (index) => setState(() => _selectedImages.removeAt(index)),
              onSetCover: _setAsCover,
            ),
            const SizedBox(height: 20),
            _buildDescriptionField(context),
            const SizedBox(height: 32),
            ImageActionButtons(
              isEdit: widget.initialModel != null,
              hasImages: _selectedImages.isNotEmpty,
              onCancel: () => Navigator.pop(context),
              onSave: _handleSave,
            ),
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
          color: context.colors.outlineVariant,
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
      decoration: InputDecoration(
        labelText: 'Açıklama',
        hintText: 'Görsel açıklaması giriniz...',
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
      ),
    );
  }

  void _handleSave() {
    widget.onSave(
      ReportImageModel(
        fileKategori: _selectedCategory,
        localPaths: _selectedImages,
        fileName: _descriptionController.text.isNotEmpty
            ? _descriptionController.text
            : 'Görsel',
      ),
    );
    Navigator.pop(context);
  }
}
