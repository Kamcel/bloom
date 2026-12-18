import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/core/widgets/custom_app_bar.dart';
import 'package:bloom/core/widgets/states/app_empty_view.dart';
import 'package:bloom/features/tools/safety_circle/data/models/safety_circle_contact.dart';
import 'package:bloom/features/tools/safety_circle/data/models/safety_circle_slot.dart'
    show SafetyCircleSlot;
import 'package:bloom/features/tools/safety_circle/presentation/controllers/safety_circle_controller.dart';
import 'package:bloom/features/tools/safety_circle/presentation/provider/safety_circle_provider.dart';
import 'package:bloom/features/tools/safety_circle/presentation/screens/hospital_finder_screen.dart';
import 'package:bloom/features/tools/safety_circle/presentation/screens/safety_circle_contact_form_screen.dart';
import 'package:bloom/features/tools/safety_circle/presentation/utils/care_circle_l10n.dart';
import 'package:bloom/features/tools/safety_circle/presentation/widgets/safety_circle_contact_sheet.dart';
import 'package:bloom/features/tools/safety_circle/presentation/widgets/safety_circle_info_cards.dart';
import 'package:bloom/features/tools/safety_circle/presentation/widgets/safety_circle_slot_cards.dart';
import 'package:bloom/features/tools/safety_circle/presentation/widgets/safety_circle_ui.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SafetyCircleScreen extends ConsumerWidget {
  const SafetyCircleScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(safetyCircleControllerProvider);
    final contacts = ref.watch(safetyCircleContactsProvider());
    final l10n = context.careL10n;

    return Scaffold(
      backgroundColor: context.colors.background,
      appBar: CustomAppBar(
        showBack: true,
        showSkip: false,
        title: l10n.careCircleTitle,
      ),
      body: contacts.when(
        skipLoadingOnReload: true,
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => AppEmptyView(
          title: l10n.careCircleLoadErrorTitle,
          message: l10n.careCircleTryAgain,
          actionLabel: l10n.careCircleTryAgain,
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
    final l10n = context.careL10n;
    final bySlot = {for (final contact in all) contact.slot: contact};

    final hospital = bySlot[SafetyCircleSlot.hospitalMaternityClinic];
    final visibleHospital = hospital != null && !hospital.isHidden
        ? hospital
        : null;

    final hidden = [
      for (final slot in SafetyCircleSlot.values)
        if (bySlot[slot]?.isHidden ?? false) bySlot[slot]!,
    ];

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
        ..add(const SizedBox(height: AppSpacing.standard));
    }

    return SafeArea(
      child: Padding(
        padding: scScreenInsets,
        child: ListView(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.standard),
          children: [
            SafetyCircleEmergencyCard(
              hospital: visibleHospital,
              onViewHospital: () => _openSheet(context, visibleHospital!),
              onFindHospital: () => _openFinder(context),
            ),
            const SizedBox(height: AppSpacing.group),
            if (all.isEmpty) ...[
              const SafetyCircleIntroCard(),
              const SizedBox(height: AppSpacing.group),
            ],
            Text(l10n.careCircleYourCircle, style: context.text.titleMedium),
            const SizedBox(height: AppSpacing.tight),
            ...slotWidgets,
            if (hidden.isNotEmpty) ...[
              _HiddenSection(
                contacts: hidden,
                cardBuilder: (contact) => _contactCard(context, ref, contact),
              ),
              const SizedBox(height: AppSpacing.standard),
            ],
            const SizedBox(height: AppSpacing.tight),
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
            context.careL10n.careCircleHiddenNotice(contact.name),
          );
        }
      }
    } catch (error, stackTrace) {
      if (kDebugMode) {
        debugPrint('[SafetyCircle] hide/unhide failed: $error$stackTrace');
      }
      if (context.mounted) {
        showScSnack(context, context.careL10n.careCircleUpdateError);
      }
    }
  }

  Future<void> _confirmRemove(
    BuildContext context,
    WidgetRef ref,
    SafetyCircleContact contact,
  ) async {
    final l10n = context.careL10n;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.careCircleRemoveTitle(contact.name)),
        content: Text(l10n.careCircleRemoveMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.careCircleCancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            style: TextButton.styleFrom(
              foregroundColor: Theme.of(dialogContext).colorScheme.error,
            ),
            child: Text(l10n.careCircleRemove),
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
        showScSnack(context, context.careL10n.careCircleRemoveError);
      }
    }
  }
}

class _HiddenSection extends StatelessWidget {
  const _HiddenSection({required this.contacts, required this.cardBuilder});

  final List<SafetyCircleContact> contacts;
  final Widget Function(SafetyCircleContact contact) cardBuilder;

  @override
  Widget build(BuildContext context) {
    final l10n = context.careL10n;

    return Theme(
      data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
      child: ExpansionTile(
        tilePadding: EdgeInsets.zero,
        childrenPadding: EdgeInsets.zero,
        title: Text(
          l10n.careCircleHiddenContacts(contacts.length),
          style: context.text.titleMedium,
        ),
        subtitle: Text(
          l10n.careCircleHiddenSubtitle,
          style: context.text.bodySmall?.copyWith(
            color: context.colors.textSecondary,
          ),
        ),
        children: [
          for (final contact in contacts) ...[
            cardBuilder(contact),
            const SizedBox(height: AppSpacing.standard),
          ],
        ],
      ),
    );
  }
}
