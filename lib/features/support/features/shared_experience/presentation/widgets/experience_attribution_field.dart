import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/support/features/shared_experience/data/models/experience_attribution.dart';
import 'package:bloom/features/support/features/shared_experience/utils/experience_constants.dart';
import 'package:flutter/material.dart';

/// Anonymous or a chosen display name. Must sit inside a Form (the name box
/// validates itself).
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
    final isNamed = attribution == ExperienceAttribution.named;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SegmentedButton<ExperienceAttribution>(
          showSelectedIcon: false,
          segments: const [
            ButtonSegment(
              value: ExperienceAttribution.anonymous,
              icon: Icon(Icons.visibility_off_outlined),
              label: Text('Anonymous'),
            ),
            ButtonSegment(
              value: ExperienceAttribution.named,
              icon: Icon(Icons.badge_outlined),
              label: Text('Display name'),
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
            decoration: const InputDecoration(
              hintText: 'A first name or nickname',
            ),
            validator: (value) => value == null || value.trim().isEmpty
                ? 'Add a display name, or choose Anonymous.'
                : null,
          ),
        Text(
          isNamed
              ? 'Please don’t use your full name.'
              : 'Your story will be shown as “Anonymous”.',
          style: context.text.bodySmall?.copyWith(
            color: context.colors.textSecondary,
          ),
        ),
      ],
    );
  }
}
