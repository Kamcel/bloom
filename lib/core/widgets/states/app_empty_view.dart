import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/core/widgets/app_button.dart';
import 'package:flutter/material.dart';

class AppEmptyView extends StatelessWidget {
  const AppEmptyView({
    super.key,
    required this.title,
    required this.message,
    this.actionLabel,
    this.onAction,
    this.imageHeight = 180,
    this.padding = const EdgeInsets.all(AppSpacing.section),
  }) : assert(
         (actionLabel == null && onAction == null) ||
             (actionLabel != null && onAction != null),
         'actionLabel and onAction must be provided together.',
       );

  final String title;
  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;
  final double imageHeight;
  final EdgeInsetsGeometry padding;

  static const String _image = 'assets/images/state_images/bloom_empty.webp';

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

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
              message,
              textAlign: TextAlign.center,
              style: context.text.bodyMedium?.copyWith(
                color: colors.textSecondary,
              ),
            ),
            if (actionLabel != null) ...[
              const SizedBox(height: AppSpacing.group),
              AppButton(label: actionLabel!, onPressed: onAction, width: 220),
            ],
          ],
        ),
      ),
    );
  }
}
