import 'dart:io';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:e_santiye/core/extensions/responsive_helper.dart';

class ReportImageUploadDialog extends StatefulWidget {
  final String? initialCategory;
  final Function(String category, String filePath) onSave;

  const ReportImageUploadDialog({
    super.key,
    this.initialCategory,
    required this.onSave,
  });

  static void show({
    required BuildContext context,
    String? initialCategory,
    required Function(String category, String filePath) onSave,
  }) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) => ReportImageUploadDialog(
        initialCategory: initialCategory,
        onSave: onSave,
      ),
    );
  }

  @override
  State<ReportImageUploadDialog> createState() =>
      _ReportImageUploadDialogState();
}

class _ReportImageUploadDialogState extends State<ReportImageUploadDialog> {
  late final TextEditingController _categoryController;
  final _formKey = GlobalKey<FormState>();
  String? _selectedImagePath;

  @override
  void initState() {
    super.initState();
    _categoryController = TextEditingController(text: widget.initialCategory);
  }

  @override
  void dispose() {
    _categoryController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    try {
      final XFile? image = await ImagePicker().pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
      );
      if (image != null) {
        setState(() {
          _selectedImagePath = image.path;
        });
      }
    } catch (e) {
      debugPrint('PICK_IMAGE_ERROR: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Görsele erişilirken bir hata oluştu. Lütfen galeri izinlerinizi kontrol edin.',
            ),
            backgroundColor: Colors.orange,
          ),
        );
      }
    }
  }

  void _handleSave() {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedImagePath == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Lütfen yüklenecek bir görsel seçin.'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }
    widget.onSave(_categoryController.text.trim(), _selectedImagePath!);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final primaryColor = context.colors.primary; // Uygulamanın turuncu rengi

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      backgroundColor: context.colors.surface,
      elevation: 8,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 400),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Üst Başlık ve Kapatma İkonu
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.cloud_upload_outlined,
                            color: primaryColor,
                            size: 28,
                          ),
                          const SizedBox(width: 10),
                          Text(
                            'Görsel Yükle',
                            style: context.textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: context.colors.onSurface,
                            ),
                          ),
                        ],
                      ),
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.close),
                        iconSize: 20,
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                        splashRadius: 20,
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Kategori Adı Etiketi ve TextField
                  Text(
                    'Kategori Adı',
                    style: context.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: context.colors.onSurface.withValues(alpha: 0.8),
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: _categoryController,
                    decoration: InputDecoration(
                      hintText: 'Örn: Kaba İnşaat, İnce İşçilik...',
                      hintStyle: context.textTheme.bodyMedium?.copyWith(
                        color: context.colors.onSurface.withValues(alpha: 0.4),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                          color: context.colors.outlineVariant.withValues(
                            alpha: 0.8,
                          ),
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                          color: context.colors.outlineVariant.withValues(
                            alpha: 0.6,
                          ),
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: primaryColor, width: 2),
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Kategori adı boş bırakılamaz';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 20),

                  // Görsel Seçimi Etiketi ve Tıklama Alanı
                  Text(
                    'Görsel Seçimi',
                    style: context.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: context.colors.onSurface.withValues(alpha: 0.8),
                    ),
                  ),
                  const SizedBox(height: 8),

                  GestureDetector(
                    onTap: _pickImage,
                    child: Container(
                      height: 180,
                      decoration: BoxDecoration(
                        color: _selectedImagePath != null
                            ? null
                            : primaryColor.withValues(alpha: 0.04),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: CustomPaint(
                          painter: DashedBorderPainter(
                            color: _selectedImagePath != null
                                ? Colors.transparent
                                : primaryColor.withValues(alpha: 0.3),
                            strokeWidth: 1.5,
                            gap: 6.0,
                          ),
                          child: _selectedImagePath != null
                              ? Stack(
                                  fit: StackFit.expand,
                                  children: [
                                    Image.file(
                                      File(_selectedImagePath!),
                                      fit: BoxFit.cover,
                                    ),
                                    Container(
                                      color: Colors.black26,
                                      child: const Center(
                                        child: CircleAvatar(
                                          backgroundColor: Colors.white70,
                                          child: Icon(
                                            Icons.change_circle_outlined,
                                            color: Colors.black87,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                )
                              : Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.all(12),
                                      decoration: BoxDecoration(
                                        color: primaryColor.withValues(
                                          alpha: 0.08,
                                        ),
                                        shape: BoxShape.circle,
                                      ),
                                      child: Icon(
                                        Icons.cloud_upload_outlined,
                                        color: primaryColor,
                                        size: 28,
                                      ),
                                    ),
                                    const SizedBox(height: 12),
                                    Text(
                                      'Görsel seçmek için tıklayın',
                                      style: context.textTheme.bodyMedium
                                          ?.copyWith(
                                            fontWeight: FontWeight.w600,
                                            color: context.colors.onSurface,
                                          ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      'Sadece JPG, PNG, JPEG formatları',
                                      style: context.textTheme.bodySmall
                                          ?.copyWith(
                                            color: context.colors.onSurface
                                                .withValues(alpha: 0.4),
                                          ),
                                    ),
                                  ],
                                ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),

                  // Yükle ve Kaydet Butonu
                  ElevatedButton(
                    onPressed: _handleSave,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryColor,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      'Yükle ve Kaydet',
                      style: context.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class DashedBorderPainter extends CustomPainter {
  final Color color;
  final double strokeWidth;
  final double gap;

  DashedBorderPainter({
    this.color = Colors.grey,
    this.strokeWidth = 1.0,
    this.gap = 5.0,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    final Path path = Path();
    path.addRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(0, 0, size.width, size.height),
        const Radius.circular(16),
      ),
    );

    final Path dashedPath = Path();
    double distance = 0.0;
    for (PathMetric measurePath in path.computeMetrics()) {
      while (distance < measurePath.length) {
        dashedPath.addPath(
          measurePath.extractPath(distance, distance + gap),
          Offset.zero,
        );
        distance += gap * 2;
      }
    }
    canvas.drawPath(dashedPath, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
