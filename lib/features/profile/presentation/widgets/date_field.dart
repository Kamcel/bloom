import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/core/utils/date_util.dart';
import 'package:bloom/features/profile/presentation/utils/profile_l10n.dart';
import 'package:bloom/features/tools/phr/presentation/widgets/phr_ui.dart';
import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

class DateField extends StatelessWidget {
  const DateField({super.key, required this.value, required this.onTap});

  final DateTime? value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final date = value;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(kPhrControlRadius),
      child: InputDecorator(
        decoration: InputDecoration(
          prefixIcon: PhosphorIcon(
            PhosphorIconsRegular.cake,
            color: context.colors.icon,
          ),
        ),
        child: Text(
          date == null
              ? context.profileL10n.profileSelectDate
              : date.dateFormat(),
          style: context.text.bodyLarge?.copyWith(
            color: date == null ? context.colors.textSecondary : null,
          ),
        ),
      ),
    );
  }
}
