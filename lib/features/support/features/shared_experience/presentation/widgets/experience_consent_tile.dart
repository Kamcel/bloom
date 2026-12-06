import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:flutter/material.dart';

/// The explicit consent. Never ticked by default.
class ExperienceConsentTile extends StatelessWidget {
  const ExperienceConsentTile({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: context.colors.card,
        borderRadius: AppRadius.cardAll,
        border: Border.all(
          color: value ? context.colors.primary : Colors.transparent,
          width: 1.5,
        ),
      ),
      child: CheckboxListTile(
        value: value,
        onChanged: (checked) => onChanged(checked ?? false),
        controlAffinity: ListTileControlAffinity.leading,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.standard,
          vertical: AppSpacing.tight,
        ),
        title: Text(
          'I’d like to share this story in Bloom’s Shared experiences. '
          'I understand it will be reviewed first, shown to other women as '
          'described above, and that sharing is entirely optional.',
          style: context.text.bodySmall?.copyWith(height: 1.5),
        ),
      ),
    );
  }
}
