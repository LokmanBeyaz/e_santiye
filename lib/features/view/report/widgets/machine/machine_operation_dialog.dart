import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:e_santiye/core/models/report/equipment_model.dart';
import 'package:e_santiye/features/view_model/report/daily_report_view_model.dart';
import 'package:e_santiye/core/constants/app_constants.dart';
import 'package:e_santiye/core/widgets/master_toast.dart';
import 'package:e_santiye/core/extensions/responsive_helper.dart';
import 'package:intl/intl.dart';

class MachineOperationDialog extends StatefulWidget {
  final DailyReportViewModel viewModel;
  final EquipmentModel? equipment;

  const MachineOperationDialog({
    super.key,
    required this.viewModel,
    this.equipment,
  });

  static void show(
    BuildContext context,
    DailyReportViewModel viewModel, {
    EquipmentModel? equipment,
  }) {
    showDialog(
      context: context,
      barrierColor: Colors.black54,
      builder: (context) =>
          MachineOperationDialog(viewModel: viewModel, equipment: equipment),
    );
  }

  @override
  State<MachineOperationDialog> createState() => _MachineOperationDialogState();
}

class _MachineOperationDialogState extends State<MachineOperationDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _plakaController;
  late final TextEditingController _tanimController;
  late final TextEditingController _sureController;
  late final FocusNode _sureFocusNode;
  DateTime? _selectedDate;

  bool get isEdit => widget.equipment != null;

  @override
  void initState() {
    super.initState();
    _plakaController = TextEditingController(text: widget.equipment?.plaka);
    _tanimController = TextEditingController(text: widget.equipment?.tipTanim);
    _sureController = TextEditingController(
      text: widget.equipment?.sureSaat?.toString(),
    );
    _sureFocusNode = FocusNode();
    _sureFocusNode.addListener(() {
      if (!_sureFocusNode.hasFocus) {
        final text = _sureController.text;
        if (text.contains(',')) {
          _sureController.text = text.replaceAll(',', '.');
        }
      }
    });

    if (widget.equipment?.tarih != null) {
      try {
        _selectedDate = DateTime.parse(widget.equipment!.tarih!);
      } catch (_) {
        _selectedDate = null;
      }
    } else {
      _selectedDate = null; // Görseldeki gibi gg.aa.yyyy görünmesi için
    }
  }

  @override
  void dispose() {
    _plakaController.dispose();
    _tanimController.dispose();
    _sureController.dispose();
    _sureFocusNode.dispose();
    super.dispose();
  }

  Future<void> _selectDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: context.colors.copyWith(primary: AppColors.primary),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() => _selectedDate = picked);
    }
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedDate == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Lütfen tarih seçiniz')));
      return;
    }

    final model = EquipmentModel(
      isMakineCalismaId: widget.equipment?.isMakineCalismaId ?? 0,
      plaka: _plakaController.text,
      tipTanim: _tanimController.text,
      sureSaat: double.tryParse(_sureController.text) ?? 0,
      tarih: '${DateFormat('yyyy-MM-dd').format(_selectedDate!)}T00:00:00',
      aktif: 1,
    );

    final success = await widget.viewModel.addEquipmentToApi(model);
    if (!mounted) return;

    if (success) {
      await widget.viewModel.fetchEquipmentFromApi(
        widget.viewModel.startDate,
        widget.viewModel.endDate,
      );
      if (!mounted) return;
      Navigator.pop(context);
      MasterToast.show(
        context,
        message: 'Kayıt başarıyla tamamlandı',
        isSuccess: true,
      );
    } else {
      if (!mounted) return;
      MasterToast.show(
        context,
        message: 'Kayıt sırasında bir hata oluştu',
        isSuccess: false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Dialog(
        backgroundColor: Colors.transparent,
        elevation: 0,
        insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: context.isMobile ? (context.width - 40) : 480,
          ),
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.1),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeader(context),
                  const SizedBox(height: 24),
                  _buildLabel('Plaka'),
                  _buildTextField(
                    controller: _plakaController,
                    hint: 'Örn: 34 ABC 123',
                    validator: (v) => v!.isEmpty ? 'Plaka gerekli' : null,
                  ),
                  const SizedBox(height: 16),
                  _buildLabel('Tanım'),
                  _buildTextField(
                    controller: _tanimController,
                    hint: 'Örn: Ekskavatör',
                    validator: (v) => v!.isEmpty ? 'Tanım gerekli' : null,
                  ),
                  const SizedBox(height: 16),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildLabel('Süre/Saat'),
                            _buildTextField(
                              controller: _sureController,
                              focusNode: _sureFocusNode,
                              hint: 'Örn: 4.5',
                              keyboardType:
                                  const TextInputType.numberWithOptions(
                                    decimal: true,
                                  ),
                              inputFormatters: [
                                FilteringTextInputFormatter.allow(
                                  RegExp(r'[0-9.,]'),
                                ),
                              ],
                              validator: (v) =>
                                  v!.isEmpty ? 'Süre gerekli' : null,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildLabel('Tarih'),
                            _buildDatePicker(context),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),
                  _buildActions(context),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          isEdit ? 'İş Makinesi Detayı' : 'Yeni İş Makinesi Ekle',
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        InkWell(
          onTap: () => Navigator.pop(context),
          child: Icon(Icons.close, color: Colors.grey.shade700, size: 24),
        ),
      ],
    );
  }

  Widget _buildLabel(String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8, left: 2),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.bold,
          color: Colors.black,
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    FocusNode? focusNode,
    required String hint,
    TextInputType? keyboardType,
    List<TextInputFormatter>? inputFormatters,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      focusNode: focusNode,
      keyboardType: keyboardType,
      inputFormatters: inputFormatters,
      validator: validator,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      style: const TextStyle(fontSize: 16),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 16),
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Color(0xFF2196F3), width: 1.5),
        ),
      ),
    );
  }

  Widget _buildDatePicker(BuildContext context) {
    return InkWell(
      onTap: _selectDate,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              _selectedDate == null
                  ? 'gg.aa.yyyy'
                  : DateFormat('dd.MM.yyyy').format(_selectedDate!),
              style: TextStyle(
                fontSize: 16,
                color: _selectedDate == null
                    ? Colors.grey.shade400
                    : Colors.black,
              ),
            ),
            Icon(
              Icons.calendar_today_outlined,
              size: 18,
              color: AppColors.primary,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActions(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton(
            onPressed: () => Navigator.pop(context),
            style:
                OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  side: BorderSide(color: Colors.grey.shade300),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  minimumSize: const Size(double.infinity, 52),
                ).copyWith(
                  minimumSize: WidgetStateProperty.all(
                    const Size(double.infinity, 52),
                  ),
                ),
            child: Text(
              'İptal',
              style: TextStyle(
                color: Colors.grey.shade700,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: ElevatedButton(
            onPressed: _save,
            style:
                ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  minimumSize: const Size(double.infinity, 52),
                ).copyWith(
                  minimumSize: WidgetStateProperty.all(
                    const Size(double.infinity, 52),
                  ),
                ),
            child: const Text(
              'Kaydet',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
          ),
        ),
      ],
    );
  }
}
