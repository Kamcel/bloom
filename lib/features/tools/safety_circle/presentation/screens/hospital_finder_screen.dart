import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/core/widgets/custom_app_bar.dart';

import 'package:bloom/features/tools/safety_circle/data/models/safety_circle_contact.dart';
import 'package:bloom/features/tools/safety_circle/data/models/safety_circle_slot.dart';
import 'package:bloom/features/tools/safety_circle/data/services/hospital_finder_service.dart';
import 'package:bloom/features/tools/safety_circle/presentation/controllers/hospital_finder_controller.dart';
import 'package:bloom/features/tools/safety_circle/presentation/controllers/safety_circle_controller.dart';
import 'package:bloom/features/tools/safety_circle/presentation/provider/safety_circle_provider.dart';
import 'package:bloom/features/tools/safety_circle/presentation/widgets/hospital_result_card.dart';
import 'package:bloom/features/tools/safety_circle/presentation/widgets/hospital_search_result.dart';
import 'package:bloom/features/tools/safety_circle/presentation/widgets/safety_circle_ui.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import 'package:uuid/uuid.dart';

/// Find a hospital by device location or by typing a town / LGA.
///
/// Searching needs internet; nothing else on this screen does. Location is
/// optional: every refusal leaves manual search working.
///
/// Picking a result writes it straight into the hospital slot through
/// `SafetyCircleController`, after which it is available offline.
class HospitalFinderScreen extends ConsumerStatefulWidget {
  const HospitalFinderScreen({super.key});

  @override
  ConsumerState<HospitalFinderScreen> createState() =>
      _HospitalFinderScreenState();
}

class _HospitalFinderScreenState extends ConsumerState<HospitalFinderScreen> {
  final _placeController = TextEditingController();

  @override
  void dispose() {
    _placeController.dispose();
    super.dispose();
  }

  void _searchPlace() {
    FocusScope.of(context).unfocus();
    ref
        .read(hospitalFinderControllerProvider.notifier)
        .searchPlace(_placeController.text);
  }

  void _searchNearMe() {
    FocusScope.of(context).unfocus();
    ref.read(hospitalFinderControllerProvider.notifier).searchNearMe();
  }

  Future<void> _saveAsMyHospital(
    HospitalSearchResult result,
    SafetyCircleContact? existing,
  ) async {
    if (existing != null) {
      final replace = await showDialog<bool>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: const Text('Replace your saved hospital?'),
          content: Text(
            '“${existing.name}” will be replaced with “${result.name}”.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: const Text('Replace'),
            ),
          ],
        ),
      );
      if (replace != true) return;
    }

    final controller = ref.read(safetyCircleControllerProvider.notifier);
    final now = DateTime.now();

    // The slot has a unique index, and the DAO's upsert only resolves
    // conflicts on id. So an occupied slot is updated by its existing id,
    // never saved again under a new one.
    final contact = SafetyCircleContact(
      id: existing?.id ?? const Uuid().v4(),
      slot: SafetyCircleSlot.hospitalMaternityClinic,
      name: result.name,
      phoneNumber: result.phoneNumber,
      address: result.address,
      town: result.town,
      lga: result.lga,
      isOpen24Hours: result.isOpen24Hours,
      isHidden: false,
      createdAt: existing?.createdAt ?? now,
      updatedAt: now,
    );

    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);

    try {
      if (existing == null) {
        await controller.saveContact(contact);
      } else {
        await controller.updateContact(contact);
      }

      navigator.pop();
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text('${result.name} saved. It’s on your phone now.'),
          ),
        );
    } catch (error, stackTrace) {
      if (kDebugMode) {
        debugPrint('[SafetyCircle] hospital save failed: $error$stackTrace');
      }
      if (mounted) {
        showScSnack(context, 'Couldn’t save that hospital. Please try again.');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    // Keeps the auto-dispose controller alive while a save is awaiting.
    ref.watch(safetyCircleControllerProvider);

    final state = ref.watch(hospitalFinderControllerProvider);
    final existing = ref
        .watch(
          safetyCircleContactBySlotProvider(
            SafetyCircleSlot.hospitalMaternityClinic,
          ),
        )
        .value;

    final isLoading = state is HospitalSearchLoading;

    return Scaffold(
      backgroundColor: context.colors.background,
      appBar: const CustomAppBar(
        title: 'Find a hospital',
        showBack: true,
        showSkip: false,
      ),
      body: Padding(
        padding: scScreenInsets,
        child: ListView(
          padding: EdgeInsets.symmetric(vertical: AppSpacing.standard),
          children: [
            Text(
              'Searching needs an internet connection. Anything you’ve '
              'already saved stays available without one.',
              style: context.text.bodyMedium?.copyWith(
                color: context.colors.textSecondary,
              ),
            ),
            SizedBox(height: AppSpacing.standard),
            SizedBox(
              height: kScButtonHeight,
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: isLoading ? null : _searchNearMe,
                icon: const PhosphorIcon(PhosphorIconsRegular.crosshair),
                label: const Text('Use my location'),
              ),
            ),
            SizedBox(height: AppSpacing.standard),
            Row(
              children: [
                Expanded(
                  child: Divider(
                    color: context.colors.textSecondary.withValues(alpha: 0.2),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppSpacing.standard,
                  ),
                  child: Text(
                    'or search by town or LGA',
                    style: context.text.labelMedium?.copyWith(
                      color: context.colors.textSecondary,
                    ),
                  ),
                ),
                Expanded(
                  child: Divider(
                    color: context.colors.textSecondary.withValues(alpha: 0.2),
                  ),
                ),
              ],
            ),
            SizedBox(height: AppSpacing.standard),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _placeController,
                    textCapitalization: TextCapitalization.words,
                    textInputAction: TextInputAction.search,
                    onSubmitted: (_) => _searchPlace(),
                    decoration: const InputDecoration(
                      hintText: 'e.g. Bauchi or Ningi',
                    ),
                  ),
                ),
                SizedBox(width: AppSpacing.tight),
                SizedBox.square(
                  dimension: kScButtonHeight,
                  child: FilledButton(
                    onPressed: isLoading ? null : _searchPlace,
                    style: FilledButton.styleFrom(
                      padding: EdgeInsets.zero,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(kScControlRadius),
                      ),
                    ),
                    child: const PhosphorIcon(
                      PhosphorIconsBold.magnifyingGlass,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: AppSpacing.group),
            _Results(
              state: state,
              existing: existing,
              onSave: _saveAsMyHospital,
            ),
          ],
        ),
      ),
    );
  }
}

