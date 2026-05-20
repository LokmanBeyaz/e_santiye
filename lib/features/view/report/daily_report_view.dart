import 'package:flutter/material.dart';
import 'package:e_santiye/core/models/project_model.dart';
import 'package:e_santiye/core/models/user_model.dart';
import 'package:e_santiye/core/models/report/daily_report_model.dart';
import 'package:e_santiye/features/view_model/report/daily_report_view_model.dart';
import 'package:e_santiye/core/extensions/responsive_helper.dart';
import 'package:e_santiye/core/widgets/master_toast.dart';

// Modüler Bileşenler (Organisms)
import 'package:e_santiye/features/view/report/widgets/report_shared_widgets.dart';
import 'package:e_santiye/features/view/report/widgets/weather_section.dart';
import 'package:e_santiye/features/view/report/widgets/weather_bottom_sheet.dart';
import 'package:e_santiye/features/view/report/widgets/report_section_card.dart';
import 'package:e_santiye/features/view/report/widgets/report_image_table.dart';
import 'package:e_santiye/features/view/report/widgets/report_image_upload_dialog.dart';
import 'package:e_santiye/features/view/report/widgets/report_personnel_section.dart';
import 'package:e_santiye/features/view/report/widgets/report_subcontractor_section.dart';
import 'package:e_santiye/features/view/report/widgets/report_equipment_section.dart';
import 'package:e_santiye/features/view/report/widgets/report_works_section.dart';
import 'package:e_santiye/core/models/report/report_image_model.dart';
import 'package:e_santiye/features/view/report/widgets/report_filter_section.dart';

/// [DailyReportView] - Günlük rapor giriş ekranı.
class DailyReportView extends StatefulWidget {
  final UserModel user;
  final int anaFirmaId;
  final ProjectModel project;

