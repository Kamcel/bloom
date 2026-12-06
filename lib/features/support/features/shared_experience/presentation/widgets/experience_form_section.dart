import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:flutter/material.dart';

/// A label (and optional hint) above a form field, with the standard gaps.
class ExperienceFormSection extends StatelessWidget {
  const ExperienceFormSection({
    super.key,
    required this.label,
    required this.child,
    this.hint,
  });

  final String label;
  final String? hint;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: context.text.titleSmall),
        if (hint != null) ...[
          const SizedBox(height: 2),
          Text(
            hint!,
            style: context.text.bodySmall?.copyWith(
              color: context.colors.textSecondary,
            ),
          ),
        ],
        const SizedBox(height: AppSpacing.tight),
        child,
        const SizedBox(height: AppSpacing.group),
      ],
    );
  }
}
