import 'package:e_santiye/core/utils/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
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
    final theme = Theme.of(context);
    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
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
          _buildDatePicker(context),
          const SizedBox(height: 12),
          _buildFetchDataButton(context),
          const SizedBox(height: 20),
          _buildInputFields(context),
          const SizedBox(height: 32),
          _buildActionButtons(context),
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
          color: Theme.of(context).colorScheme.outlineVariant,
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

  Widget _buildDatePicker(BuildContext context) {
    return InkWell(
      onTap: () async {
        final date = await showDatePicker(
          context: context,
          initialDate: _selectedDate,
          firstDate: DateTime(2020),
          lastDate: DateTime(2100),
        );
        if (date != null) {
          setState(() => _selectedDate = date);
        }
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          border: Border.all(color: context.colors.outlineVariant),
          borderRadius: BorderRadius.circular(context.radiusM),
        ),
        child: Row(
          children: [
            Icon(Icons.calendar_today_rounded, color: context.colors.primary),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Tarih',
                    style: context.textTheme.labelSmall?.copyWith(
                      color: context.colors.onSurface.withOpacity(0.5),
                    ),
                  ),
                  Text(
                    DateFormat('dd/MM/yyyy').format(_selectedDate),
                    style: context.textTheme.titleMedium,
                  ),
                ],
              ),
            ),
            Icon(Icons.arrow_drop_down, color: context.colors.outline),
          ],
        ),
      ),
    );
  }

  Widget _buildFetchDataButton(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: null, // Şuanlık pasif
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

  Widget _buildInputFields(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _buildTextField(
                context,
                controller: _tempController,
                label: 'Derece',
                hint: 'Örn: 22°C',
                icon: Icons.thermostat_rounded,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildTextField(
                context,
                controller: _statusController,
                label: 'Hava Durumu',
                hint: 'Örn: Güneşli',
                icon: Icons.wb_sunny_rounded,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        _buildTextField(
          context,
          controller: _descriptionController,
          label: 'Açıklama',
          hint: 'Hava durumu ile ilgili notlar...',
          icon: Icons.notes_rounded,
          maxLines: 3,
        ),
      ],
    );
  }

  Widget _buildTextField(
    BuildContext context, {
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    int maxLines = 1,
  }) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(context.radiusM),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(context.radiusM),
          borderSide: BorderSide(color: context.colors.outlineVariant),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(context.radiusM),
          borderSide: BorderSide(color: context.colors.primary, width: 2),
        ),
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('İPTAL'),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: ElevatedButton(
            onPressed: () {
              final model = WeatherModel(
                tarih: _selectedDate.toIso8601String(),
                derece: double.tryParse(_tempController.text),
                havaDurumTanim: _statusController.text,
                aciklama: _descriptionController.text,
                aktif: 1, // Manuel eklenenler aktif varsayılır
              );
              widget.onSave(model);
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: context.colors.primary,
              foregroundColor: context.colors.onPrimary,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(context.radiusM),
              ),
            ),
            child: const Text('KAYDET'),
          ),
        ),
      ],
    );
  }
}
