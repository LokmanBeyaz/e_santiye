import 'package:e_santiye/features/view/report/widgets/personnel/personnel_transfer_actions.dart';
import 'package:e_santiye/features/view/report/widgets/personnel/personnel_transfer_date_picker.dart';
import 'package:e_santiye/features/view/report/widgets/personnel/personnel_transfer_header.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:e_santiye/core/models/report/personnel_model.dart';
import 'package:e_santiye/features/view_model/report/daily_report_view_model.dart';
import 'package:e_santiye/core/extensions/responsive_helper.dart';
import 'package:e_santiye/core/widgets/master_toast.dart';

class PersonnelTransferDialog extends StatefulWidget {
  final List<PersonnelModel> personnel;
  final DailyReportViewModel viewModel;

  const PersonnelTransferDialog({
    super.key,
    required this.personnel,
    required this.viewModel,
  });

  static Future<void> show(
    BuildContext context,
    List<PersonnelModel> personnel,
    DailyReportViewModel viewModel,
  ) {
    return showDialog(
      context: context,
      builder: (context) => PersonnelTransferDialog(
        personnel: personnel,
        viewModel: viewModel,
      ),
    );
  }

  @override
  State<PersonnelTransferDialog> createState() => _PersonnelTransferDialogState();
}

class _PersonnelTransferDialogState extends State<PersonnelTransferDialog> {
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
              onConfirm: _handleTransfer,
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
    );
    if (date != null) {
      setState(() => selectedDate = date);
    }
  }

  Future<void> _handleTransfer() async {
    if (_isTransferring) return;
    setState(() => _isTransferring = true);
    bool anySuccess = false;
    final DateFormat formatter = DateFormat('yyyy-MM-dd');
    final String dateStr = formatter.format(selectedDate);

    for (var p in widget.personnel) {
      if (p.personelId == null) continue;
      
      final success = await widget.viewModel.assignPersonnelToProject(
        personelId: p.personelId!,
        projeId: widget.viewModel.projectId,
        anaFirmaId: widget.viewModel.anaFirmaId,
        tarih: dateStr,
      );

      if (success) {
        anySuccess = true;
      }
    }

    if (mounted) {
      setState(() => _isTransferring = false);
      if (anySuccess) {
        // API'den güncel listeleri çek (Personel ve Hava Durumu)
        await Future.wait([
          widget.viewModel.fetchPersonnelFromApi(selectedDate, selectedDate),
          widget.viewModel.fetchWeatherFromApi(selectedDate, selectedDate),
        ]);

        if (mounted) {
          // Önce mevcut iki diyaloğu kapat (Transfer + Liste)
          Navigator.pop(context); // Transfer diyaloğu
          Navigator.pop(context); // Liste diyaloğu

          // Master UI Toast Göster
          MasterToast.show(
            context,
            message: 'Personel Başarıyla Aktarıldı',
          );
        }
      } else {
        if (mounted) {
          setState(() => _isTransferring = false);
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Aktarım sırasında hata oluştu ❌')),
          );
        }
      }
    }
  }
}
