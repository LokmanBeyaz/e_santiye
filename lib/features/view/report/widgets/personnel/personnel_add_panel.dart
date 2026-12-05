import 'package:e_santiye/core/models/report/personnel/personnel_additional_info.dart';
import 'package:e_santiye/core/models/report/personnel/personnel_contact_info.dart';
import 'package:e_santiye/core/models/report/personnel/personnel_financial_info.dart';
import 'package:e_santiye/core/models/report/personnel/personnel_identity.dart';
import 'package:e_santiye/core/models/report/personnel/personnel_work_info.dart';
import 'package:flutter/material.dart';
import 'package:e_santiye/core/models/report/personnel_model.dart';
import 'package:e_santiye/core/models/report/role_model.dart';
import 'package:e_santiye/features/view_model/report/daily_report_view_model.dart';
import 'package:e_santiye/core/extensions/responsive_helper.dart';

/// [PersonnelAddPanel] - Sisteme yeni personel ekleme formunu yönetir.
class PersonnelAddPanel extends StatefulWidget {
  final DailyReportViewModel viewModel;

  const PersonnelAddPanel({super.key, required this.viewModel});

  @override
  State<PersonnelAddPanel> createState() => _PersonnelAddPanelState();
}

class _PersonnelAddPanelState extends State<PersonnelAddPanel> {
  final TextEditingController _nameController = TextEditingController();
  RoleModel? _selectedRole;
  String? _statusMessage;
  bool _isSuccess = false;
  bool _isAdding = false;

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _handleAddNewPersonnel() async {
    if (_nameController.text.isEmpty || _selectedRole == null) {
      setState(() => _statusMessage = 'Lütfen isim ve görev seçiniz.');
      return;
    }

    setState(() {
      _isAdding = true;
      _statusMessage = null;
    });

    final newPersonnel = PersonnelModel(
      identity: PersonnelIdentity(
        personelId: 0, // Yeni kayıt için 0
        personelAd: _nameController.text,
      ),
      workInfo: PersonnelWorkInfo(
        gorevId: _selectedRole?.gorevId,
        gorevTanim: _selectedRole?.gorevTanim,
      ),
      contactInfo: PersonnelContactInfo(),
      financialInfo: PersonnelFinancialInfo(),
      additionalInfo: PersonnelAdditionalInfo(),
      aktif: 1,
    );

    final success = await widget.viewModel.addPersonnelToSystem(newPersonnel);
    
    if (mounted) {
      if (success) {
        setState(() {
          _isAdding = false;
          _isSuccess = true;
          _statusMessage = 'Personel Başarıyla Eklendi ✅';
          _nameController.clear();
          _selectedRole = null;
        });

        // Listeyi tazele
        await widget.viewModel.fetchAllPersonnelProcedure();

        // 2 saniye sonra mesajı temizle
        Future.delayed(const Duration(seconds: 2), () {
          if (mounted) setState(() => _statusMessage = null);
        });
      } else {
        setState(() {
          _isAdding = false;
          _isSuccess = false;
          _statusMessage = 'Hata: Personel Eklenemedi ❌';
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: context.colors.surfaceContainerHighest.withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: context.colors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Sisteme Yeni Personel Ekle',
            style: context.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: context.colors.primary,
            ),
          ),
          const SizedBox(height: 20),
          context.isMobile ? _buildMobileLayout() : _buildTabletLayout(),
          if (_statusMessage != null) ...[
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(8),
              width: double.infinity,
              decoration: BoxDecoration(
                color: _isSuccess
                    ? Colors.green.withValues(alpha: 0.1)
                    : Colors.red.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                _statusMessage!,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: _isSuccess ? Colors.green : Colors.red,
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildMobileLayout() {
    return Column(
      children: [
        _buildTextField(),
        const SizedBox(height: 12),
        _buildRoleDropdown(),
        const SizedBox(height: 12),
        _buildSubmitButton(),
      ],
    );
  }

  Widget _buildTabletLayout() {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: _buildTextField()),
            const SizedBox(width: 16),
            Expanded(child: _buildRoleDropdown()),
          ],
        ),
        const SizedBox(height: 16),
        _buildSubmitButton(),
      ],
    );
  }

  Widget _buildTextField() {
    return TextField(
      controller: _nameController,
      decoration: InputDecoration(
        labelText: 'Personel Ad Soyad',
        floatingLabelBehavior: FloatingLabelBehavior.auto,
        labelStyle: TextStyle(
          color: context.colors.primary,
          fontWeight: FontWeight.w600,
        ),
        hintText: 'Örn: Ayşe Demir',
        prefixIcon: Icon(
          Icons.person_outline_rounded,
          color: context.colors.primary,
        ),
        fillColor: context.colors.surface,
        filled: true,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: context.colors.outlineVariant),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: context.colors.outlineVariant),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: context.colors.primary, width: 2),
        ),
      ),
    );
  }

  Widget _buildRoleDropdown() {
    return DropdownButtonFormField<RoleModel>(
      initialValue: _selectedRole,
      isExpanded: true,
      decoration: InputDecoration(
        labelText: 'Görev Seçin',
        floatingLabelBehavior: FloatingLabelBehavior.auto,
        labelStyle: TextStyle(
          color: context.colors.primary,
          fontWeight: FontWeight.w600,
        ),
        hintText: 'Personel görevi...',
        prefixIcon: Icon(
          Icons.work_outline_rounded,
          color: context.colors.primary,
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
        fillColor: context.colors.surface,
        filled: true,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: context.colors.outlineVariant),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: context.colors.outlineVariant),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: context.colors.primary, width: 2),
        ),
      ),
      items: widget.viewModel.apiRoles.map((role) {
        return DropdownMenuItem(
          value: role,
          child: Text(role.gorevTanim ?? 'Tanımsız'),
        );
      }).toList(),
      onChanged: (val) => setState(() => _selectedRole = val),
    );
  }

  Widget _buildSubmitButton() {
    return SizedBox(
      height: 52,
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: _isAdding || widget.viewModel.isLoading
            ? null
            : _handleAddNewPersonnel,
        icon: const Icon(Icons.person_add_alt_1_rounded, size: 20),
        label: Text(
          _isAdding ? 'Ekleniyor...' : 'Ekle',
          style: const TextStyle(
            fontWeight: FontWeight.w700,
            letterSpacing: 0.5,
            fontSize: 16,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: context.colors.primary,
          foregroundColor: context.colors.onPrimary,
          elevation: 6,
          shadowColor: context.colors.primary.withValues(alpha: 0.4),
          padding: const EdgeInsets.symmetric(horizontal: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
    );
  }
}
