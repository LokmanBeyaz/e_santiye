import 'package:flutter/material.dart';
import 'package:e_santiye/core/models/report/subcontractor_cari_model.dart';
import 'package:e_santiye/core/models/report/subcontractor_personnel_model.dart';
import 'package:e_santiye/core/models/report/subcontractor_task_model.dart';
import 'package:e_santiye/features/view_model/report/daily_report_view_model.dart';
import 'package:e_santiye/core/extensions/responsive_helper.dart';
import 'package:e_santiye/core/widgets/master_toast.dart';

/// [SubcontractorAddPersonnelForm] - Yeni personel ekleme işlemlerini yürüten form bileşeni.
/// Tablet ve mobil modda tam responsive uyumluluğa sahiptir.
class SubcontractorAddPersonnelForm extends StatefulWidget {
  final DailyReportViewModel viewModel;
  final SubcontractorCariModel cari;

  const SubcontractorAddPersonnelForm({
    super.key,
    required this.viewModel,
    required this.cari,
  });

  @override
  State<SubcontractorAddPersonnelForm> createState() =>
      _SubcontractorAddPersonnelFormState();
}

class _SubcontractorAddPersonnelFormState
    extends State<SubcontractorAddPersonnelForm> {
  final TextEditingController _nameController = TextEditingController();
  SubcontractorTaskModel? _selectedTask;
  bool _isSaving = false;

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  /// Yeni personeli sisteme kaydeder ve veri tablosunu günceller.
  Future<void> _addNewPersonnel() async {
    if (_isSaving) return;
    if (_nameController.text.isEmpty || _selectedTask == null) {
      MasterToast.show(
        context,
        message: 'Lütfen ad soyad ve görev seçiniz.',
        isSuccess: false,
      );
      return;
    }

    setState(() => _isSaving = true);

    final newPersonnel = SubcontractorPersonnelModel(
      taseronPersonelId: 0,
      taseronPersonelAdSoyad: _nameController.text,
      gorevId: _selectedTask!.gorevId,
      cariId: widget.cari.cariId,
      aktif: 1,
    );

    try {
      final success = await widget.viewModel.addSubcontractorPersonnelToSystem(
        newPersonnel,
      );

      if (success) {
        _nameController.clear();
        _selectedTask = null;
        if (widget.cari.cariId != null) {
          await widget.viewModel.fetchPersonnelByCari(widget.cari.cariId!);
        }
        if (mounted) {
          MasterToast.show(
            context,
            message: 'Yeni personel başarıyla eklendi.',
            isSuccess: true,
          );
        }
      } else {
        if (mounted) {
          MasterToast.show(
            context,
            message: 'Personel eklenirken bir hata oluştu.',
            isSuccess: false,
          );
        }
      }
    } finally {
      if (mounted) {
        setState(() => _isSaving = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            context.colors.primary.withValues(alpha: 0.05),
            context.colors.primary.withValues(alpha: 0.01),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: context.colors.primary.withValues(alpha: 0.1),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.person_add_rounded,
                size: 20,
                color: context.colors.primary,
              ),
              const SizedBox(width: 8),
              Text(
                'Yeni Personel Tanımla',
                style: context.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: context.colors.primary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          if (isMobile) ...[
            _buildInputField(
              label: 'Ad Soyad',
              hint: 'Ahmet Yılmaz',
              controller: _nameController,
            ),
            const SizedBox(height: 12),
            _buildTaskDropdown(context),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: _isSaving ? null : _addNewPersonnel,
              icon: _isSaving
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.5,
                        color: Colors.white,
                      ),
                    )
                  : const Icon(Icons.add),
              label: Text(_isSaving ? 'Kaydediliyor...' : 'Personeli Kaydet'),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 48),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 0,
              ),
            ),
          ] else
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  flex: 3,
                  child: _buildInputField(
                    label: 'Ad Soyad',
                    hint: 'Ahmet Yılmaz',
                    controller: _nameController,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(flex: 2, child: _buildTaskDropdown(context)),
                const SizedBox(width: 12),
                ElevatedButton.icon(
                  onPressed: _isSaving ? null : _addNewPersonnel,
                  icon: _isSaving
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2.5,
                            color: Colors.white,
                          ),
                        )
                      : const Icon(Icons.add),
                  label: Text(_isSaving ? 'Kaydediliyor...' : 'Kaydet'),
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(120, 48),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 0,
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }

  /// Ad soyad giriş alanı. `isDense: false` ve `vertical: 16` padding ile 54px yüksekliğindedir.
  Widget _buildInputField({
    required String label,
    required String hint,
    required TextEditingController controller,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 6),
          child: Text(
            label,
            style: context.textTheme.labelMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        TextField(
          controller: controller,
          decoration: InputDecoration(
            isDense: true,
            hintText: hint,
            fillColor: context.colors.surface,
            filled: true,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: context.colors.outline.withValues(alpha: 0.2),
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: context.colors.outline.withValues(alpha: 0.1),
              ),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 12,
            ),
          ),
        ),
      ],
    );
  }

  /// Görev seçim dropdown kutusu.
  /// `isDense: false` ve `vertical: 16` padding ile ad soyad kutusuyla 100% eşit yüksekliğe sahiptir (54px).
  Widget _buildTaskDropdown(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 6),
          child: Text(
            'Görev',
            style: context.textTheme.labelMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        DropdownButtonFormField<SubcontractorTaskModel>(
          initialValue: _selectedTask,
          hint: const Text('Seçiniz'),
          isExpanded: true,
          isDense: true,
          decoration: InputDecoration(
            isDense: true,
            fillColor: context.colors.surface,
            filled: true,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: context.colors.outline.withValues(alpha: 0.2),
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: context.colors.outline.withValues(alpha: 0.1),
              ),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical:
                  12, // Ad soyad kutusu ile yüksekliği eşitlemek için dikey dolgu 12'ye çekildi.
            ),
          ),
          items: widget.viewModel.apiSubcontractorTasks.map((task) {
            return DropdownMenuItem(
              value: task,
              child: Text(
                task.gorevTanim ?? '-',
                style: context.textTheme.bodyMedium,
              ),
            );
          }).toList(),
          onChanged: (val) => setState(() => _selectedTask = val),
        ),
      ],
    );
  }
}
