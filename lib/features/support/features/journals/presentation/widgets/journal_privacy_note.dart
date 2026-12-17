import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class JournalPrivacyNote extends StatelessWidget {
  const JournalPrivacyNote({super.key, this.message});

  final String? message;

  @override
  Widget build(BuildContext context) {
    final displayedMessage =
        message ?? AppLocalizations.of(context)!.journalOnlyYou;

    return Row(
      children: [
        Icon(
          Icons.lock_outline_rounded,
          size: 16,
          color: context.colors.textSecondary,
        ),
        const SizedBox(width: AppSpacing.tight),
        Expanded(child: Text(displayedMessage, style: context.text.bodySmall)),
      ],
    );
  }
}
