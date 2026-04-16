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
              color: context.colors.onSurface.withValues(
                alpha: AppConstants.opacityHigh,
              ),
              fontWeight: FontWeight.bold,
              letterSpacing: 1.5,
              fontSize: context.dynamicFontSize(12),
            ),
          ),
        ),
        context.verticalSpaceLow,
        TextField(
          controller: controller,
          obscureText: isPassword && !isPasswordVisible,
          textInputAction: textInputAction,
          onSubmitted: onSubmitted,
          style: context.textTheme.bodyMedium?.copyWith(
            color: context.colors.onSurface,
            fontSize: context.dynamicFontSize(16),
          ),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: context.textTheme.bodyMedium?.copyWith(
              color: context.colors.onSurface.withValues(
                alpha: AppConstants.opacityHint,
              ),
              fontSize: context.dynamicFontSize(14),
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
              color: context.colors.onSurface.withValues(
                alpha: AppConstants.opacityMedium,
              ),
              size: context.dynamicHeight(0.025),
            ),
            suffixIcon: isPassword
                ? IconButton(
                    icon: Icon(
                      isPasswordVisible
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      color: context.colors.onSurface.withValues(
                        alpha: AppConstants.opacityMedium,
                      ),
                      size: context.dynamicHeight(0.025),
                    ),
                    onPressed: onSuffixIconTap,
                  )
                : null,
            contentPadding: EdgeInsets.symmetric(
              horizontal: context.normalValue,
              vertical: context.dynamicHeight(0.018),
            ),
          ),
        ),
      ],
    );
  }
}
