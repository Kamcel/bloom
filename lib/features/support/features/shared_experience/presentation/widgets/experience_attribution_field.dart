import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/support/features/shared_experience/data/models/experience_attribution.dart';
import 'package:bloom/features/support/features/shared_experience/utils/experience_constants.dart';
import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class ExperienceAttributionField extends StatelessWidget {
  const ExperienceAttributionField({
    super.key,
    required this.attribution,
    required this.onChanged,
    required this.nameController,
  });

  final ExperienceAttribution attribution;
  final ValueChanged<ExperienceAttribution> onChanged;
  final TextEditingController nameController;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isNamed = attribution == ExperienceAttribution.named;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SegmentedButton<ExperienceAttribution>(
          showSelectedIcon: false,
          segments: [
            ButtonSegment(
              value: ExperienceAttribution.anonymous,
              icon: const Icon(Icons.visibility_off_outlined),
              label: Text(l10n.experienceAttributionAnonymous),
            ),
            ButtonSegment(
              value: ExperienceAttribution.named,
              icon: const Icon(Icons.badge_outlined),
              label: Text(l10n.experienceAttributionNamed),
            ),
          ],
          selected: {attribution},
          onSelectionChanged: (selection) => onChanged(selection.first),
        ),
        const SizedBox(height: AppSpacing.tight),
        if (isNamed)
          TextFormField(
            controller: nameController,
            maxLength: kExperienceNameMax,
            textCapitalization: TextCapitalization.words,
            decoration: InputDecoration(hintText: l10n.experienceFormNameHint),
            validator: (value) => value == null || value.trim().isEmpty
                ? l10n.experienceFormNameError
                : null,
          ),
        Text(
          isNamed
              ? l10n.experienceFormNamedPrivacy
              : l10n.experienceFormAnonymousPrivacy,
          style: context.text.bodySmall?.copyWith(
            color: context.colors.textSecondary,
          ),
        ),
      ],
    );
  }
}
