import 'package:flutter/material.dart';
import 'package:e_santiye/core/extensions/responsive_helper.dart';

class ConfirmDialog extends StatelessWidget {
  final String title;
  final String message;
  final String confirmText;
  final String cancelText;
  final VoidCallback onConfirm;

  const ConfirmDialog({
    super.key,
    required this.title,
    required this.message,
    this.confirmText = 'Evet',
    this.cancelText = 'İptal',
    required this.onConfirm,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = context.theme.brightness == Brightness.dark;

    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: context.isMobile ? 450 : 600),
        child: Container(
          width: context.isMobile
              ? context.width * 0.9
              : (context.isTablet ? context.width * 0.6 : context.width * 0.4),
          padding: EdgeInsets.all(context.normalValue),
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF1E293B) : Colors.white,
            borderRadius: BorderRadius.circular(context.radiusL),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.2),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Icon
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: context.colors.primary.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.exit_to_app_rounded,
                  color: context.colors.primary,
                  size: context.isMobile ? 32 : 48,
                ),
              ),
              SizedBox(height: context.normalValue),

              // Title
              Text(
                title,
                textAlign: TextAlign.center,
                style: context.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  fontSize: context.dynamicFontSize(context.isMobile ? 20 : 24),
                ),
              ),
              SizedBox(height: context.lowValue),

              // Message
              Text(
                message,
                textAlign: TextAlign.center,
                style: context.textTheme.bodyMedium?.copyWith(
                  color: context.colors.onSurface.withValues(alpha: 0.6),
                  fontSize: context.dynamicFontSize(context.isMobile ? 14 : 16),
                ),
              ),
              SizedBox(height: context.mediumValue),

              // Buttons
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      style: OutlinedButton.styleFrom(
                        minimumSize: Size(
                          double.infinity,
                          context.isMobile ? 50 : 60,
                        ),
                        side: BorderSide(color: context.colors.primary),
                        foregroundColor: context.colors.primary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(context.radiusM),
                        ),
                      ),
                      child: Text(cancelText),
                    ),
                  ),
                  SizedBox(width: context.lowValue),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context); // Dialogu kapat
                        onConfirm(); // İşlemi çalıştır
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: context.colors.primary,
                        foregroundColor: Colors.white,
                        minimumSize: Size(
                          double.infinity,
                          context.isMobile ? 50 : 60,
                        ),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(context.radiusM),
                        ),
                      ),
                      child: Text(confirmText),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  static Future<bool?> show(
    BuildContext context, {
    required String title,
    required String message,
    required VoidCallback onConfirm,
  }) {
    return showDialog<bool>(
      context: context,
      builder: (context) =>
          ConfirmDialog(title: title, message: message, onConfirm: onConfirm),
    );
  }
}
