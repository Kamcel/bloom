import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/support/widgets/support_destination.dart';
import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class SupportAssessmentCard extends StatelessWidget {
  const SupportAssessmentCard({
    super.key,
    required this.onTap,
    required this.imageUrl,
  });

  final VoidCallback onTap;
  final String imageUrl;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    const destination = SupportDestination.assessment;

    return Material(
      color: context.colors.primarySoft.withValues(alpha: 0.3),
      borderRadius: AppRadius.cardAll,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.group),
          child: Row(
            children: [
              Expanded(
                flex: 1,
                child: Image.asset(
                  imageUrl,
                  height: 200,
                  width: 200,
                  fit: BoxFit.contain,
                ),
              ),
              const SizedBox(width: AppSpacing.standard),
              Expanded(
                flex: 2,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      destination.title(context),
                      style: context.text.headlineSmall,
                    ),
                    const SizedBox(height: AppSpacing.tight),
                    Text(
                      l10n.supportAssessmentDescription,
                      style: context.text.bodySmall?.copyWith(height: 1.5),
                    ),
                    const SizedBox(height: AppSpacing.standard),
                    FilledButton(
                      onPressed: onTap,
                      child: Text(
                        l10n.supportAssessmentButton,
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
