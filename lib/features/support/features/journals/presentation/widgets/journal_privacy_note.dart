import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:flutter/material.dart';

class JournalPrivacyNote extends StatelessWidget {
  const JournalPrivacyNote({
    super.key,
    this.message = 'Only you can see this entry.',
  });

  final String message;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          Icons.lock_outline_rounded,
          size: 16,
          color: context.colors.textSecondary,
        ),
        const SizedBox(width: AppSpacing.tight),
        Text(message, style: context.text.bodySmall),
      ],
    );
  }
}
