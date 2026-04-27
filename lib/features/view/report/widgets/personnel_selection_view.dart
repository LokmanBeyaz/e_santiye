import 'package:flutter/material.dart';
import 'package:e_santiye/core/models/report/personnel_model.dart';
import 'package:e_santiye/core/models/report/role_model.dart';
import 'package:e_santiye/features/view_model/report/daily_report_view_model.dart';
import 'package:e_santiye/core/extensions/responsive_helper.dart';

class PersonnelSelectionView extends StatefulWidget {
  final DailyReportViewModel viewModel;

  const PersonnelSelectionView({super.key, required this.viewModel});

  static void show(BuildContext context, DailyReportViewModel viewModel) {
    showDialog(
      context: context,
      barrierColor: Colors.black54,
      builder: (context) => PersonnelSelectionView(viewModel: viewModel),
    );
  }

  @override
  State<PersonnelSelectionView> createState() => _PersonnelSelectionViewState();
}

class _PersonnelSelectionViewState extends State<PersonnelSelectionView> {
  final TextEditingController _searchController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  RoleModel? _selectedRole;
  List<PersonnelModel> _selectedPersonnel = [];
  String _searchQuery = '';
  bool _isAdding = false;

  @override
  void initState() {
    super.initState();
    _fetchInitialData();
  }

