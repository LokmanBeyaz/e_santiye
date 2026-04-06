import 'package:e_santiye/core/models/report/equipment_model.dart';
import 'dart:io';
import 'package:e_santiye/core/models/report/personnel_model.dart';
import 'package:e_santiye/core/models/report/subcontractor_model.dart';
import 'package:e_santiye/core/models/report/work_model.dart';
import 'package:flutter/material.dart';
import 'package:e_santiye/core/models/report/report_image_model.dart';
import 'package:e_santiye/core/models/user_model.dart';
import 'package:e_santiye/features/view_model/report/daily_report_view_model.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';

// New Atomic Widgets
import 'package:e_santiye/features/view/report/widgets/weather_section.dart';
import 'package:e_santiye/features/view/report/widgets/report_section_card.dart';
import 'package:e_santiye/features/view/report/widgets/personnel_table.dart';
import 'package:e_santiye/features/view/report/widgets/subcontractor_table.dart';
import 'package:e_santiye/features/view/report/widgets/equipment_table.dart';
import 'package:e_santiye/features/view/report/widgets/works_table.dart';
import 'package:e_santiye/features/view/report/widgets/report_image_table.dart';
import 'package:e_santiye/features/view/report/widgets/report_submit_button.dart';
import 'package:e_santiye/features/view/report/widgets/data_selection_bottom_sheet.dart';
import 'package:e_santiye/features/view/report/widgets/report_shared_widgets.dart';

class DailyReportView extends StatefulWidget {
  final UserModel user;
  final String projectId;
  final String projectName;

  const DailyReportView({
    super.key,
    required this.user,
    required this.projectId,
    required this.projectName,
  });

  @override
  State<DailyReportView> createState() => _DailyReportViewState();
}

class _DailyReportViewState extends State<DailyReportView> {
  late final DailyReportViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = DailyReportViewModel(
      username: widget.user.username ?? '',
      projectId: widget.projectId,
      projectName: widget.projectName,
    );

