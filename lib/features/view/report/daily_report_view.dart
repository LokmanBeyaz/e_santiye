import 'package:flutter/material.dart';
import 'package:e_santiye/core/models/user_model.dart';
import 'package:e_santiye/features/view_model/report/daily_report_view_model.dart';

// New Atomic Widgets
import 'package:e_santiye/features/view/report/widgets/weather_section.dart';
import 'package:e_santiye/features/view/report/widgets/report_section_card.dart';
import 'package:e_santiye/features/view/report/widgets/personnel_table.dart';
import 'package:e_santiye/features/view/report/widgets/subcontractor_table.dart';
import 'package:e_santiye/features/view/report/widgets/equipment_table.dart';
import 'package:e_santiye/features/view/report/widgets/works_table.dart';
import 'package:e_santiye/features/view/report/widgets/report_submit_button.dart';
import 'package:e_santiye/features/view/report/widgets/data_selection_bottom_sheet.dart';
import 'package:e_santiye/core/models/report/daily_report_model.dart';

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
                  WeatherSection(weather: report.weather),
                  const SizedBox(height: 16),

                  ReportSectionCard(
                    title: 'Personel Listesi',
                    onAddPressed: () => _showPersonnelSelection(context),
                    content: PersonnelTable(
                      items: report.personnel,
                      onDelete: _viewModel.removePersonnel,
                    ),
                  ),

                  ReportSectionCard(
                    title: 'Taşeron Personeller',
                    onAddPressed: () => _showSubcontractorSelection(context),
                    content: SubcontractorTable(
                      items: report.subcontractors,
                      onDelete: _viewModel.removeSubcontractor,
                    ),
                  ),

                  ReportSectionCard(
                    title: 'Makine ve Ekipman',
                    onAddPressed: () => _showEquipmentSelection(context),
                    content: EquipmentTable(
                      items: report.equipment,
                      onDelete: _viewModel.removeEquipment,
                    ),
                  ),

                  ReportSectionCard(
                    title: 'Yapılan İşler',
                    onAddPressed: () => _showWorkSelection(context),
                    content: WorksTable(
                      items: report.works,
                      onDelete: _viewModel.removeWork,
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
          headers: const ['AD', 'SOYAD', 'MESLEK', 'GÖREV ALANI'],
          searchMatcher: (item, query) {
            final q = query.toLowerCase();
            return (item.name?.toLowerCase().contains(q) ?? false) ||
                (item.surname?.toLowerCase().contains(q) ?? false) ||
                (item.job?.toLowerCase().contains(q) ?? false) ||
                (item.area?.toLowerCase().contains(q) ?? false);
          },
          rowBuilder: (item) => Row(
            children: [
              Expanded(
                child: Text(
                  item.name ?? '',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Expanded(
                child: Text(
                  item.surname ?? '',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Expanded(
                flex: 2,
                child: Text(
                  item.job ?? '',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Expanded(
                flex: 2,
                child: Text(
                  item.area ?? '',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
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
          headers: const ['FİRMA ADI', 'AD SOYAD', 'GÖREV'],
          searchMatcher: (item, query) {
            final q = query.toLowerCase();
            return (item.company?.toLowerCase().contains(q) ?? false) ||
                (item.name?.toLowerCase().contains(q) ?? false) ||
                (item.role?.toLowerCase().contains(q) ?? false);
          },
          rowBuilder: (item) => Row(
            children: [
              Expanded(
                child: Text(
                  item.company ?? '',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              Expanded(
                child: Text(
                  item.name ?? '',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Expanded(
                child: Text(
                  item.role ?? '',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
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
          headers: const ['PLAKA', 'TÜR', 'KULLANICI'],
          searchMatcher: (item, query) {
            final q = query.toLowerCase();
            return (item.plate?.toLowerCase().contains(q) ?? false) ||
                (item.type?.toLowerCase().contains(q) ?? false) ||
                (item.user?.toLowerCase().contains(q) ?? false);
          },
          rowBuilder: (item) => Row(
            children: [
              Expanded(
                child: Text(
                  item.plate ?? '',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              Expanded(
                child: Text(
                  item.type ?? '',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Expanded(
                child: Text(
                  item.user ?? '',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        );
    if (selected != null) _viewModel.addAllEquipment(selected);
  }

  void _showWorkSelection(BuildContext context) async {
    final List<WorkModel>? selected =
        await DataSelectionBottomSheet.show<WorkModel>(
          context: context,
          title: 'İş Seçimi',
          items: _viewModel.workPool,
          initialSelectedItems: _viewModel.report?.works,
          headers: const ['AKTİVİTE KODU', 'TANIM'],
          searchMatcher: (item, query) {
            final q = query.toLowerCase();
            return (item.code?.toLowerCase().contains(q) ?? false) ||
                (item.description?.toLowerCase().contains(q) ?? false);
          },
          rowBuilder: (item) => Row(
            children: [
              Expanded(
                child: Text(
                  item.code ?? '',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.blue,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Expanded(
                flex: 3,
                child: Text(
                  item.description ?? '',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        );
    if (selected != null) _viewModel.addAllWorks(selected);
  }
}