  const DailyReportView({
    super.key,
    required this.user,
    required this.anaFirmaId,
    required this.project,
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
      username: widget.user.kullaniciAdi ?? '',
      projectId: widget.project.projeId,
      anaFirmaId: widget.anaFirmaId,
      project: widget.project,
    );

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
          if (_viewModel.isLoading && _viewModel.report == null) {
            return _buildLoadingState(context);
          }

          final report = _viewModel.report;
          if (report == null) return _buildEmptyState(context);

          return SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: context.normalValue,
                vertical: context.lowValue,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ReportFilterSection(viewModel: _viewModel),
                  _buildCombinedWeatherSection(report),
                  ReportWorksSection(viewModel: _viewModel),
                  ReportPersonnelSection(viewModel: _viewModel),
                  ReportSubcontractorSection(viewModel: _viewModel),
                  ReportEquipmentSection(viewModel: _viewModel),
                  _buildImageSection(report),
                  context.verticalSpaceMedium,
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // --- UI Components ---

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    final theme = Theme.of(context);
    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      centerTitle: true,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios_new_rounded),
        onPressed: () => Navigator.pop(context),
      ),
      title: ListenableBuilder(
        listenable: _viewModel,
        builder: (context, _) => Text(
          _viewModel.projectName,
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
            color: theme.colorScheme.onSurface,
            fontSize: context.dynamicFontSize(20),
          ),
        ),
      ),
    );
  }

  Widget _buildCombinedWeatherSection(DailyReportModel report) {
    return ReportSectionCard(
      title: 'HAVA DURUMU',
      isLoading: _viewModel.isLoading,
      columnWidths: const [110, 280, 120, 300, 100],
      isScrollable: true,
      width: 800,
      tableHeader: const ReportTableHeader(
        labels: ['Tarih', 'Hava Durumu', 'Derece', 'Açıklama', 'İşlem'],
        columnWidths: [110, 280, 120, 300, 100],
      ),
      onAddPressed: () => _showWeatherBottomSheet(context),
      content: WeatherSection(
        manualItems: report.weather,
        apiItems: _viewModel.apiWeather,
        onDelete: _viewModel.removeWeather,
        onEdit: (index, model) =>
            _showWeatherBottomSheet(context, model: model, index: index),
      ),
    );
  }

  Widget _buildImageSection(DailyReportModel report) {
    return ReportSectionCard(
      title: 'Görseller',
      isLoading: _viewModel.isLoading,
      isScrollable: true,
      width: 800,
      onAddPressed: () => _showImageUploadDialog(context),
      content: ReportImageTable(
        items: _viewModel.apiImages,
        onImageDelete: (image) async {
          if (image.fileId == null) return;

          final confirm = await _showDeleteConfirmDialog(
            context,
            title: 'Görseli Sil',
            message:
                '${image.fileName ?? "Bu görseli"} kalıcı olarak silmek istediğinize emin misiniz?',
          );

          if (confirm == true) {
            if (!mounted) return;
            await _executeDeleteImage(context, image.fileId!);
          }
        },
        onCategoryDelete: (categoryName) async {
          final imagesInCat = _viewModel.apiImages
              .where((img) => (img.fileKategori ?? 'Genel') == categoryName)
              .toList();

          if (imagesInCat.isEmpty) return;

          final confirm = await _showDeleteConfirmDialog(
            context,
            title: 'Kategoriyi Sil',
            message:
                '$categoryName kategorisindeki tüm görselleri silmek istediğinize emin misiniz?',
          );

          if (confirm == true) {
            if (!mounted) return;
            await _executeDeleteCategory(context, imagesInCat);
          }
        },
        onAddImageToCategory: (categoryName) {
          _showImageUploadDialog(context, initialCategory: categoryName);
        },
      ),
    );
  }

  Future<bool?> _showDeleteConfirmDialog(
    BuildContext context, {
    required String title,
    required String message,
  }) {
    return showDialog<bool>(
      context: context,
      builder: (ctx) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.red.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.delete_forever_rounded,
                  color: Colors.red,
                  size: 40,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                message,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.grey, fontSize: 14),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(ctx, false),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        side: BorderSide(
                          color: context.colors.outline.withValues(alpha: 0.5),
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: Text(
                        'Vazgeç',
                        style: TextStyle(
                          color: context.colors.onSurfaceVariant,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => Navigator.pop(ctx, true),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: const Text(
                        'Sil',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _executeDeleteImage(BuildContext context, int fileId) async {
    BuildContext? loadingCtx;
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) {
        loadingCtx = ctx;
        return const Center(child: CircularProgressIndicator());
      },
    );

    final success = await _viewModel.deleteImageFromApi(
      fileId: fileId,
      start: _viewModel.startDate,
      end: _viewModel.endDate,
      projeGuid: _viewModel.project.projeGuid,
    );

    if (loadingCtx != null && loadingCtx!.mounted) {
      Navigator.of(loadingCtx!).pop();
    }

    await Future.delayed(const Duration(milliseconds: 100));

    if (context.mounted) {
      if (success) {
        MasterToast.show(
          context,
          message: 'Görsel başarıyla silindi.',
          isSuccess: true,
        );
      } else {
        MasterToast.show(
          context,
          message: 'Görsel silinirken hata oluştu!',
          isSuccess: false,
        );
      }
    }
  }

  Future<void> _executeDeleteCategory(
    BuildContext context,
    List<ReportImageModel> images,
  ) async {
    BuildContext? loadingCtx;
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) {
        loadingCtx = ctx;
        return const Center(child: CircularProgressIndicator());
      },
    );

    bool allSuccess = true;
    for (final img in images) {
      if (img.fileId != null) {
        final success = await _viewModel.deleteImageFromApi(
          fileId: img.fileId!,
          start: _viewModel.startDate,
          end: _viewModel.endDate,
          projeGuid: _viewModel.project.projeGuid,
        );
        if (!success) allSuccess = false;
      }
    }

    if (loadingCtx != null && loadingCtx!.mounted) {
      Navigator.of(loadingCtx!).pop();
    }

    await Future.delayed(const Duration(milliseconds: 100));

    if (context.mounted) {
      if (allSuccess) {
        MasterToast.show(
          context,
          message: 'Kategori ve tüm görseller silindi.',
          isSuccess: true,
        );
      } else {
        MasterToast.show(
          context,
          message: 'Bazı görseller silinirken hata oluştu!',
          isSuccess: false,
        );
      }
    }
  }

  Widget _buildEmptyState(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.domain_disabled_rounded,
            size: context.isMobile ? 80 : 120,
            color: theme.colorScheme.onSurface.withValues(alpha: 0.2),
          ),
          context.verticalSpaceNormal,
          Text(
            'Rapor verisi bulunamadı.',
            style: theme.textTheme.titleMedium?.copyWith(
              color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
              fontSize: context.dynamicFontSize(16),
            ),
          ),
        ],
      ),
    );
  }

  // --- Handlers ---

  void _showWeatherBottomSheet(
    BuildContext context, {
    dynamic model,
    int? index,
  }) {
    WeatherBottomSheet.show(
      context: context,
      initialModel: model,
      onSave: (newModel) {
        if (model != null && index != null) {
          _viewModel.updateWeather(index, newModel);
        } else {
          _viewModel.addWeather(newModel);
        }
      },
    );
  }

  void _showImageUploadDialog(BuildContext context, {String? initialCategory}) {
    ReportImageUploadDialog.show(
      context: context,
      initialCategory: initialCategory,
      onSave: (category, filePath) async {
        // Yükleme diyaloğu
        BuildContext? loadingCtx;
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (ctx) {
            loadingCtx = ctx;
            return const Center(child: CircularProgressIndicator());
          },
        );

        final success = await _viewModel.uploadImages(
          filePaths: [filePath],
          kategori: category,
        );

        if (loadingCtx != null && loadingCtx!.mounted) {
          Navigator.of(loadingCtx!).pop();
        }

        await Future.delayed(const Duration(milliseconds: 100));

        if (context.mounted) {
          if (success) {
            Navigator.of(context).pop(); // Görsel yükleme diyaloğundan çık
            MasterToast.show(
              context,
              message: 'Görsel başarıyla yüklendi.',
              isSuccess: true,
            );
          } else {
            MasterToast.show(
              context,
              message: 'Görsel yüklenirken hata oluştu!',
              isSuccess: false,
            );
          }
        }
      },
    );
  }

  Widget _buildLoadingState(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: theme.colorScheme.primary.withValues(alpha: 0.08),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.assignment_rounded,
              size: 64,
              color: theme.colorScheme.primary,
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'Rapor Verileri Alınıyor',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              fontSize: context.dynamicFontSize(18),
            ),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32.0),
            child: Text(
              'Şantiye günlük raporları güncelleniyor, lütfen bekleyin...',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
                fontSize: context.dynamicFontSize(13),
              ),
            ),
          ),
          const SizedBox(height: 32),
          SizedBox(
            width: 200,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                minHeight: 4,
                backgroundColor: theme.colorScheme.primary.withValues(
                  alpha: 0.1,
                ),
                valueColor: AlwaysStoppedAnimation<Color>(
                  theme.colorScheme.primary,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
