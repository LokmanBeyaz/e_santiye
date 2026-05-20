import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:e_santiye/core/models/report/subcontractor_personnel_model.dart';
import 'package:e_santiye/core/models/report/subcontractor_cari_model.dart';
import 'package:e_santiye/features/view_model/report/daily_report_view_model.dart';
import 'package:e_santiye/core/extensions/responsive_helper.dart';
import 'package:e_santiye/core/widgets/master_toast.dart';
import 'package:e_santiye/features/view/report/widgets/personnel/personnel_transfer_header.dart';
import 'package:e_santiye/features/view/report/widgets/personnel/personnel_transfer_date_picker.dart';
import 'package:e_santiye/features/view/report/widgets/personnel/personnel_transfer_actions.dart';

class SubcontractorPersonnelTransferDialog extends StatefulWidget {
  final List<SubcontractorPersonnelModel> personnel;
  final SubcontractorCariModel cari;
  final DailyReportViewModel viewModel;

  const SubcontractorPersonnelTransferDialog({
    super.key,
    required this.personnel,
    required this.cari,
    required this.viewModel,
  });

  static Future<void> show(
    BuildContext context,
    List<SubcontractorPersonnelModel> personnel,
    SubcontractorCariModel cari,
    DailyReportViewModel viewModel,
  ) {
    return showDialog(
      context: context,
      builder: (context) => SubcontractorPersonnelTransferDialog(
        personnel: personnel,
        cari: cari,
        viewModel: viewModel,
      ),
    );
  }

  @override
  State<SubcontractorPersonnelTransferDialog> createState() =>
      _SubcontractorPersonnelTransferDialogState();
}

class _SubcontractorPersonnelTransferDialogState
    extends State<SubcontractorPersonnelTransferDialog> {
  DateTime selectedDate = DateTime.now();
  bool _isTransferring = false;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      elevation: 0,
      backgroundColor: Colors.transparent,
      child: Container(
        width: context.isMobile ? context.width * 0.95 : 440,
        constraints: const BoxConstraints(maxWidth: 480),
        decoration: BoxDecoration(
          color: context.colors.surface,
          borderRadius: BorderRadius.circular(28),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.15),
              blurRadius: 30,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            PersonnelTransferHeader(
              personnelCount: widget.personnel.length,
              onClose: () => Navigator.pop(context),
            ),
            const Divider(indent: 28, endIndent: 28, height: 1),
            PersonnelTransferDatePicker(
              selectedDate: selectedDate,
              onTap: _selectDate,
            ),
            PersonnelTransferActions(
              onCancel: () => Navigator.pop(context),
              onConfirm: _isTransferring ? null : _handleTransfer,
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _selectDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: context.colors.primary,
              onPrimary: Colors.white,
              onSurface: Colors.black,
            ),
          ),
          child: child!,
        );
      },
    );
    if (date != null) {
      setState(() => selectedDate = date);
    }
  }

  Future<void> _handleTransfer() async {
    setState(() => _isTransferring = true);
    bool anySuccess = false;
    final DateFormat formatter = DateFormat('yyyy-MM-dd');
    final String dateStr = '${formatter.format(selectedDate)}T00:00:00';

    List<SubcontractorPersonnelModel> updatedItems = [];

    for (var p in widget.personnel) {
      if (p.taseronPersonelId == null) continue;

      final success = await widget.viewModel
          .assignSubcontractorPersonnelToProject(
            personnelId: p.taseronPersonelId!,
            cariId: widget.cari.cariId!,
            projeId: widget.viewModel.projectId,
            anaFirmaId: widget.viewModel.anaFirmaId,
            tarih: dateStr,
          );

      if (success) {
        anySuccess = true;
        updatedItems.add(p.copyWith(tarih: dateStr));
      }
    }

    if (mounted) {
      setState(() => _isTransferring = false);
      if (anySuccess) {
        // ViewModel'e ekle
        widget.viewModel.addAllSubcontractorPersonnel(updatedItems);

        // API listesini de arka planda güncelle ki dialog tekrar açıldığında veri taze olsun
        widget.viewModel.fetchSubcontractorsFromApi(
          widget.viewModel.startDate,
          widget.viewModel.endDate,
        );

        // Diyalogları kapat
        Navigator.pop(context); // Transfer diyaloğu
        Navigator.pop(context); // Liste diyaloğu

        MasterToast.show(
          context,
          message: '${updatedItems.length} Personel Başarıyla Aktarıldı',
          isSuccess: true,
        );
      } else {
        MasterToast.show(
          context,
          message: 'Aktarım sırasında hata oluştu ❌',
          isSuccess: false,
        );
      }
    }
  }
}