class _Results extends StatelessWidget {
  const _Results({
    required this.state,
    required this.existing,
    required this.onSave,
  });

  final HospitalSearchState state;
  final SafetyCircleContact? existing;
  final Future<void> Function(HospitalSearchResult, SafetyCircleContact?)
  onSave;

  @override
  Widget build(BuildContext context) {
    final secondary = context.text.bodyMedium?.copyWith(
      color: context.colors.textSecondary,
    );

    return switch (state) {
      HospitalSearchIdle() => Text(
        'Choose how you’d like to search. You can save one hospital or '
        'maternity clinic to your Safety Circle.',
        style: secondary,
      ),
      HospitalSearchLoading() => const Padding(
        padding: EdgeInsets.symmetric(vertical: 32),
        child: Center(child: CircularProgressIndicator()),
      ),
      HospitalSearchFailed(:final failure) => _Message(
        icon: PhosphorIconsRegular.info,
        text: _failureMessage(failure),
      ),
      HospitalSearchLoaded(
        :final results,
        :final areaLabel,
        :final showDistance,
      ) =>
        results.isEmpty
            ? _Message(
                icon: PhosphorIconsRegular.magnifyingGlass,
                text:
                    'We couldn’t find any hospitals $areaLabel. Try a '
                    'nearby town or LGA.',
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${results.length} ${results.length == 1 ? 'place' : 'places'} $areaLabel',
                    style: context.text.titleMedium,
                  ),
                  SizedBox(height: AppSpacing.tight),
                  Text(
                    'Details come from public map data and may be out of '
                    'date. Please call to confirm before you travel.',
                    style: secondary,
                  ),
                  SizedBox(height: AppSpacing.standard),
                  for (final result in results) ...[
                    HospitalResultCard(
                      result: result,
                      showDistance: showDistance,
                      onSave: () => onSave(result, existing),
                    ),
                    SizedBox(height: AppSpacing.standard),
                  ],
                ],
              ),
    };
  }

  static String _failureMessage(HospitalSearchFailure failure) {
    return switch (failure) {
      HospitalSearchFailure.offline =>
        'We couldn’t reach the search service. Check your internet '
            'connection and try again. Your saved hospital is still '
            'available.',
      HospitalSearchFailure.timedOut =>
        'The search is taking too long. Your connection may be slow. Please '
            'try again.',
      HospitalSearchFailure.placeNotFound =>
        'We couldn’t find that place. Try the name of a nearby town or LGA.',
      HospitalSearchFailure.locationDenied =>
        'Location is off for Bloom, so we can’t search near you. You can '
            'still search by town or LGA above.',
      HospitalSearchFailure.locationDeniedForever =>
        'Location is off for Bloom. You can turn it on in your phone '
            'settings, or search by town or LGA above.',
      HospitalSearchFailure.locationServiceOff =>
        'Your phone’s location is switched off. Turn it on, or search by '
            'town or LGA above.',
      HospitalSearchFailure.locationUnavailable =>
        'We couldn’t get your location just now. Try again, or search by '
            'town or LGA above.',
      HospitalSearchFailure.serviceError =>
        'Something went wrong while searching. Please try again in a '
            'moment.',
    };
  }
}

class _Message extends StatelessWidget {
  const _Message({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppSpacing.standard),
      decoration: BoxDecoration(
        color: context.colors.card,
        borderRadius: AppRadius.cardAll,
        border: Border.all(
          color: context.colors.textSecondary.withValues(alpha: 0.15),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          PhosphorIcon(icon, color: context.colors.icon, size: 22),
          SizedBox(width: AppSpacing.standard),
          Expanded(child: Text(text, style: context.text.bodyMedium)),
        ],
      ),
    );
  }
}
