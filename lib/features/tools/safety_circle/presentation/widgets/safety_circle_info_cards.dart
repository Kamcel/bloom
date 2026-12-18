import 'package:bloom/core/theme/app_colors.dart';
import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/tools/safety_circle/data/models/safety_circle_contact.dart';
import 'package:bloom/features/tools/safety_circle/presentation/utils/care_circle_l10n.dart';
import 'package:bloom/features/tools/safety_circle/presentation/widgets/safety_circle_ui.dart';
import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

class SafetyCircleEmergencyCard extends StatelessWidget {
  const SafetyCircleEmergencyCard({
    super.key,
    required this.hospital,
    required this.onViewHospital,
    required this.onFindHospital,
  });

  final SafetyCircleContact? hospital;
  final VoidCallback onViewHospital;
  final VoidCallback onFindHospital;

  @override
  Widget build(BuildContext context) {
    final saved = hospital;
    final phone = saved?.phoneNumber;
    final l10n = context.careL10n;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.standard),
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
          Text(l10n.careCircleNeedHelp, style: context.text.titleLarge),
          const SizedBox(height: AppSpacing.tight),
          Text(
            saved == null
                ? l10n.careCircleFindNearbyHospital
                : l10n.careCircleReachSavedHospital,
            style: context.text.bodyMedium?.copyWith(
              color: context.colors.textSecondary,
            ),
          ),
          const SizedBox(height: AppSpacing.standard),
          if (saved != null && phone != null)
            _BigButton(
              icon: PhosphorIconsFill.phone,
              label: l10n.careCircleCall(saved.name),
              filled: true,
              onTap: () => callNumber(context, phone),
            )
          else if (saved != null)
            _BigButton(
              icon: PhosphorIconsRegular.firstAid,
              label: l10n.careCircleView(saved.name),
              filled: true,
              onTap: onViewHospital,
            )
          else
            _BigButton(
              icon: PhosphorIconsRegular.mapPin,
              label: l10n.careCircleFindHospital,
              filled: true,
              onTap: onFindHospital,
            ),
          if (saved != null) ...[
            const SizedBox(height: AppSpacing.tight),
            _BigButton(
              icon: PhosphorIconsRegular.mapPin,
              label: l10n.careCircleFindHospital,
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

class SafetyCircleIntroCard extends StatelessWidget {
  const SafetyCircleIntroCard({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.careL10n;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.standard),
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
            child: const Center(
              child: PhosphorIcon(
                PhosphorIconsRegular.heart,
                color: AppColor.mutedRose,
                size: 22,
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.standard),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.careCircleIntroTitle,
                  style: context.text.titleMedium,
                ),
                const SizedBox(height: AppSpacing.tight),
                Text(
                  l10n.careCircleIntroBody,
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

class SafetyCircleSafetyNote extends StatelessWidget {
  const SafetyCircleSafetyNote({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.careL10n;
    final body = context.text.bodyMedium?.copyWith(
      color: context.colors.textSecondary,
    );

    return Container(
      padding: const EdgeInsets.all(AppSpacing.standard),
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
              const SizedBox(width: AppSpacing.tight),
              Text(l10n.careCircleSafetyTitle, style: context.text.titleMedium),
            ],
          ),
          const SizedBox(height: AppSpacing.tight),
          Text(l10n.careCircleSafetyBody1, style: body),
          const SizedBox(height: AppSpacing.tight),
          Text(l10n.careCircleSafetyBody2, style: body),
          const SizedBox(height: AppSpacing.tight),
          Text(l10n.careCircleSafetyBody3, style: body),
          const SizedBox(height: AppSpacing.tight),
          Text(l10n.careCircleSafetyBody4, style: body),
        ],
      ),
    );
  }
}
