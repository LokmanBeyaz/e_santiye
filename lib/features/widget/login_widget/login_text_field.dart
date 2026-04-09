import 'package:flutter/material.dart';
import 'package:e_santiye/core/constants/app_constants.dart';
import 'package:e_santiye/core/extensions/responsive_helper.dart';

class LoginTextField extends StatelessWidget {
  const LoginTextField({
    super.key,
    required this.label,
    required this.hint,
    required this.icon,
    required this.controller,
    this.isPassword = false,
    this.isPasswordVisible = false,
    this.onSuffixIconTap,
    this.textInputAction = TextInputAction.next,
    this.onSubmitted,
  });

  final String label;
  final String hint;
  final IconData icon;
  final TextEditingController controller;
  final bool isPassword;
  final bool isPasswordVisible;
  final VoidCallback? onSuffixIconTap;
  final TextInputAction? textInputAction;
  final Function(String)? onSubmitted;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(left: context.lowValue),
          child: Text(
            label,
            style: context.textTheme.labelSmall?.copyWith(
              color: context.colors.onSurface.withOpacity(
                AppConstants.opacityHigh,
              ),
              fontWeight: FontWeight.bold,
              letterSpacing: 1.5,
              fontSize: context
                  .dynamicWidth(0.03)
                  .clamp(10, 13), // Responsive Font
            ),
          ),
        ),
        SizedBox(height: context.lowValue),
        TextField(
          controller: controller,
          obscureText: isPassword && !isPasswordVisible,
          textInputAction: textInputAction,
          onSubmitted: onSubmitted,
          style: context.textTheme.bodyMedium?.copyWith(
            color: context.colors.onSurface,
            fontSize: context.dynamicWidth(0.04).clamp(14, 16),
          ),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: context.textTheme.bodyMedium?.copyWith(
              color: context.colors.onSurface.withOpacity(
                AppConstants.opacityHint,
              ),
              fontSize: context.dynamicWidth(0.035).clamp(12, 14),
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(context.radiusM),
              borderSide: BorderSide(
                color: context.colors.onSurface.withValues(
                  alpha: AppConstants.opacityMedium,
                ),
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(context.radiusM),
              borderSide: BorderSide(
                color: context.colors.onSurface.withValues(
                  alpha: AppConstants.opacityMedium,
                ),
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(context.radiusM),
              borderSide: BorderSide(color: context.colors.primary, width: 2),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(context.radiusM),
              borderSide: BorderSide(color: context.colors.error),
            ),
            prefixIcon: Icon(
              icon,
              color: context.colors.onSurface.withOpacity(
                AppConstants.opacityMedium,
              ),
              size: context.dynamicHeight(0.025), // Responsive Icon
            ),
            suffixIcon: isPassword
                ? IconButton(
                    icon: Icon(
                      isPasswordVisible
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      color: context.colors.onSurface.withOpacity(
                        AppConstants.opacityMedium,
                      ),
                      size: context.dynamicHeight(0.025), // Responsive Icon
                    ),
                    onPressed: onSuffixIconTap,
                  )
                : null,
            contentPadding: EdgeInsets.symmetric(
              horizontal: context.normalValue,
              vertical: context.dynamicHeight(0.015),
            ),
          ),
        ),
      ],
    );
  }
}
