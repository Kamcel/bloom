import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/tools/safety_circle/data/models/safety_circle_contact.dart';
import 'package:bloom/features/tools/safety_circle/presentation/widgets/safety_circle_slot_style.dart';
import 'package:bloom/features/tools/safety_circle/presentation/widgets/safety_circle_ui.dart';

import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

/// Full details for one saved entry. Everything here comes from the local
/// database, so it works with no internet.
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

    final place = [
      contact.town,
      contact.lga,
    ].whereType<String>().where((part) => part.trim().isNotEmpty).join(', ');

    return SingleChildScrollView(
      padding: scScreenInsets,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: AppSpacing.standard),
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: context.colors.textSecondary.withValues(alpha: 0.25),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          SizedBox(height: AppSpacing.group),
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
              SizedBox(width: AppSpacing.standard),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      slot.label,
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
          SizedBox(height: AppSpacing.group),
          if (phone != null)
            _DetailRow(
              icon: PhosphorIconsRegular.phone,
              label: 'Phone',
              value: phone,
            ),
          if (contact.address != null)
            _DetailRow(
              icon: PhosphorIconsRegular.mapPin,
              label: 'Address',
              value: contact.address!,
            ),
          if (place.isNotEmpty)
            _DetailRow(
              icon: PhosphorIconsRegular.buildings,
              label: 'Town / LGA',
              value: place,
            ),
          if (slot.isHospital) ...[
            if (contact.isOpen24Hours)
              _DetailRow(
                icon: PhosphorIconsRegular.clock,
                label: 'Hours',
                value: 'Reported to provide 24-hour services',
              ),
            Text(
              'Services can change, so please call to confirm before you '
              'travel.',
              style: context.text.bodySmall?.copyWith(
                color: context.colors.textSecondary,
              ),
            ),
            SizedBox(height: AppSpacing.standard),
          ],
          if (phone != null)
            SizedBox(
              width: double.infinity,
              height: kScButtonHeight,
              child: FilledButton.icon(
                onPressed: () => callNumber(context, phone),
                icon: const PhosphorIcon(PhosphorIconsFill.phone, size: 22),
                label: Text(
                  'Call ${contact.name}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
          SizedBox(height: AppSpacing.tight),
          SizedBox(
            width: double.infinity,
            height: kScButtonHeight,
            child: OutlinedButton.icon(
              onPressed: onEdit,
              icon: const PhosphorIcon(PhosphorIconsRegular.pencilSimple),
              label: const Text('Edit details'),
            ),
          ),
          SizedBox(height: AppSpacing.group),
        ],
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
      padding: EdgeInsets.only(bottom: AppSpacing.standard),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          PhosphorIcon(icon, color: context.colors.icon, size: 22),
          SizedBox(width: AppSpacing.standard),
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
