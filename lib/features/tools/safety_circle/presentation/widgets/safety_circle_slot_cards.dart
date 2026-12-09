import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';

import 'package:bloom/features/tools/phr/presentation/widgets/phr_dashed_button.dart';
import 'package:bloom/features/tools/safety_circle/data/models/safety_circle_contact.dart';
import 'package:bloom/features/tools/safety_circle/data/models/safety_circle_slot.dart';
import 'package:bloom/features/tools/safety_circle/presentation/widgets/safety_circle_slot_style.dart';
import 'package:bloom/features/tools/safety_circle/presentation/widgets/safety_circle_ui.dart';
import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

/// A saved person or hospital. Tap opens the details sheet.
///
/// Hidden contacts show no call button, so they never surface as a quick
/// action.
class SafetyCircleContactCard extends StatelessWidget {
  const SafetyCircleContactCard({
    super.key,
    required this.contact,
    required this.onTap,
    required this.onEdit,
    required this.onToggleHidden,
    required this.onRemove,
  });

  final SafetyCircleContact contact;
  final VoidCallback onTap;
  final VoidCallback onEdit;
  final VoidCallback onToggleHidden;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final slot = contact.slot;
    final accent = slot.accent(context);
    final phone = contact.phoneNumber;
    final canCall = phone != null && !contact.isHidden;

    return Material(
      color: context.colors.card,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: AppRadius.cardAll,
        side: BorderSide(color: slot.outline(context)),
      ),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.all(AppSpacing.standard),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: slot.tint(context),
                  borderRadius: BorderRadius.circular(kScControlRadius),
                ),
                child: Center(
                  child: PhosphorIcon(slot.icon, color: accent, size: 26),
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
                    Text(
                      contact.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.text.titleMedium,
                    ),
                    Text(
                      phone ?? 'No phone number saved',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.text.bodyMedium?.copyWith(
                        color: context.colors.textSecondary,
                      ),
                    ),
                    if (slot.isHospital && contact.isOpen24Hours) ...[
                      SizedBox(height: AppSpacing.tight),
                      _Badge(label: 'Reported 24 hours', color: accent),
                    ],
                  ],
                ),
              ),
              if (canCall) ...[
                SizedBox(width: AppSpacing.tight),
                _CallButton(
                  color: accent,
                  semanticLabel: 'Call ${contact.name}',
                  onTap: () => callNumber(context, phone),
                ),
              ],
              SafetyCircleContactMenu(
                isHidden: contact.isHidden,
                onEdit: onEdit,
                onToggleHidden: onToggleHidden,
                onRemove: onRemove,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// An empty slot: says why it's worth filling, never pushes.
///
/// The hospital slot offers two routes: search, or type the details yourself.
class SafetyCircleEmptySlotCard extends StatelessWidget {
  const SafetyCircleEmptySlotCard({
    super.key,
    required this.slot,
    required this.onAdd,
    this.onFindHospital,
  });

  final SafetyCircleSlot slot;

  /// Opens the form for this slot.
  final VoidCallback onAdd;

  /// Opens hospital search. Only used by the hospital slot.
  final VoidCallback? onFindHospital;

  @override
  Widget build(BuildContext context) {
    final accent = slot.accent(context);
    final searchFirst = slot.isHospital && onFindHospital != null;

    return Container(
      padding: EdgeInsets.all(AppSpacing.standard),
      decoration: BoxDecoration(
        color: slot.tint(context),
        borderRadius: AppRadius.cardAll,
        border: Border.all(color: slot.outline(context)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: context.colors.card,
                  borderRadius: BorderRadius.circular(kScControlRadius),
                ),
                child: Center(
                  child: PhosphorIcon(slot.icon, color: accent, size: 26),
                ),
              ),
              SizedBox(width: AppSpacing.standard),
              Expanded(
                child: Text(slot.label, style: context.text.titleMedium),
              ),
            ],
          ),
          SizedBox(height: AppSpacing.tight),
          Text(
            slot.whyItHelps,
            style: context.text.bodyMedium?.copyWith(
              color: context.colors.textSecondary,
            ),
          ),
          SizedBox(height: AppSpacing.standard),
          PhrDashedButton(
            label: slot.addLabel,
            color: accent,
            onTap: searchFirst ? onFindHospital! : onAdd,
          ),
          if (searchFirst)
            Align(
              alignment: Alignment.center,
              child: TextButton(
                onPressed: onAdd,
                child: const Text('Or add details myself'),
              ),
            ),
        ],
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: ShapeDecoration(
        shape: const StadiumBorder(),
        color: color.withValues(alpha: 0.12),
      ),
      child: Text(
        label,
        style: context.text.labelSmall?.copyWith(color: color),
      ),
    );
  }
}

class _CallButton extends StatelessWidget {
  const _CallButton({
    required this.color,
    required this.semanticLabel,
    required this.onTap,
  });

  final Color color;
  final String semanticLabel;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: semanticLabel,
      child: Material(
        color: color,
        shape: const CircleBorder(),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: SizedBox.square(
            dimension: 48,
            child: Center(
              child: PhosphorIcon(
                PhosphorIconsFill.phone,
                color: context.colors.onPrimary,
                size: 22,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

enum _ContactAction { edit, toggleHidden, remove }

/// "..." menu: Edit, Hide / Unhide, Remove.
class SafetyCircleContactMenu extends StatelessWidget {
  const SafetyCircleContactMenu({
    super.key,
    required this.isHidden,
    required this.onEdit,
    required this.onToggleHidden,
    required this.onRemove,
  });

  final bool isHidden;
  final VoidCallback onEdit;
  final VoidCallback onToggleHidden;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final errorColor = Theme.of(context).colorScheme.error;

    return PopupMenuButton<_ContactAction>(
      tooltip: 'More options',
      color: context.colors.card,
      shape: RoundedRectangleBorder(borderRadius: AppRadius.cardAll),
      icon: PhosphorIcon(
        PhosphorIconsBold.dotsThree,
        color: context.colors.textPrimary,
      ),
      onSelected: (action) {
        switch (action) {
          case _ContactAction.edit:
            onEdit();
          case _ContactAction.toggleHidden:
            onToggleHidden();
          case _ContactAction.remove:
            onRemove();
        }
      },
      itemBuilder: (context) => [
        _item(
          context,
          _ContactAction.edit,
          PhosphorIconsRegular.pencilSimple,
          'Edit',
        ),
        _item(
          context,
          _ContactAction.toggleHidden,
          isHidden ? PhosphorIconsRegular.eye : PhosphorIconsRegular.eyeSlash,
          isHidden ? 'Unhide' : 'Hide',
        ),
        _item(
          context,
          _ContactAction.remove,
          PhosphorIconsRegular.trash,
          'Remove',
          color: errorColor,
        ),
      ],
    );
  }

  PopupMenuItem<_ContactAction> _item(
    BuildContext context,
    _ContactAction value,
    IconData icon,
    String label, {
    Color? color,
  }) {
    final tint = color ?? context.colors.textPrimary;
    return PopupMenuItem(
      value: value,
      child: Row(
        children: [
          PhosphorIcon(icon, color: tint, size: 20),
          SizedBox(width: AppSpacing.tight),
          Text(label, style: TextStyle(color: color)),
        ],
      ),
    );
  }
}
