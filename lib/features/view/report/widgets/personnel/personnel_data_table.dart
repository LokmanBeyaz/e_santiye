import 'package:flutter/material.dart';
import 'package:e_santiye/core/models/report/personnel_model.dart';
import 'package:e_santiye/core/extensions/responsive_helper.dart';

/// [PersonnelDataTable] - Personel listesini responsive bir tablo yapısında sunar.
class PersonnelDataTable extends StatelessWidget {
  final List<PersonnelModel> list;
  final List<PersonnelModel> selectedPersonnel;
  final List<PersonnelModel> alreadyAddedPersonnel;
  final Function(PersonnelModel) onToggleSelection;
  final Function(bool?) onToggleAll;
  final Function(PersonnelModel) onShowTransferDialog;
  final bool isLoading;

  const PersonnelDataTable({
    super.key,
    required this.list,
    required this.selectedPersonnel,
    required this.alreadyAddedPersonnel,
    required this.onToggleSelection,
    required this.onToggleAll,
    required this.onShowTransferDialog,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    if (isLoading && list.isEmpty) {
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
          padding: const EdgeInsets.all(40),
          child: Text(
            'Personel bulunamadı.',
            style: context.textTheme.bodyMedium,
          ),
        ),
      );
    }

    return Container(
      constraints: const BoxConstraints(maxHeight: 450), // Maksimum yükseklik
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
              width: context.isMobile
                  ? 600
                  : constraints.maxWidth.clamp(800, 1500),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _buildTableHeader(context), // Sabit Başlık
                  Flexible(
                    child: ListView.builder(
                      itemCount: list.length,
                      itemBuilder: (context, index) {
                        final item = list[index];
                        final isSelected = selectedPersonnel.any(
                          (p) => p.personelId == item.personelId,
                        );
                        final isAlreadyAdded = alreadyAddedPersonnel.any(
                          (p) => p.personelId == item.personelId,
                        );
                        return Column(
                          children: [
                            _buildTableRow(
                              context,
                              item,
                              isSelected,
                              isAlreadyAdded,
                            ),
                            const Divider(height: 1),
                          ],
                        );
                      },
                    ),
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
        color: context.colors.surfaceContainerHighest.withValues(alpha: 0.5),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 40,
            child: Checkbox(
              value: selectedPersonnel.length == list.length && list.isNotEmpty,
              onChanged: onToggleAll,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
          const Expanded(
            flex: 5,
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
    bool isAlreadyAdded,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
      color: isAlreadyAdded
          ? context.colors.surfaceContainerHighest.withValues(alpha: 0.2)
          : null,
      child: Row(
        children: [
          SizedBox(
            width: 40,
            child: Checkbox(
              value: isAlreadyAdded ? true : isSelected,
              onChanged: isAlreadyAdded ? null : (_) => onToggleSelection(item),
              activeColor: isAlreadyAdded
                  ? context.colors.outline
                  : context.colors.primary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
          Expanded(
            flex: 5,
            child: Wrap(
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 8,
              runSpacing: 4,
              children: [
                Text(
                  item.personelAd ?? '-',
                  style: context.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: isAlreadyAdded
                        ? context.colors.outline
                        : context.colors.onSurface,
                  ),
                ),
                if (isAlreadyAdded)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: context.colors.primary.withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(
                        color: context.colors.primary.withValues(alpha: 0.2),
                        width: 1,
                      ),
                    ),
                    child: Text(
                      'Aktarıldı',
                      style: context.textTheme.labelSmall?.copyWith(
                        color: context.colors.primary,
                        fontWeight: FontWeight.bold,
                        fontSize: 9,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              item.gorevTanim ?? '-',
              style: context.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w700,
                color: isAlreadyAdded
                    ? context.colors.outline
                    : context.colors.onSurface,
              ),
            ),
          ),
          SizedBox(
            width: 48,
            child: IconButton(
              onPressed: isAlreadyAdded
                  ? null
                  : () => onShowTransferDialog(item),
              icon: const Icon(Icons.more_vert_rounded),
              color: isAlreadyAdded
                  ? context.colors.outline
                  : context.colors.primary,
              tooltip: 'İşlemler',
            ),
          ),
        ],
      ),
    );
  }
}
