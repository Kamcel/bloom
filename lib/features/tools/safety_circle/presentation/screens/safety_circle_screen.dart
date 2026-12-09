import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';

import 'package:bloom/features/tools/phr/presentation/widgets/phr_app_bar.dart';
import 'package:bloom/features/tools/phr/presentation/widgets/phr_state_views.dart';
import 'package:bloom/features/tools/safety_circle/data/models/safety_circle_contact.dart';
import 'package:bloom/features/tools/safety_circle/data/models/safety_circle_slot.dart'
    show SafetyCircleSlot;
import 'package:bloom/features/tools/safety_circle/presentation/controllers/safety_circle_controller.dart';
import 'package:bloom/features/tools/safety_circle/presentation/provider/safety_circle_provider.dart';
import 'package:bloom/features/tools/safety_circle/presentation/screens/hospital_finder_screen.dart';
import 'package:bloom/features/tools/safety_circle/presentation/screens/safety_circle_contact_form_screen.dart';
import 'package:bloom/features/tools/safety_circle/presentation/widgets/safety_circle_contact_sheet.dart';
import 'package:bloom/features/tools/safety_circle/presentation/widgets/safety_circle_info_cards.dart';
import 'package:bloom/features/tools/safety_circle/presentation/widgets/safety_circle_slot_cards.dart';
import 'package:bloom/features/tools/safety_circle/presentation/widgets/safety_circle_ui.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

/// Safety Circle home.
///
/// One watch on `safetyCircleContactsProvider()` (hidden entries included)
/// feeds everything on screen: the emergency card, the five slots and the
/// hidden section. Nothing here needs internet or an account.
class SafetyCircleScreen extends ConsumerWidget {
  const SafetyCircleScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Keeps the auto-dispose controller alive while writes are awaiting.
    ref.watch(safetyCircleControllerProvider);
    final contacts = ref.watch(safetyCircleContactsProvider());

    return Scaffold(
      backgroundColor: context.colors.background,
      appBar: const PhrAppBar(title: 'Safety Circle'),
      body: contacts.when(
        skipLoadingOnReload: true,
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => PhrEmptyView(
          icon: PhosphorIconsRegular.warningCircle,
          title: 'Couldn’t load your Safety Circle',
          message: 'Please try again.',
          actionLabel: 'Try again',
          onAction: () => ref.invalidate(safetyCircleContactsProvider()),
        ),
        data: (all) => _Content(all: all),
      ),
    );
  }
}

class _Content extends ConsumerWidget {
  const _Content({required this.all});

  final List<SafetyCircleContact> all;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // The DAO orders by slot name, not enum order, so index by slot and walk
    // SafetyCircleSlot.values to get the order we want.
    final bySlot = {for (final contact in all) contact.slot: contact};

    final hospital = bySlot[SafetyCircleSlot.hospitalMaternityClinic];
    final visibleHospital = (hospital != null && !hospital.isHidden)
        ? hospital
        : null;

    final hidden = [
      for (final slot in SafetyCircleSlot.values)
        if (bySlot[slot]?.isHidden ?? false) bySlot[slot]!,
    ];

    // A hidden contact still occupies its slot (one row per slot), so that
    // slot must not offer "Add" or the save would hit the unique index.
    final slotWidgets = <Widget>[];
    for (final slot in SafetyCircleSlot.values) {
      final contact = bySlot[slot];
      if (contact != null && contact.isHidden) continue;

      slotWidgets
        ..add(
          contact == null
              ? SafetyCircleEmptySlotCard(
                  slot: slot,
                  onAdd: () => _openForm(context, slot: slot),
                  onFindHospital: () => _openFinder(context),
                )
              : _contactCard(context, ref, contact),
        )
        ..add(SizedBox(height: AppSpacing.standard));
    }

