import 'package:bloom/core/theme/app_dimension.dart';
import 'package:flutter/material.dart';

class AppButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isEnabled;
  final double? width;
  final Widget? icon;
  final Color? backgroundColor;
  final Color? foregroundColor;

  const AppButton({
    super.key,
    required this.label,
    this.onPressed,
    this.isLoading = false,
    this.isEnabled = true,
    this.width,
    this.icon,
    this.backgroundColor,
    this.foregroundColor,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final buttonBackground = backgroundColor ?? colors.primary;
    final buttonForeground = foregroundColor ?? colors.onPrimary;

    final bool isInteractive = isEnabled && !isLoading;

    return SizedBox(
      width: width ?? double.infinity,
      height: AppSize.buttonLarge,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: buttonBackground,
          foregroundColor: buttonForeground,
          disabledBackgroundColor: buttonBackground.withValues(alpha: 0.5),
          disabledForegroundColor: buttonForeground.withValues(alpha: 0.6),
          minimumSize: Size(width ?? double.infinity, AppSize.buttonLarge),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(999),
          ),
        ),
        onPressed: isInteractive ? onPressed : null,
        child: _buildChild(buttonForeground, textTheme),
      ),
    );
  }

  Widget _buildChild(Color buttonForeground, TextTheme textTheme) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 200),
      child: isLoading
          ? SizedBox(
              key: const ValueKey('loading'),
              width: AppSpacing.group - 2,
              height: AppSpacing.group - 2,
              child: CircularProgressIndicator(
                strokeWidth: 2.5,
                color: buttonForeground,
              ),
            )
          : Row(
              key: const ValueKey('content'),
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  label,
                  style: textTheme.titleLarge?.copyWith(
                    color: buttonForeground,
                  ),
                ),
                if (icon != null) ...[
                  const SizedBox(width: AppSpacing.tight),
                  icon!,
                ],
              ],
            ),
    );
  }
}
