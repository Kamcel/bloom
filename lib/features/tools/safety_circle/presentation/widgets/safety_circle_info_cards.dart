import 'package:bloom/core/theme/app_colors.dart';
import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/tools/safety_circle/data/models/safety_circle_contact.dart';
import 'package:bloom/features/tools/safety_circle/presentation/widgets/safety_circle_ui.dart';

import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

/// Top of the screen. The two most important actions, never inside a menu.
///
/// Both are plain buttons. Nothing dials or searches until she taps.
class SafetyCircleEmergencyCard extends StatelessWidget {
  const SafetyCircleEmergencyCard({
    super.key,
    required this.hospital,
    required this.onViewHospital,
    required this.onFindHospital,
  });

  /// The saved, visible hospital, if any.
  final SafetyCircleContact? hospital;
  final VoidCallback onViewHospital;
  final VoidCallback onFindHospital;

  @override
  Widget build(BuildContext context) {
    final saved = hospital;
    final phone = saved?.phoneNumber;

    return Container(
      padding: EdgeInsets.all(AppSpacing.standard),
      decoration: BoxDecoration(
        color: context.colors.primarySoft,
        borderRadius: BorderRadius.circular(AppRadius.feature),
        border: Border.all(
          color: context.colors.primary.withValues(alpha: 0.2),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Need help now?', style: context.text.titleLarge),
          SizedBox(height: AppSpacing.tight),
          Text(
            saved == null
                ? 'Find a hospital or maternity clinic near you.'
                : 'Reach your saved hospital, or find another one.',
            style: context.text.bodyMedium?.copyWith(
              color: context.colors.textSecondary,
            ),
          ),
          SizedBox(height: AppSpacing.standard),
          if (saved != null && phone != null)
            _BigButton(
              icon: PhosphorIconsFill.phone,
              label: 'Call ${saved.name}',
              filled: true,
              onTap: () => callNumber(context, phone),
            )
          else if (saved != null)
            _BigButton(
              icon: PhosphorIconsRegular.firstAid,
              label: 'View ${saved.name}',
              filled: true,
              onTap: onViewHospital,
            )
          else
            _BigButton(
              icon: PhosphorIconsRegular.mapPin,
              label: 'Find a hospital',
              filled: true,
              onTap: onFindHospital,
            ),
          if (saved != null) ...[
            SizedBox(height: AppSpacing.tight),
            _BigButton(
              icon: PhosphorIconsRegular.mapPin,
              label: 'Find a hospital',
              filled: false,
              onTap: onFindHospital,
            ),
          ],
        ],
      ),
    );
  }
}

class _BigButton extends StatelessWidget {
  const _BigButton({
    required this.icon,
    required this.label,
    required this.filled,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool filled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final text = Text(label, maxLines: 1, overflow: TextOverflow.ellipsis);
    final leading = PhosphorIcon(icon, size: 22);

    return SizedBox(
      width: double.infinity,
      height: kScButtonHeight,
      child: filled
          ? FilledButton.icon(onPressed: onTap, icon: leading, label: text)
          : OutlinedButton.icon(onPressed: onTap, icon: leading, label: text),
    );
  }
}

/// Shown only while nothing is saved yet. Explains the idea, asks for nothing.
class SafetyCircleIntroCard extends StatelessWidget {
  const SafetyCircleIntroCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppSpacing.standard),
      decoration: BoxDecoration(
        color: context.colors.card,
        borderRadius: AppRadius.cardAll,
        border: Border.all(color: AppColor.mutedRose.withValues(alpha: 0.18)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: AppColor.mutedRose.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(kScControlRadius),
            ),
            child: Center(
              child: PhosphorIcon(
                PhosphorIconsRegular.heart,
                color: AppColor.mutedRose,
                size: 22,
              ),
            ),
          ),
          SizedBox(width: AppSpacing.standard),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('People you can turn to', style: context.text.titleMedium),
                SizedBox(height: AppSpacing.tight),
                Text(
                  'Save the people and places you’d want to reach if you ever '
                  'need support. It’s all optional, and you can come back to '
                  'it any time.',
                  style: context.text.bodyMedium?.copyWith(
                    color: context.colors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Plain-language boundaries from the product brief. Always visible, calm in
/// tone, no diagnosis and no reassurance about symptoms.
class SafetyCircleSafetyNote extends StatelessWidget {
  const SafetyCircleSafetyNote({super.key});

  @override
  Widget build(BuildContext context) {
    final body = context.text.bodyMedium?.copyWith(
      color: context.colors.textSecondary,
    );

    return Container(
      padding: EdgeInsets.all(AppSpacing.standard),
      decoration: BoxDecoration(
        color: context.colors.card,
        borderRadius: AppRadius.cardAll,
        border: Border.all(
          color: context.colors.textSecondary.withValues(alpha: 0.15),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              PhosphorIcon(
                PhosphorIconsRegular.handHeart,
                color: context.colors.icon,
                size: 22,
              ),
              SizedBox(width: AppSpacing.tight),
              Text('Looking after you', style: context.text.titleMedium),
            ],
          ),
          SizedBox(height: AppSpacing.tight),
          Text(
            'Safety Circle helps you reach people. It doesn’t replace '
            'medical care.',
            style: body,
          ),
          SizedBox(height: AppSpacing.tight),
          Text(
            'If something feels wrong with your body or your baby, contact '
            'your maternity team or get medical help straight away.',
            style: body,
          ),
          SizedBox(height: AppSpacing.tight),
          Text(
            'If you have thoughts of harming yourself, or feel very unwell '
            'in your mind, go to the nearest hospital or call emergency '
            'services now. Please don’t rely on a friend or partner alone.',
            style: body,
          ),
          SizedBox(height: AppSpacing.tight),
          Text(
            'Feeling low, anxious or overwhelmed for two weeks or longer? '
            'Talk to your GP, your healthcare provider or a nearby hospital.',
            style: body,
          ),
        ],
      ),
    );
  }
}
