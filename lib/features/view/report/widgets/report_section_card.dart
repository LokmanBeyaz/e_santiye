import 'package:e_santiye/core/extensions/responsive_helper.dart';
import 'package:flutter/material.dart';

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
        fontSize: context.dynamicFontSize(16),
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
    this.width = 1200.0,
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
      padding: EdgeInsets.only(bottom: context.normalValue),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(context.normalValue),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(context.radiusM),
          border: Border.all(
            color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.1),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.03),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildHeader(context),
            context.verticalSpaceNormal,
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
          context.horizontalSpaceLow,
          _buildAddButton(context),
        ],
      ],
    );
  }

  Widget _buildAddButton(BuildContext context) {
    final theme = Theme.of(context);
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: widget.onAddPressed,
        borderRadius: BorderRadius.circular(context.radiusS),
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: context.isMobile ? 12 : 16,
            vertical: context.isMobile ? 6 : 10,
          ),
          decoration: BoxDecoration(
            color: theme.colorScheme.primary.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(context.radiusS),
            border: Border.all(
              color: theme.colorScheme.primary.withValues(alpha: 0.2),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.add_rounded,
                size: context.isMobile ? 18 : 22,
                color: theme.colorScheme.primary,
              ),
              const SizedBox(width: 4),
              Text(
                'EKLE',
                style: theme.textTheme.labelLarge?.copyWith(
                  color: theme.colorScheme.primary,
                  fontWeight: FontWeight.bold,
                  fontSize: context.dynamicFontSize(12),
                  letterSpacing: 0.5,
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
        // Kartın içindeki net genişlik
        final double availableWidth = constraints.maxWidth;
        
        // Cihaz tipine göre hedef genişlik (Master Responsive)
        double targetWidth;
        if (context.isDesktop) {
          targetWidth = availableWidth; // Masaüstünde tam yayıl
        } else if (context.isTablet) {
          targetWidth = availableWidth; // Tablette tam yayıl
        } else {
          targetWidth = widget.width; // Mobilde belirlenen genişliği koru (yatay kaydırma için)
        }

        return SizedBox(
          height: context.dynamicHeight(0.38).clamp(300.0, 550.0), // Responsive yükseklik sınırı
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            child: SizedBox(
              width: targetWidth,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // --- Başlıklar ---
                  if (widget.tableHeader != null) ...[
                    widget.tableHeader!,
                    Divider(height: 1, thickness: 0.5, color: context.colors.outlineVariant),
                    context.verticalSpaceLow,
                  ],


                  // --- İçerik: Hem yatay hem dikey kaydırmaya dahil ---
                  Expanded(
                    child: Scrollbar(
                      controller: _verticalController,
                      thumbVisibility: true,
                      thickness: 4,
                      radius: Radius.circular(context.radiusS),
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
        );
      },
    );
  }
}
