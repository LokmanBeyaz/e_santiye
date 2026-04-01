import 'package:flutter/material.dart';
import 'package:e_santiye/core/extensions/responsive_helper.dart';

class LoginButton extends StatelessWidget {
  const LoginButton({
    super.key,
    required this.isLoading,
    required this.onPressed,
  });

  final bool isLoading;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: context.dynamicHeight(0.065), // Responsive yükseklik (%6.5)
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          shadowColor: context.colors.primary.withValues(alpha: 0.5),
        ),
        child: isLoading
            ? SizedBox(
                height: context.dynamicHeight(0.03),
                width: context.dynamicHeight(0.03),
                child: CircularProgressIndicator(
                  color: context.colors.surface,
                  strokeWidth: 2,
                ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Giriş Yap',
                    style: context.textTheme.titleMedium?.copyWith(
                      color: context.colors.surface,
                      fontWeight: FontWeight.bold,
                      fontSize: context
                          .dynamicWidth(0.04)
                          .clamp(14, 18), // Responsive Font
                    ),
                  ),
                  SizedBox(width: context.lowValue),
                  Icon(
                    Icons.arrow_forward_rounded,
                    size: context.dynamicHeight(0.025), // Responsive Icon
                    color: context.colors.surface,
                  ),
                ],
              ),
      ),
    );
  }
}