    // Geçiş animasyonunu bozmamak için ilk frame'den sonra veriyi çek.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _viewModel.fetchReport();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(context),
      body: ListenableBuilder(
        listenable: _viewModel,
        builder: (context, _) {
          if (_viewModel.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          final report = _viewModel.report;
          if (report == null) return _buildEmptyReportState(context);

          return SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ReportSectionCard(
                    title: 'Hava Durumu',
                    isScrollable: false,
                    onAddPressed: _viewModel.setWeather,
                    content: WeatherSection(weather: report.weather),
                  ),

                  ReportSectionCard(
                    title: 'Çalışan Personeller',
                    onAddPressed: () => _showPersonnelSelection(context),
                    tableHeader: const ReportTableHeader(
                      labels: ['AD', 'SOYAD', 'MESLEK', 'GÖREV ALANI', ''],
                      flexValues: [1, 1, 2, 1],
                    ),
                    content: PersonnelTable(
                      items: report.personnel,
                      onDelete: _viewModel.removePersonnel,
                    ),
                  ),

                  ReportSectionCard(
                    title: 'Taşeron Personeller',
                    onAddPressed: () => _showSubcontractorSelection(context),
                    tableHeader: const ReportTableHeader(
                      labels: ['TAŞERON ADI', 'AD SOYAD', 'GÖREV', ''],
                      flexValues: [2, 2, 1],
                    ),
                    content: SubcontractorTable(
                      items: report.subcontractors,
                      onDelete: _viewModel.removeSubcontractor,
                    ),
                  ),

                  ReportSectionCard(
                    title: 'İş Makinesi Çalışması',
                    onAddPressed: () => _showEquipmentSelection(context),
                    tableHeader: const ReportTableHeader(
                      labels: ['PLAKA', 'TİPİ', 'SÜRE/SAAT', 'TARİH', ''],
                      flexValues: [2, 2, 1, 1],
                    ),
                    content: EquipmentTable(
                      items: report.equipment,
                      onDelete: _viewModel.removeEquipment,
                    ),
                  ),

                  ReportSectionCard(
                    title: 'Yapılan İşler',
                    onAddPressed: () => _showWorkSelection(context),
                    tableHeader: const ReportTableHeader(
                      labels: [
                        'TARİH',
                        'MAHAL TANIM',
                        'AKTİVİTE KODU',
                        'AKTİVİTE TANIMI',
                        'BİRİM',
                        'METRAJ',
                        'GİRİŞ YAPAN',
                        '',
                      ],
                      flexValues: [3, 3, 3, 5, 2, 2, 3],
                    ),
                    content: WorksTable(
                      items: report.works,
                      onDelete: _viewModel.removeWork,
                    ),
                  ),

                  ReportSectionCard(
                    title: 'Görseller',
                    isScrollable:
                        true, // Sabit 300px yükseklik ve dikey scroll için aktif edildi
                    width: 0, // Responsive yapı için kısıtlamayı kaldır
                    onAddPressed: () => _showAddImageBottomSheet(context),
                    content: ReportImageTable(
                      items: report.images,
                      onDelete: _viewModel.removeImage,
                      onEdit: (index, model) => _showAddImageBottomSheet(
                        context,
                        initialModel: model,
                        index: index,
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),
                  ReportSubmitButton(
                    onPressed: () => _handleOnSubmit(context),
                    isLoading: _viewModel.isLoading,
                  ),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      title: ListenableBuilder(
        listenable: _viewModel,
        builder: (context, _) => Text(
          _viewModel.projectName,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
      ),
      centerTitle: true,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios_new_rounded),
        onPressed: () => Navigator.pop(context),
      ),
    );
  }

  Widget _buildEmptyReportState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.insert_chart_outlined_rounded,
            size: 64,
            color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.2),
          ),
          const SizedBox(height: 16),
          const Text('Rapor verisi bulunamadı.'),
        ],
      ),
    );
  }

  void _handleOnSubmit(BuildContext context) async {
    final success = await _viewModel.sendReport();
    if (success && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Rapor başarıyla gönderildi!'),
          backgroundColor: Colors.green,
        ),
      );
      Navigator.pop(context);
    }
  }

  // --- Selection Dialog Helpers ---

  void _showPersonnelSelection(BuildContext context) async {
    final List<PersonnelModel>? selected =
        await DataSelectionBottomSheet.show<PersonnelModel>(
          context: context,
          title: 'Personel Seçimi',
          items: _viewModel.personnelPool,
          initialSelectedItems: _viewModel.report?.personnel,
          headers: const ['', 'AD', 'SOYAD', 'MESLEK', 'GÖREV ALANI'],
          flexValues: const [0, 1, 1, 2, 2],
          searchMatcher: (item, query) {
            final q = query.toLowerCase();
            return (item.name?.toLowerCase().contains(q) ?? false) ||
                (item.surname?.toLowerCase().contains(q) ?? false) ||
                (item.job?.toLowerCase().contains(q) ?? false) ||
                (item.area?.toLowerCase().contains(q) ?? false);
          },
          rowChildrenBuilder: (item) => [
            Expanded(
              flex: 1,
              child: Text(
                item.name ?? '',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(width: 24),
            Expanded(
              flex: 1,
              child: Text(
                item.surname ?? '',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(width: 24),
            Expanded(
              flex: 2,
              child: Text(
                item.job ?? '',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(width: 24),
            Expanded(
              flex: 2,
              child: Text(
                item.area ?? '',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        );
    if (selected != null) _viewModel.addAllPersonnel(selected);
  }

  void _showSubcontractorSelection(BuildContext context) async {
    final List<SubcontractorModel>? selected =
        await DataSelectionBottomSheet.show<SubcontractorModel>(
          context: context,
          title: 'Taşeron Seçimi',
          items: _viewModel.subcontractorPool,
          initialSelectedItems: _viewModel.report?.subcontractors,
          headers: const ['', 'TAŞERON ADI', 'AD SOYAD', 'GÖREV'],
          flexValues: const [0, 2, 2, 2],
          searchMatcher: (item, query) {
            final q = query.toLowerCase();
            return (item.company?.toLowerCase().contains(q) ?? false) ||
                (item.name?.toLowerCase().contains(q) ?? false) ||
                (item.role?.toLowerCase().contains(q) ?? false);
          },
          rowChildrenBuilder: (item) => [
            Expanded(
              flex: 2,
              child: Text(
                item.company ?? '',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(width: 24),
            Expanded(
              flex: 2,
              child: Text(
                item.name ?? '',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(width: 24),
            Expanded(
              flex: 2,
              child: Text(
                item.role ?? '',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        );
    if (selected != null) _viewModel.addAllSubcontractors(selected);
  }

  void _showEquipmentSelection(BuildContext context) async {
    final List<EquipmentModel>? selected =
        await DataSelectionBottomSheet.show<EquipmentModel>(
          context: context,
          title: 'Ekipman Seçimi',
          items: _viewModel.equipmentPool,
          initialSelectedItems: _viewModel.report?.equipment,
          headers: const ['', 'PLAKA', 'TİPİ', 'SÜRE/SAAT', 'TARİH'],
          flexValues: const [0, 2, 2, 1, 1],
          searchMatcher: (item, query) {
            final q = query.toLowerCase();
            return (item.plate?.toLowerCase().contains(q) ?? false) ||
                (item.type?.toLowerCase().contains(q) ?? false) ||
                (item.duration?.toLowerCase().contains(q) ?? false) ||
                (item.date?.toLowerCase().contains(q) ?? false);
          },
          rowChildrenBuilder: (item) => [
            Expanded(
              flex: 2,
              child: Text(
                item.plate ?? '',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(width: 24),
            Expanded(
              flex: 2,
              child: Text(
                item.type ?? '',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(width: 24),
            Expanded(
              flex: 1,
              child: Text(
                item.duration ?? '',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(width: 24),
            Expanded(
              flex: 1,
              child: Text(
                item.date ?? '',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        );
    if (selected != null) _viewModel.addAllEquipment(selected);
  }

  void _showWorkSelection(BuildContext context) async {
    final List<WorkModel>? selected =
        await DataSelectionBottomSheet.show<WorkModel>(
          context: context,
          width: 1100, // İş tablosu çok sütunlu olduğu için genişletildi
          title: 'İş Seçimi',
          items: _viewModel.workPool,
          initialSelectedItems: _viewModel.report?.works,
          headers: const [
            '',
            'TARİH',
            'MAHAL TANIM',
            'AKTİVİTE KODU',
            'AKTİVİTE TANIMI',
            'BİRİM',
            'METRAJ',
            'GİRİŞ YAPAN',
          ],
          flexValues: const [0, 3, 3, 3, 5, 2, 2, 3],
          searchMatcher: (item, query) {
            final q = query.toLowerCase();
            return (item.code?.toLowerCase().contains(q) ?? false) ||
                (item.description?.toLowerCase().contains(q) ?? false) ||
                (item.location?.toLowerCase().contains(q) ?? false) ||
                (item.user?.toLowerCase().contains(q) ?? false);
          },
          rowChildrenBuilder: (item) => [
            Expanded(
              flex: 3,
              child: Text(
                item.date ?? '',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 11),
              ),
            ),
            const SizedBox(width: 24),
            Expanded(
              flex: 3,
              child: Text(
                item.location ?? '',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 11),
              ),
            ),
            const SizedBox(width: 24),
            Expanded(
              flex: 3,
              child: Text(
                item.code ?? '',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 11,
                ),
              ),
            ),
            const SizedBox(width: 24),
            Expanded(
              flex: 5,
              child: Text(
                item.description ?? '',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 11),
              ),
            ),
            const SizedBox(width: 24),
            Expanded(
              flex: 2,
              child: Text(
                item.unit ?? '',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 11),
              ),
            ),
            const SizedBox(width: 24),
            Expanded(
              flex: 2,
              child: Text(
                item.quantity ?? '',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 11),
              ),
            ),
            const SizedBox(width: 24),
            Expanded(
              flex: 3,
              child: Text(
                item.user ?? '',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 11),
              ),
            ),
          ],
        );
    if (selected != null) _viewModel.addAllWorks(selected);
  }

  void _showAddImageBottomSheet(
    BuildContext context, {
    ReportImageModel? initialModel,
    int? index,
  }) {
    String selectedCategory = initialModel?.category ?? 'A';
    final descriptionController = TextEditingController(
      text: initialModel?.description,
    );
    List<String> selectedImages = List.from(initialModel?.imageUrls ?? []);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => StatefulBuilder(
        builder: (context, setModalState) => GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          behavior: HitTestBehavior.opaque,
          child: Container(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom,
            ),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surface,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(20),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        initialModel != null
                            ? 'Görseli Düzenle'
                            : 'Görsel Ekle',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      if (selectedImages.isNotEmpty)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: Theme.of(
                              context,
                            ).colorScheme.primaryContainer,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            '${selectedImages.length} Görsel Seçildi',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: Theme.of(
                                context,
                              ).colorScheme.onPrimaryContainer,
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Kategori Seçimi
                  DropdownButtonFormField<String>(
                    value: selectedCategory,
                    decoration: InputDecoration(
                      labelText: 'Kategori',
                      filled: true,
                      fillColor: Theme.of(
                        context,
                      ).colorScheme.surfaceVariant.withValues(alpha: 0.3),
                      border: const OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: const BorderRadius.all(
                          Radius.circular(10),
                        ),
                        borderSide: BorderSide(
                          color: Theme.of(
                            context,
                          ).colorScheme.outline.withValues(alpha: 0.5),
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                        borderSide: BorderSide(
                          color: Theme.of(context).colorScheme.primary,
                          width: 2,
                        ),
                      ),
                    ),
                    items: ['A', 'B', 'C']
                        .map(
                          (cat) => DropdownMenuItem(
                            value: cat,
                            child: Text('Kategori $cat'),
                          ),
                        )
                        .toList(),
                    onChanged: (val) {
                      setModalState(() => selectedCategory = val!);
                    },
                  ),
                  const SizedBox(height: 20),

                  // Görsel Seçme Alanı (Yatay Yerleşim: Buton Solda, Önizlemeler Sağda)
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Görsel Seçme Butonu (Square)
                      // Görsel Seçme Butonu (Square)
                      StatefulBuilder(
                        builder: (context, setButtonState) {
                          return GestureDetector(
                            onTap: () async {
                              try {
                                // 1. Android 13+ (SDK 33) için ImagePicker direkt Photo Picker açar.
                                // Manuel izin talebi galeriyi 2 kez açtırdığı için Android'de direkt pick'e geçiyoruz.
                                bool statusGranted = false;
                                if (Platform.isAndroid) {
                                  statusGranted = true;
                                } else {
                                  final status = await Permission.photos
                                      .request();
                                  statusGranted =
                                      status.isGranted || status.isLimited;
                                }

                                if (statusGranted) {
                                  final ImagePicker picker = ImagePicker();
                                  final List<XFile> images = await picker
                                      .pickMultiImage();

                                  if (images.isNotEmpty) {
                                    setModalState(() {
                                      selectedImages = List.from(selectedImages)
                                        ..addAll(
                                          images.map((file) => file.path),
                                        );
                                    });
                                  }
                                } else {
                                  if (context.mounted) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text(
                                          'Galeri izni reddedildi.',
                                        ),
                                      ),
                                    );
                                  }
                                }
                              } catch (e) {
                                debugPrint('Görsel seçme hatası: $e');
                              }
                            },
                            child: Container(
                              height: 100,
                              width: 100,
                              decoration: BoxDecoration(
                                color: Theme.of(
                                  context,
                                ).colorScheme.surfaceVariant,
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.primary.withValues(alpha: 0.2),
                                  width: 2,
                                ),
                              ),
                              child: const Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.add_a_photo_outlined, size: 32),
                                  SizedBox(height: 4),
                                  // ignore: use_raw_strings
                                  Text(
                                    'Görsel Seç',
                                    style: TextStyle(fontSize: 10),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                      const SizedBox(width: 12),

                      // Seçilen Görseller (Sağa Doğru Kaydırılabilir - Daha Stabil Yapı)
                      if (selectedImages.isNotEmpty)
                        Expanded(
                          child: SizedBox(
                            height: 100,
                            child: SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Row(
                                children: List.generate(
                                  selectedImages.length,
                                  (index) => Padding(
                                    padding: const EdgeInsets.only(right: 8.0),
                                    child: Stack(
                                      children: [
                                        ClipRRect(
                                          borderRadius: BorderRadius.circular(
                                            10,
                                          ),
                                          child:
                                              selectedImages[index].startsWith(
                                                'http',
                                              )
                                              ? Image.network(
                                                  selectedImages[index],
                                                  width: 100,
                                                  height: 100,
                                                  fit: BoxFit.cover,
                                                )
                                              : Image.file(
                                                  File(selectedImages[index]),
                                                  width: 100,
                                                  height: 100,
                                                  fit: BoxFit.cover,
                                                  errorBuilder:
                                                      (
                                                        context,
                                                        error,
                                                        stackTrace,
                                                      ) => Container(
                                                        width: 100,
                                                        height: 100,
                                                        color: Colors.grey[300],
                                                        child: const Icon(
                                                          Icons.broken_image,
                                                          color: Colors.red,
                                                        ),
                                                      ),
                                                ),
                                        ),
                                        if (index == 0)
                                          Positioned(
                                            top: 4,
                                            left: 4,
                                            child: Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    horizontal: 4,
                                                    vertical: 2,
                                                  ),
                                              decoration: BoxDecoration(
                                                color: Colors.black54,
                                                borderRadius:
                                                    BorderRadius.circular(2),
                                              ),
                                              child: const Text(
                                                'KAPAK',
                                                style: TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 8,
                                                ),
                                              ),
                                            ),
                                          ),
                                        Positioned(
                                          top: 0,
                                          right: 0,
                                          child: GestureDetector(
                                            onTap: () {
                                              setModalState(() {
                                                selectedImages = List.from(
                                                  selectedImages,
                                                )..removeAt(index);
                                              });
                                            },
                                            child: Container(
                                              padding: const EdgeInsets.all(2),
                                              decoration: const BoxDecoration(
                                                color: Colors.red,
                                                shape: BoxShape.circle,
                                              ),
                                              child: const Icon(
                                                Icons.close,
                                                size: 12,
                                                color: Colors.white,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Açıklama Metin Alanı (Keskin Köşeler ve Kaydırılabilir)
                  TextField(
                    controller: descriptionController,
                    maxLines: 6,
                    minLines: 2,
                    keyboardType: TextInputType.multiline,
                    decoration: InputDecoration(
                      labelText: 'Açıklama',
                      hintText: 'Görsel açıklaması giriniz...',
                      filled: true,
                      fillColor: Theme.of(
                        context,
                      ).colorScheme.surfaceVariant.withValues(alpha: 0.3),
                      border: const OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: const BorderRadius.all(
                          Radius.circular(10),
                        ),
                        borderSide: BorderSide(
                          color: Theme.of(
                            context,
                          ).colorScheme.outline.withValues(alpha: 0.5),
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: const BorderRadius.all(
                          Radius.circular(10),
                        ),
                        borderSide: BorderSide(
                          color: Theme.of(context).colorScheme.primary,
                          width: 2,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Kaydet Butonu
                  ElevatedButton(
                    onPressed: selectedImages.isEmpty
                        ? null
                        : () {
                            final newModel = ReportImageModel(
                              category: selectedCategory,
                              imageUrls: selectedImages,
                              description: descriptionController.text,
                              date:
                                  initialModel?.date ??
                                  '${DateTime.now().day}.${DateTime.now().month}.${DateTime.now().year}',
                            );

                            if (initialModel != null && index != null) {
                              _viewModel.updateImage(index, newModel);
                            } else {
                              _viewModel.addImage(newModel);
                            }
                            Navigator.pop(context);
                          },
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: Text(
                      initialModel != null
                          ? 'Değişiklikleri Kaydet'
                          : 'Görseli Ekle',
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
