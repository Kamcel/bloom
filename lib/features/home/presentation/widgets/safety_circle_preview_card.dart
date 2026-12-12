import 'package:bloom/core/theme/app_colors.dart';
import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/home/presentation/widgets/home_card.dart';
import 'package:bloom/features/profile/presentation/widgets/profile_display.dart';

import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

/// "Do you need to talk to someone?" with the people she has saved shown as
/// overlapping initials.
///
/// Pass only the names of contacts that are visible (not hidden). Hidden
/// contacts shouldn't show up here.
class SafetyCirclePreviewCard extends StatelessWidget {
  const SafetyCirclePreviewCard({
    super.key,
    required this.contactNames,
    required this.onTap,
  });

  final List<String> contactNames;
  final VoidCallback onTap;

  static const int _maxShown = 3;

  @override
  Widget build(BuildContext context) {
    final hasPeople = contactNames.isNotEmpty;

    return HomeCard(
      onTap: onTap,
      color: AppColor.mintGreen,
      semanticLabel: hasPeople
          ? 'Do you need to talk to someone? Check your trusted circle. '
                '${contactNames.length} saved.'
          : 'Do you need to talk to someone? Add people you can count on.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Do you need to talk to someone?',
            style: context.text.titleLarge?.copyWith(
              color: HomeInk.text,
              fontWeight: FontWeight.w700,
              height: 1.2,
            ),
          ),
          SizedBox(height: AppSpacing.tight),
          Text(
            hasPeople
                ? 'Check your trusted circle'
                : 'Add people you can count on',
            style: context.text.bodyMedium?.copyWith(color: HomeInk.soft),
          ),
          SizedBox(height: AppSpacing.standard),
          Row(
            children: [
              _Faces(names: contactNames, maxShown: _maxShown),
              SizedBox(width: AppSpacing.standard),
              HomePill(
                label: hasPeople ? 'Reach out' : 'Add someone',
                icon: hasPeople
                    ? PhosphorIconsRegular.phone
                    : PhosphorIconsRegular.plus,
                foreground: HomeInk.text,
                background: HomeInk.frost,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Faces extends StatelessWidget {
  const _Faces({required this.names, required this.maxShown});

  final List<String> names;
  final int maxShown;

  static const double _size = 38;
  static const double _overlap = 24;

  // Pastels from the same palette, with black initials, so they read on the
  // mint card in light and dark mode.
  static const _tints = [
    AppColor.pastelPink,
    AppColor.paleLilac,
    AppColor.softPurple,
  ];

  @override
  Widget build(BuildContext context) {
    if (names.isEmpty) {
      return Container(
        width: _size,
        height: _size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: HomeInk.frost,
        ),
        child: const Center(
          child: PhosphorIcon(
            PhosphorIconsRegular.userPlus,
            size: 18,
            color: HomeInk.text,
          ),
        ),
      );
    }

    final shown = names.take(maxShown).toList();
    final extra = names.length - shown.length;
    final count = shown.length + (extra > 0 ? 1 : 0);

    return SizedBox(
      height: _size,
      width: _size + (count - 1) * _overlap,
      child: Stack(
        children: [
          for (var i = 0; i < shown.length; i++)
            Positioned(
              left: i * _overlap,
              child: _Face(
                color: _tints[i % _tints.length],
                label: initialsFor(shown[i]),
              ),
            ),
          if (extra > 0)
            Positioned(
              left: shown.length * _overlap,
              child: _Face(color: Colors.white, label: '+$extra'),
            ),
        ],
      ),
    );
  }
}

class _Face extends StatelessWidget {
  const _Face({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: _Faces._size,
      height: _Faces._size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color,
        // Same colour as the card, so overlapping faces get a clean gap
        // instead of a visible outline.
        border: Border.all(color: AppColor.mintGreen, width: 2.5),
      ),
      child: Center(
        child: Text(
          label,
          style: context.text.labelMedium?.copyWith(
            color: HomeInk.text,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}
