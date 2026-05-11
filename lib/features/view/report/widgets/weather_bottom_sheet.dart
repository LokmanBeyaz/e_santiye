import 'package:e_santiye/core/utils/ui_helpers.dart';
import 'package:e_santiye/features/view/report/widgets/weather/weather_action_buttons.dart';
import 'package:e_santiye/features/view/report/widgets/weather/weather_date_picker.dart';
import 'package:e_santiye/features/view/report/widgets/weather/weather_form_fields.dart';
import 'package:flutter/material.dart';
import 'package:e_santiye/core/models/report/weather_model.dart';
import 'package:e_santiye/core/extensions/responsive_helper.dart';

class WeatherBottomSheet extends StatefulWidget {
  final WeatherModel? initialModel;
  final Function(WeatherModel) onSave;

  const WeatherBottomSheet({
    super.key,
    this.initialModel,
    required this.onSave,
  });

  static void show({
    required BuildContext context,
    WeatherModel? initialModel,
    required Function(WeatherModel) onSave,
  }) {
    UiHelpers.showFadeBottomSheet(
      context: context,
      child: WeatherBottomSheet(initialModel: initialModel, onSave: onSave),
    );
  }

  @override
  State<WeatherBottomSheet> createState() => _WeatherBottomSheetState();
}

class _WeatherBottomSheetState extends State<WeatherBottomSheet> {
  late DateTime _selectedDate;
  late final TextEditingController _tempController;
  late final TextEditingController _statusController;
  late final TextEditingController _descriptionController;

  @override
  void initState() {
    super.initState();
    _selectedDate = widget.initialModel?.tarih != null
        ? DateTime.tryParse(widget.initialModel!.tarih!) ?? DateTime.now()
        : DateTime.now();
    _tempController = TextEditingController(
      text: widget.initialModel?.derece?.toString(),
    );
    _statusController = TextEditingController(
      text: widget.initialModel?.havaDurumTanim,
    );
    _descriptionController = TextEditingController(
      text: widget.initialModel?.aciklama,
    );
  }

  @override
  void dispose() {
    _tempController.dispose();
    _statusController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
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
          WeatherDatePicker(
            selectedDate: _selectedDate,
            onDateSelected: (date) => setState(() => _selectedDate = date),
          ),
          const SizedBox(height: 12),
          _buildFetchDataButton(context),
          const SizedBox(height: 20),
          WeatherFormFields(
            tempController: _tempController,
            statusController: _statusController,
            descriptionController: _descriptionController,
          ),
          const SizedBox(height: 32),
          WeatherActionButtons(
            onCancel: () => Navigator.pop(context),
            onSave: _handleSave,
          ),
        ],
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
          borderRadius: BorderRadius.circular(2),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Text(
      widget.initialModel == null ? 'Hava Durumu Ekle' : 'Hava Durumu Düzenle',
      style: context.textTheme.headlineSmall?.copyWith(
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _buildFetchDataButton(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: null,
      icon: const Icon(Icons.cloud_download_rounded),
      label: const Text('Seçili Tarihe Göre Veri Çek'),
      style: OutlinedButton.styleFrom(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(context.radiusS),
        ),
        padding: const EdgeInsets.symmetric(vertical: 12),
      ),
    );
  }

  void _handleSave() {
    final model = WeatherModel(
      tarih: _selectedDate.toIso8601String(),
      derece: double.tryParse(_tempController.text),
      havaDurumTanim: _statusController.text,
      aciklama: _descriptionController.text,
      aktif: 1,
    );
    widget.onSave(model);
    Navigator.pop(context);
  }
}
