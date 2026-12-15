import 'package:bloom/core/errors/bloom_error_message.dart';
import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/core/widgets/app_button.dart';
import 'package:flutter/material.dart';

class AppErrorView extends StatelessWidget {
  const AppErrorView({
    super.key,
    required this.message,
    this.title = 'Something went wrong',
    this.onRetry,
    this.retryLabel = 'Try again',
    this.imageHeight = 180,
    this.padding = const EdgeInsets.all(AppSpacing.section),
  });

  final String title;
  final String message;
  final VoidCallback? onRetry;
  final String retryLabel;
  final double imageHeight;
  final EdgeInsetsGeometry padding;

  static const String _image = 'assets/images/state_images/bloom_error.webp';

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final safeMessage = BloomErrorMessage.fromMessage(message);

    return Center(
      child: Padding(
        padding: padding,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(_image, height: imageHeight, fit: BoxFit.contain),
            const SizedBox(height: AppSpacing.group),
            Text(
              title,
              textAlign: TextAlign.center,
              style: context.text.titleLarge,
            ),
            const SizedBox(height: AppSpacing.tight),
            Text(
              safeMessage,
              textAlign: TextAlign.center,
              style: context.text.bodyMedium?.copyWith(
                color: colors.textSecondary,
              ),
            ),
            if (onRetry != null) ...[
              const SizedBox(height: AppSpacing.group),
              AppButton(label: retryLabel, onPressed: onRetry, width: 220),
            ],
          ],
        ),
      ),
    );
  }
}
