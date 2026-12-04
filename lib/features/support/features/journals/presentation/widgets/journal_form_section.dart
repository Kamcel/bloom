import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:flutter/material.dart';

/// A small label above a form field, with the standard gaps.
class JournalFormSection extends StatelessWidget {
  const JournalFormSection({
    super.key,
    required this.label,
    required this.child,
  });

  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: context.text.titleSmall),
        const SizedBox(height: AppSpacing.tight),
        child,
        const SizedBox(height: AppSpacing.standard),
      ],
    );
  }
}
