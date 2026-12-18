import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/tools/safety_circle/presentation/utils/care_circle_l10n.dart';
import 'package:bloom/features/tools/safety_circle/presentation/widgets/hospital_search_result.dart';
import 'package:bloom/features/tools/safety_circle/presentation/widgets/safety_circle_ui.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

class HospitalResultCard extends StatelessWidget {
  const HospitalResultCard({
    super.key,
    required this.result,
    required this.showDistance,
    required this.onSave,
    required this.onOpenMaps,
  });

  final HospitalSearchResult result;
  final bool showDistance;
  final VoidCallback onSave;
  final VoidCallback onOpenMaps;

  @override
  Widget build(BuildContext context) {
    final l10n = context.careL10n;
    final success = context.colors.success;
    final phone = result.phoneNumber;
    final distance = result.distanceKm;
    final verified = result.lastVerified;

    final area = [
      result.town,
      result.lga,
    ].whereType<String>().where((part) => part.trim().isNotEmpty).join(', ');

    final addressText = [
      if (result.address != null) result.address!,
      if (area.isNotEmpty) area,
    ].join(', ');

    final secondary = context.text.bodyMedium?.copyWith(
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(result.name, style: context.text.titleMedium),
              ),
              if (showDistance && distance != null) ...[
                const SizedBox(width: AppSpacing.tight),
                Text(
                  '${distance < 10 ? distance.toStringAsFixed(1) : distance.round()} km',
                  style: context.text.labelLarge?.copyWith(
                    color: context.colors.textSecondary,
                  ),
                ),
              ],
            ],
          ),
          if (result.isOpen24Hours) ...[
            const SizedBox(height: AppSpacing.tight),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: ShapeDecoration(
                shape: const StadiumBorder(),
                color: success.withValues(alpha: 0.12),
              ),
              child: Text(
                l10n.careCircleReported24Hours,
                style: context.text.labelSmall?.copyWith(color: success),
              ),
            ),
          ],
          const SizedBox(height: AppSpacing.tight),
          _Line(
            icon: PhosphorIconsRegular.mapPin,
            text: addressText.isEmpty
                ? l10n.careCircleAddressNotListed
                : addressText,
            style: secondary,
          ),
          _Line(
            icon: PhosphorIconsRegular.phone,
            text: phone ?? l10n.careCirclePhoneNotListed,
            style: secondary,
          ),
          const SizedBox(height: AppSpacing.tight),
          Text(
            verified == null
                ? l10n.careCircleSourceDateMissing(result.sourceName)
                : l10n.careCircleSourceLastChecked(
                    result.sourceName,
                    DateFormat('d MMM yyyy').format(verified),
                  ),
            style: context.text.labelSmall?.copyWith(
              color: context.colors.textSecondary,
            ),
          ),
          const SizedBox(height: AppSpacing.standard),
          Row(
            children: [
              if (phone != null) ...[
                Expanded(
                  child: SizedBox(
                    height: kScButtonHeight - 8,
                    child: OutlinedButton.icon(
                      onPressed: () => callNumber(context, phone),
                      icon: const PhosphorIcon(PhosphorIconsRegular.phone),
                      label: Text(l10n.careCircleCallShort),
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.tight),
              ],
              Expanded(
                flex: 2,
                child: SizedBox(
                  height: kScButtonHeight - 8,
                  child: FilledButton(
                    onPressed: onSave,
                    child: Text(l10n.careCircleSaveAsHospital),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.tight),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: onOpenMaps,
              icon: const Icon(Icons.directions_outlined),
              label: Text(l10n.careCircleViewGoogleMaps),
            ),
          ),
        ],
      ),
    );
  }
}

class _Line extends StatelessWidget {
  const _Line({required this.icon, required this.text, required this.style});

  final IconData icon;
  final String text;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.tight),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          PhosphorIcon(icon, color: context.colors.icon, size: 18),
          const SizedBox(width: AppSpacing.tight),
          Expanded(child: Text(text, style: style)),
        ],
      ),
    );
  }
}
