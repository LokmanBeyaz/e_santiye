import 'package:flutter/material.dart';
import 'package:e_santiye/core/models/project_model.dart';
import 'package:e_santiye/core/models/user_model.dart';
import 'package:e_santiye/core/models/report/daily_report_model.dart';
import 'package:e_santiye/features/view_model/report/daily_report_view_model.dart';
import 'package:e_santiye/core/extensions/responsive_helper.dart';

// Modüler Bileşenler (Organisms)
import 'package:e_santiye/features/view/report/widgets/report_shared_widgets.dart';
import 'package:e_santiye/features/view/report/widgets/weather_section.dart';
import 'package:e_santiye/features/view/report/widgets/weather_bottom_sheet.dart';
import 'package:e_santiye/features/view/report/widgets/report_section_card.dart';
import 'package:e_santiye/features/view/report/widgets/report_submit_button.dart';
import 'package:e_santiye/features/view/report/widgets/report_image_table.dart';
import 'package:e_santiye/features/view/report/widgets/report_personnel_section.dart';
import 'package:e_santiye/features/view/report/widgets/report_subcontractor_section.dart';
import 'package:e_santiye/features/view/report/widgets/report_equipment_section.dart';
import 'package:e_santiye/features/view/report/widgets/report_works_section.dart';
import 'package:e_santiye/features/view/report/widgets/report_image_bottom_sheet.dart';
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
            return const Center(child: CircularProgressIndicator());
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
                  context.verticalSpaceNormal,
                  ReportSubmitButton(
                    onPressed: () => _handleSubmit(context),
                    isLoading: _viewModel.isLoading,
                  ),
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
      isScrollable: true,
      width: 800,
      onAddPressed: () => _showImageBottomSheet(context),
      content: ReportImageTable(
        items: report.images,
        onDelete: _viewModel.removeImage,
        onEdit: (index, model) =>
            _showImageBottomSheet(context, model: model, index: index),
      ),
    );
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

  void _showImageBottomSheet(
    BuildContext context, {
    dynamic model,
    int? index,
  }) {
    ReportImageBottomSheet.show(
      context: context,
      initialModel: model,
      onSave: (newModel) {
        if (model != null && index != null) {
          _viewModel.updateImage(index, newModel);
        } else {
          _viewModel.addImage(newModel);
        }
      },
    );
  }

  void _handleSubmit(BuildContext context) async {
    final theme = Theme.of(context);
    final success = await _viewModel.sendReport();
    if (success && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Rapor başarıyla gönderildi!'),
          backgroundColor: theme.colorScheme.primary,
        ),
      );
      Navigator.pop(context);
    }
  }
}