    return SafeArea(
      child: Padding(
        padding: scScreenInsets,
        child: ListView(
          padding: EdgeInsets.symmetric(vertical: AppSpacing.standard),
          children: [
            SafetyCircleEmergencyCard(
              hospital: visibleHospital,
              onViewHospital: () => _openSheet(context, visibleHospital!),
              onFindHospital: () => _openFinder(context),
            ),
            SizedBox(height: AppSpacing.group),
            if (all.isEmpty) ...[
              const SafetyCircleIntroCard(),
              SizedBox(height: AppSpacing.group),
            ],
            Text('Your circle', style: context.text.titleMedium),
            SizedBox(height: AppSpacing.tight),
            ...slotWidgets,
            if (hidden.isNotEmpty) ...[
              _HiddenSection(
                contacts: hidden,
                cardBuilder: (contact) => _contactCard(context, ref, contact),
              ),
              SizedBox(height: AppSpacing.standard),
            ],
            SizedBox(height: AppSpacing.tight),
            const SafetyCircleSafetyNote(),
          ],
        ),
      ),
    );
  }

  Widget _contactCard(
    BuildContext context,
    WidgetRef ref,
    SafetyCircleContact contact,
  ) {
    return SafetyCircleContactCard(
      contact: contact,
      onTap: () => _openSheet(context, contact),
      onEdit: () => _openForm(context, slot: contact.slot, existing: contact),
      onToggleHidden: () => _toggleHidden(context, ref, contact),
      onRemove: () => _confirmRemove(context, ref, contact),
    );
  }

  void _openSheet(BuildContext context, SafetyCircleContact contact) {
    showSafetyCircleContactSheet(
      context,
      contact: contact,
      onEdit: () => _openForm(context, slot: contact.slot, existing: contact),
    );
  }

  void _openForm(
    BuildContext context, {
    required SafetyCircleSlot slot,
    SafetyCircleContact? existing,
  }) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) =>
            SafetyCircleContactFormScreen(slot: slot, existing: existing),
      ),
    );
  }

  void _openFinder(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => const HospitalFinderScreen()),
    );
  }

  Future<void> _toggleHidden(
    BuildContext context,
    WidgetRef ref,
    SafetyCircleContact contact,
  ) async {
    final controller = ref.read(safetyCircleControllerProvider.notifier);

    try {
      if (contact.isHidden) {
        await controller.unhideContact(id: contact.id, slot: contact.slot);
      } else {
        await controller.hideContact(id: contact.id, slot: contact.slot);
        if (context.mounted) {
          showScSnack(
            context,
            '${contact.name} is hidden. Find them under Hidden contacts.',
          );
        }
      }
    } catch (error, stackTrace) {
      if (kDebugMode) {
        debugPrint('[SafetyCircle] hide/unhide failed: $error$stackTrace');
      }
      if (context.mounted) {
        showScSnack(context, 'Couldn’t update that contact. Try again.');
      }
    }
  }

  Future<void> _confirmRemove(
    BuildContext context,
    WidgetRef ref,
    SafetyCircleContact contact,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text('Remove ${contact.name}?'),
        content: const Text(
          'They’ll be removed from your Safety Circle on this phone. '
          'You can add someone again any time.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            style: TextButton.styleFrom(
              foregroundColor: Theme.of(dialogContext).colorScheme.error,
            ),
            child: const Text('Remove'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;

    try {
      await ref
          .read(safetyCircleControllerProvider.notifier)
          .removeContact(id: contact.id, slot: contact.slot);
    } catch (error, stackTrace) {
      if (kDebugMode) {
        debugPrint('[SafetyCircle] remove failed: $error$stackTrace');
      }
      if (context.mounted) {
        showScSnack(context, 'Couldn’t remove that contact. Try again.');
      }
    }
  }
}

/// Collapsed by default. Hidden entries stay on the phone and can be edited,
/// unhidden or removed from here.
class _HiddenSection extends StatelessWidget {
  const _HiddenSection({required this.contacts, required this.cardBuilder});

  final List<SafetyCircleContact> contacts;
  final Widget Function(SafetyCircleContact contact) cardBuilder;

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
      child: ExpansionTile(
        tilePadding: EdgeInsets.zero,
        childrenPadding: EdgeInsets.zero,
        title: Text(
          'Hidden contacts (${contacts.length})',
          style: context.text.titleMedium,
        ),
        subtitle: Text(
          'Kept on your phone, not shown in your circle.',
          style: context.text.bodySmall?.copyWith(
            color: context.colors.textSecondary,
          ),
        ),
        children: [
          for (final contact in contacts) ...[
            cardBuilder(contact),
            SizedBox(height: AppSpacing.standard),
          ],
        ],
      ),
    );
  }
}
