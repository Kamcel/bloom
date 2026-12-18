import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/tools/safety_circle/data/models/safety_circle_contact.dart';
import 'package:bloom/features/tools/safety_circle/presentation/utils/care_circle_l10n.dart';
import 'package:bloom/features/tools/safety_circle/presentation/widgets/safety_circle_slot_style.dart';
import 'package:bloom/features/tools/safety_circle/presentation/widgets/safety_circle_ui.dart';
import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

Future<void> showSafetyCircleContactSheet(
  BuildContext context, {
  required SafetyCircleContact contact,
  required VoidCallback onEdit,
}) {
  return showModalBottomSheet<void>(
    context: context,
    useSafeArea: true,
    isScrollControlled: true,
    backgroundColor: context.colors.card,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(kScSheetRadius)),
    ),
    builder: (sheetContext) => _ContactSheet(
      contact: contact,
      onEdit: () {
        Navigator.of(sheetContext).pop();
        onEdit();
      },
    ),
  );
}

class _ContactSheet extends StatelessWidget {
  const _ContactSheet({required this.contact, required this.onEdit});

  final SafetyCircleContact contact;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    final slot = contact.slot;
    final accent = slot.accent(context);
    final phone = contact.phoneNumber;
    final l10n = context.careL10n;

    final place = [
      contact.town,
      contact.lga,
    ].whereType<String>().where((part) => part.trim().isNotEmpty).join(', ');

    return SafeArea(
      child: SingleChildScrollView(
        padding: scScreenInsets,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: AppSpacing.standard),
            Row(
              children: [
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: slot.tint(context),
                    borderRadius: AppRadius.cardAll,
                  ),
                  child: Center(
                    child: PhosphorIcon(slot.icon, color: accent, size: 28),
                  ),
                ),
                const SizedBox(width: AppSpacing.standard),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        slot.label(context),
                        style: context.text.labelMedium?.copyWith(
                          color: context.colors.textSecondary,
                        ),
                      ),
                      Text(contact.name, style: context.text.titleLarge),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.group),
            if (phone != null)
              _DetailRow(
                icon: PhosphorIconsRegular.phone,
                label: l10n.careCirclePhone,
                value: phone,
              ),
            if (contact.address != null)
              _DetailRow(
                icon: PhosphorIconsRegular.mapPin,
                label: l10n.careCircleAddress,
                value: contact.address!,
              ),
            if (place.isNotEmpty)
              _DetailRow(
                icon: PhosphorIconsRegular.buildings,
                label: l10n.careCircleTownLga,
                value: place,
              ),
            if (slot.isHospital) ...[
              if (contact.isOpen24Hours)
                _DetailRow(
                  icon: PhosphorIconsRegular.clock,
                  label: l10n.careCircleHours,
                  value: l10n.careCircleReported24HourServices,
                ),
              Text(
                l10n.careCircleHospitalCallNotice,
                style: context.text.bodySmall?.copyWith(
                  color: context.colors.textSecondary,
                ),
              ),
              const SizedBox(height: AppSpacing.standard),
            ],
            if (phone != null)
              SizedBox(
                width: double.infinity,
                height: kScButtonHeight,
                child: FilledButton.icon(
                  onPressed: () => callNumber(context, phone),
                  icon: const PhosphorIcon(PhosphorIconsFill.phone, size: 22),
                  label: Text(
                    l10n.careCircleCall(contact.name),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            const SizedBox(height: AppSpacing.tight),
            SizedBox(
              width: double.infinity,
              height: kScButtonHeight,
              child: OutlinedButton.icon(
                onPressed: onEdit,
                icon: const PhosphorIcon(PhosphorIconsRegular.pencilSimple),
                label: Text(l10n.careCircleEditDetails),
              ),
            ),
            const SizedBox(height: AppSpacing.group),
          ],
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.standard),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          PhosphorIcon(icon, color: context.colors.icon, size: 22),
          const SizedBox(width: AppSpacing.standard),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: context.text.labelMedium?.copyWith(
                    color: context.colors.textSecondary,
                  ),
                ),
                Text(value, style: context.text.bodyLarge),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