  Future<void> _fetchInitialData() async {
    await Future.wait([
      widget.viewModel.fetchRolesFromApi(),
      widget.viewModel.fetchAllPersonnelProcedure(),
    ]);
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _searchController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  List<PersonnelModel> get _filteredList {
    if (_searchQuery.isEmpty) return widget.viewModel.allPersonnelList;
    return widget.viewModel.allPersonnelList.where((p) {
      final name = p.personelAd?.toLowerCase() ?? '';
      final role = p.gorevTanim?.toLowerCase() ?? '';
      return name.contains(_searchQuery.toLowerCase()) ||
          role.contains(_searchQuery.toLowerCase());
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Dialog(
        backgroundColor: Colors.transparent,
        elevation: 0,
        insetPadding: EdgeInsets.symmetric(
          horizontal: context.isMobile ? 12 : 40,
          vertical: context.isMobile ? 24 : 40,
        ),
        child: Container(
          width: context.isMobile ? null : 900,
          constraints: BoxConstraints(
            maxWidth: context.width * (context.isMobile ? 0.95 : 0.85),
            maxHeight: context.height * 0.9,
          ),
          decoration: BoxDecoration(
            color: context.colors.surface,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 30,
                offset: const Offset(0, 15),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildHeader(context),
              const Divider(height: 1),
              Flexible(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildAddPanel(context),
                      const SizedBox(height: 24),
                      _buildSearchAndFilters(context),
                      const SizedBox(height: 16),
                      _buildPersonnelTable(context),
                    ],
                  ),
                ),
              ),
              const Divider(height: 1),
              _buildFooter(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: context.colors.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              Icons.people_alt_rounded,
              color: context.colors.primary,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Personel Listesi',
                  style: context.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Genel listeye yeni personel ekleyebilir veya aktarmak için seçebilirsiniz.',
                  style: context.textTheme.bodySmall?.copyWith(
                    color: context.colors.onSurface.withOpacity(0.6),
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.close),
            style: IconButton.styleFrom(
              backgroundColor: context.colors.surfaceVariant.withOpacity(0.5),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAddPanel(BuildContext context) {
    final isMobile = context.isMobile;

    // Common widgets for Both Row (Tablet) and Column (Mobile)
    final nameField = _buildTextField(
      context,
      controller: _nameController,
      label: 'Personel Ad Soyad',
      hint: 'Örn: Ayşe Demir',
    );
    final roleDropdown = _buildRoleDropdown(context);
    final addButton = SizedBox(
      height: 52,
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: _isAdding || widget.viewModel.isLoading
            ? null
            : _addNewPersonnel,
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
          shadowColor: context.colors.primary.withOpacity(0.4),
          padding: const EdgeInsets.symmetric(horizontal: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
    );

    Widget content;
    if (isMobile) {
      content = Column(
        children: [
          nameField,
          const SizedBox(height: 12),
          roleDropdown,
          const SizedBox(height: 12),
          addButton,
        ],
      );
    } else {
      content = Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: nameField),
              const SizedBox(width: 16),
              Expanded(child: roleDropdown),
            ],
          ),
          const SizedBox(height: 16),
          addButton,
        ],
      );
    }

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: context.colors.surfaceVariant.withOpacity(0.3),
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
          content,
        ],
      ),
    );
  }

  Widget _buildRoleDropdown(BuildContext context) {
    return DropdownButtonFormField<RoleModel>(
      value: _selectedRole,
      isExpanded: true,
      decoration: InputDecoration(
        labelText: 'Görev Seçin',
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

  Widget _buildTextField(
    BuildContext context, {
    required TextEditingController controller,
    required String label,
    required String hint,
  }) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(
          color: context.colors.primary,
          fontWeight: FontWeight.w600,
        ),
        hintText: hint,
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

  Widget _buildSearchAndFilters(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _searchController,
                onChanged: (val) => setState(() => _searchQuery = val),
                decoration: InputDecoration(
                  hintText: 'Personel Adı veya Görev ile ara...',
                  prefixIcon: const Icon(Icons.search),
                  fillColor: context.colors.surface,
                  filled: true,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                ),
              ),
            ),
            if (!context.isMobile) ...[
              const SizedBox(width: 16),
              _buildActionButton(
                context,
                icon: Icons.send_rounded,
                label: 'Seçilenleri Aktar (${_selectedPersonnel.length})',
                onPressed: _selectedPersonnel.isEmpty
                    ? null
                    : _transferSelected,
                isPrimary: false,
              ),
            ],
          ],
        ),
        if (context.isMobile) ...[
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: _buildActionButton(
              context,
              icon: Icons.send_rounded,
              label: 'Seçilenleri Aktar (${_selectedPersonnel.length})',
              onPressed: _selectedPersonnel.isEmpty ? null : _transferSelected,
              isPrimary: false,
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildPersonnelTable(BuildContext context) {
    final list = _filteredList;
    if (widget.viewModel.isLoading && list.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(40),
          child: CircularProgressIndicator(),
        ),
      );
    }
    if (list.isEmpty) {
      return Center(
        child: Padding(
          padding: EdgeInsets.all(40),
          child: Text(
            'Personel bulunamadı.',
            style: context.textTheme.bodyMedium,
          ),
        ),
      );
    }

    return Container(
      decoration: BoxDecoration(
        color: context.colors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: context.colors.outlineVariant),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: SizedBox(
              // On tablet, we want it to be at least the dialog width (constraints.maxWidth)
              width: context.isMobile
                  ? 600
                  : constraints.maxWidth.clamp(800, 1500),
              child: Column(
                children: [
                  _buildTableHeader(context),
                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: list.length,
                    separatorBuilder: (context, index) =>
                        const Divider(height: 1),
                    itemBuilder: (context, index) {
                      final item = list[index];
                      final isSelected = _selectedPersonnel.any(
                        (p) => p.personelId == item.personelId,
                      );
                      return _buildTableRow(context, item, isSelected);
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildTableHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: context.colors.surfaceVariant.withOpacity(0.5),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 40,
            child: Checkbox(
              value:
                  _selectedPersonnel.length == _filteredList.length &&
                  _filteredList.isNotEmpty,
              onChanged: _toggleAll,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
          const Expanded(
            flex: 3,
            child: Text(
              'Personel Adı',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          const Expanded(
            flex: 2,
            child: Text('Görev', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
          const SizedBox(
            width: 48,
            child: Text(
              'İşlem',
              textAlign: TextAlign.center,
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTableRow(
    BuildContext context,
    PersonnelModel item,
    bool isSelected,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 8,
      ), // Dikey boşluğu biraz artırdık
      child: Row(
        children: [
          SizedBox(
            width: 40,
            child: Checkbox(
              value: isSelected,
              onChanged: (_) => _toggleSelection(item),
              activeColor: context.colors.primary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              item.personelAd ?? '-',
              style: context.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w700, // Daha belirgin (Bold)
                color: context.colors.onSurface,
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              item.gorevTanim ?? '-',
              style: context.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w700, // Orta kalınlık
                color: context.colors.onSurface,
              ),
            ),
          ),
          SizedBox(
            width: 48,
            child: IconButton(
              onPressed: () => _showTransferDialog(context, [item]),
              icon: const Icon(Icons.more_vert_rounded),
              color: context.colors.primary,
              tooltip: 'İşlemler',
            ),
          ),
        ],
      ),
    );
  }

  void _showTransferDialog(
    BuildContext context,
    List<PersonnelModel> personnel,
  ) {
    DateTime selectedDate = DateTime.now();

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => Dialog(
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
                  color: Colors.black.withOpacity(0.15),
                  blurRadius: 30,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Header Section
                Container(
                  padding: const EdgeInsets.fromLTRB(28, 28, 28, 20),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: context.colors.primary.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Icon(
                          Icons.auto_awesome_motion_rounded,
                          color: context.colors.primary,
                          size: 28,
                        ),
                      ),
                      const SizedBox(width: 20),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Aktarım Süreci',
                              style: context.textTheme.headlineSmall?.copyWith(
                                fontWeight: FontWeight.w800,
                                color: context.colors.onSurface,
                                letterSpacing: -0.5,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${personnel.length} personel için rapor tarihi belirleyin.',
                              style: context.textTheme.bodyMedium?.copyWith(
                                color: context.colors.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.close_rounded),
                        style: IconButton.styleFrom(
                          backgroundColor: context.colors.surfaceVariant
                              .withOpacity(0.3),
                          padding: const EdgeInsets.all(8),
                        ),
                      ),
                    ],
                  ),
                ),
                const Divider(indent: 28, endIndent: 28, height: 1),

                // Content Section
                Padding(
                  padding: const EdgeInsets.all(28),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'İşlem Gerçekleşme Tarihi',
                        style: context.textTheme.labelLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: context.colors.primary,
                        ),
                      ),
                      const SizedBox(height: 12),
                      InkWell(
                        onTap: () async {
                          final date = await showDatePicker(
                            context: context,
                            initialDate: selectedDate,
                            firstDate: DateTime(2020),
                            lastDate: DateTime(2100),
                            builder: (context, child) {
                              return Theme(
                                data: Theme.of(context).copyWith(
                                  colorScheme: context.colors.copyWith(
                                    primary: context.colors.primary,
                                  ),
                                ),
                                child: child!,
                              );
                            },
                          );
                          if (date != null) {
                            setDialogState(() => selectedDate = date);
                          }
                        },
                        borderRadius: BorderRadius.circular(16),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 18,
                          ),
                          decoration: BoxDecoration(
                            color: context.colors.surfaceVariant.withOpacity(
                              0.2,
                            ),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: context.colors.outlineVariant,
                            ),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.calendar_today_rounded,
                                size: 20,
                                color: context.colors.primary,
                              ),
                              const SizedBox(width: 14),
                              Text(
                                '${selectedDate.day.toString().padLeft(2, '0')}.${selectedDate.month.toString().padLeft(2, '0')}.${selectedDate.year}',
                                style: context.textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: context.colors.onSurface,
                                ),
                              ),
                              const Spacer(),
                              Icon(
                                Icons.keyboard_arrow_down_rounded,
                                color: context.colors.onSurfaceVariant,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Action Bar
                Container(
                  padding: const EdgeInsets.fromLTRB(28, 0, 28, 28),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextButton(
                          onPressed: () => Navigator.pop(context),
                          style: TextButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                          child: Text(
                            'Vazgeç',
                            style: TextStyle(
                              color: context.colors.onSurfaceVariant,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        flex: 2,
                        child: ElevatedButton(
                          onPressed: () {
                            for (var p in personnel) {
                              widget.viewModel.addAllPersonnel([
                                p.copyWith(
                                  tarih: selectedDate.toIso8601String(),
                                ),
                              ]);
                            }
                            Navigator.pop(context);
                            Navigator.pop(context);
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: context.colors.primary,
                            foregroundColor: context.colors.onPrimary,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            elevation: 8,
                            shadowColor: context.colors.primary.withOpacity(
                              0.4,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.done_all_rounded, size: 20),
                              const SizedBox(width: 10),
                              Text(
                                'Aktarımı Başlat',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFooter(BuildContext context) => const SizedBox(height: 16);

  Widget _buildActionButton(
    BuildContext context, {
    required IconData icon,
    required String label,
    required VoidCallback? onPressed,
    bool isPrimary = true,
  }) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 400),
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: Icon(icon, size: 18),
        label: Text(label, overflow: TextOverflow.ellipsis, maxLines: 1),
        style: ElevatedButton.styleFrom(
          backgroundColor: isPrimary
              ? context.colors.primary
              : context.colors.primaryContainer.withOpacity(0.3),
          foregroundColor: isPrimary
              ? context.colors.onPrimary
              : context.colors.primary,
          elevation: 0,
          minimumSize: const Size(120, 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: isPrimary
                ? BorderSide.none
                : BorderSide(color: context.colors.primary.withOpacity(0.5)),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        ),
      ),
    );
  }

  void _toggleSelection(PersonnelModel item) {
    setState(() {
      if (_selectedPersonnel.any((p) => p.personelId == item.personelId)) {
        _selectedPersonnel.removeWhere((p) => p.personelId == item.personelId);
      } else {
        _selectedPersonnel.add(item);
      }
    });
  }

  void _toggleAll(bool? val) {
    setState(() {
      if (val == true) {
        _selectedPersonnel = List.from(_filteredList);
      } else {
        _selectedPersonnel = [];
      }
    });
  }

  Future<void> _addNewPersonnel() async {
    if (_nameController.text.isEmpty || _selectedRole == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Lütfen isim ve görev seçiniz.')),
      );
      return;
    }

    setState(() => _isAdding = true);
    final newPersonnel = PersonnelModel(
      personelAd: _nameController.text,
      gorevId: _selectedRole?.gorevId,
      aktif: 1,
    );

    final success = await widget.viewModel.addPersonnelToSystem(newPersonnel);
    if (success) {
      _nameController.clear();
      await widget.viewModel.fetchAllPersonnelProcedure();
      if (mounted) {
        setState(() => _isAdding = false);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Personel sisteme başarıyla eklendi.')),
        );
      }
    } else {
      if (mounted) {
        setState(() => _isAdding = false);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Personel eklenirken hata oluştu.')),
        );
      }
    }
  }

  void _transferSelected() {
    _showTransferDialog(context, _selectedPersonnel);
  }
}
