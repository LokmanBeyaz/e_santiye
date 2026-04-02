import 'package:flutter/material.dart';
import 'package:e_santiye/core/constants/app_constants.dart';

/// Genel Liste Bölümü Başlığı
class SectionHeader extends StatelessWidget {
  final String title;
  const SectionHeader({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: Theme.of(context).textTheme.titleMedium?.copyWith(
        fontWeight: FontWeight.bold,
        color: Theme.of(context).colorScheme.onSurface,
      ),
    );
  }
}

/// Tablo Görünümlü Kart Yapısı
class ReportSectionCard extends StatefulWidget {
  final String title;
  final Widget content;
  final Widget? tableHeader;
  final VoidCallback? onAddPressed;
  final bool isScrollable;
  final double width;

  const ReportSectionCard({
    super.key,
    required this.title,
    required this.content,
    this.tableHeader,
    this.onAddPressed,
    this.isScrollable = true,
    this.width = 600.0,
  });

  @override
  State<ReportSectionCard> createState() => _ReportSectionCardState();
}

class _ReportSectionCardState extends State<ReportSectionCard> {
  late final ScrollController _verticalController;

  @override
  void initState() {
    super.initState();
    _verticalController = ScrollController();
  }

  @override
  void dispose() {
    _verticalController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: Theme.of(context).colorScheme.outlineVariant,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildHeader(context),
            const SizedBox(height: 16),
            _buildScrollableContent(context),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(child: SectionHeader(title: widget.title)),
        if (widget.onAddPressed != null) ...[
          const SizedBox(width: 8),
          _buildAddButton(context),
        ],
      ],
    );
  }

  Widget _buildAddButton(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: widget.onAddPressed,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: Theme.of(context).colorScheme.primary.withOpacity(0.2),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.add_circle_outline_rounded,
                size: 16,
                color: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(width: 6),
              Text(
                'EKLE',
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: Theme.of(context).colorScheme.primary,
                  fontWeight: FontWeight.bold,
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildScrollableContent(BuildContext context) {
    if (!widget.isScrollable) {
      return widget.content;
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        return SizedBox(
          height: 300,
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            child: IntrinsicWidth(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minWidth: constraints.maxWidth - 32,
                ),
                child: ConstrainedBox(
                  constraints: BoxConstraints(minWidth: widget.width),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Başlıklar: Yatay kaydırmaya dahil, dikey kaydırma dışında (Sticky)
                      // Kaydırma çubuğu payı (4px) eklenerek veri satırlarıyla tam hizalama sağlandı
                      if (widget.tableHeader != null) ...[
                        Padding(
                          padding: const EdgeInsets.only(right: 4),
                          child: widget.tableHeader!,
                        ),
                        const Divider(height: 1, thickness: 0.5),
                        const SizedBox(height: 4),
                      ],
                      // Veriler: Hem yatay hem dikey kaydırmaya dahil
                      Expanded(
                        child: Scrollbar(
                          controller: _verticalController,
                          thumbVisibility: true,
                          thickness: 4,
                          radius: const Radius.circular(
                            AppConstants.borderRadiusSmall,
                          ),
                          child: SingleChildScrollView(
                            controller: _verticalController,
                            physics: const BouncingScrollPhysics(),
                            child: widget.content,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
