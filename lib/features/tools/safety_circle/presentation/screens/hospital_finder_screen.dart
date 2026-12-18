import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/core/widgets/custom_app_bar.dart';
import 'package:bloom/features/tools/safety_circle/data/models/safety_circle_contact.dart';
import 'package:bloom/features/tools/safety_circle/data/models/safety_circle_slot.dart';
import 'package:bloom/features/tools/safety_circle/data/services/hospital_finder_service.dart';
import 'package:bloom/features/tools/safety_circle/presentation/controllers/hospital_finder_controller.dart';
import 'package:bloom/features/tools/safety_circle/presentation/controllers/safety_circle_controller.dart';
import 'package:bloom/features/tools/safety_circle/presentation/provider/safety_circle_provider.dart';
import 'package:bloom/features/tools/safety_circle/presentation/utils/care_circle_l10n.dart';
import 'package:bloom/features/tools/safety_circle/presentation/widgets/hospital_result_card.dart';
import 'package:bloom/features/tools/safety_circle/presentation/widgets/hospital_search_result.dart';
import 'package:bloom/features/tools/safety_circle/presentation/widgets/safety_circle_ui.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:uuid/uuid.dart';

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

  Future<void> _openGoogleMaps({
    HospitalSearchResult? result,
    String? area,
  }) async {
    final Uri uri;

    if (result != null) {
      uri = Uri.https('www.google.com', '/maps/search/', {
        'api': '1',
        'query': '${result.latitude},${result.longitude}',
        'query_place_id': '',
      });
    } else {
      final query = area == null || area.trim().isEmpty
          ? 'hospitals near me'
          : 'hospitals near $area';

      uri = Uri.https('www.google.com', '/maps/search/', {
        'api': '1',
        'query': query,
      });
    }

    try {
      final opened = await launchUrl(uri, mode: LaunchMode.externalApplication);

      if (!opened && mounted) {
        showScSnack(context, context.careL10n.careCircleMapsError);
      }
    } catch (error, stackTrace) {
      if (kDebugMode) {
        debugPrint('[HospitalFinder] Maps launch failed: $error\n$stackTrace');
      }

      if (mounted) {
        showScSnack(context, context.careL10n.careCircleMapsError);
      }
    }
  }

  Future<void> _openLocationSettings() async {
    try {
      await Geolocator.openLocationSettings();
    } catch (_) {
      if (mounted) {
        showScSnack(context, context.careL10n.careCircleLocationSettingsError);
      }
    }
  }

  Future<void> _openAppSettings() async {
    try {
      await Geolocator.openAppSettings();
    } catch (_) {
      if (mounted) {
        showScSnack(context, context.careL10n.careCircleBloomSettingsError);
      }
    }
  }

  Future<void> _saveAsMyHospital(
    HospitalSearchResult result,
    SafetyCircleContact? existing,
  ) async {
    final l10n = context.careL10n;

    if (existing != null) {
      final replace = await showDialog<bool>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: Text(l10n.careCircleReplaceHospitalTitle),
          content: Text(
            l10n.careCircleReplaceHospitalMessage(existing.name, result.name),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: Text(l10n.careCircleCancel),
            ),
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: Text(l10n.careCircleReplace),
            ),
          ],
        ),
      );

      if (replace != true || !mounted) return;
    }

    final controller = ref.read(safetyCircleControllerProvider.notifier);
    final now = DateTime.now();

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

      if (!mounted) return;

      navigator.pop();

      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(content: Text(l10n.careCircleHospitalSaved(result.name))),
        );
    } catch (error, stackTrace) {
      if (kDebugMode) {
        debugPrint('[SafetyCircle] Hospital save failed: $error\n$stackTrace');
      }

      if (mounted) {
        showScSnack(context, l10n.careCircleHospitalSaveError);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(safetyCircleControllerProvider);

    final l10n = context.careL10n;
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
      appBar: CustomAppBar(
        title: l10n.careCircleFindHospitalTitle,
        showBack: true,
        showSkip: false,
      ),
      body: Padding(
        padding: scScreenInsets,
        child: ListView(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.standard),
          children: [
            Text(
              l10n.careCircleFinderIntro,
              style: context.text.bodyMedium?.copyWith(
                color: context.colors.textSecondary,
              ),
            ),
            const SizedBox(height: AppSpacing.standard),
            SizedBox(
              height: kScButtonHeight,
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: isLoading ? null : _searchNearMe,
                icon: const PhosphorIcon(PhosphorIconsRegular.crosshair),
                label: Text(l10n.careCircleUseLocation),
              ),
            ),
            const SizedBox(height: AppSpacing.standard),
            Row(
              children: [
                Expanded(
                  child: Divider(
                    color: context.colors.textSecondary.withValues(alpha: 0.2),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.standard,
                  ),
                  child: Text(
                    l10n.careCircleOrSearchTown,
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
            const SizedBox(height: AppSpacing.standard),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _placeController,
                    textCapitalization: TextCapitalization.words,
                    textInputAction: TextInputAction.search,
                    onSubmitted: (_) => _searchPlace(),
                    decoration: InputDecoration(
                      hintText: l10n.careCirclePlaceHint,
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.tight),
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
            const SizedBox(height: AppSpacing.group),
            _Results(
              state: state,
              existing: existing,
              onSave: _saveAsMyHospital,
              onOpenMaps: _openGoogleMaps,
              onOpenLocationSettings: _openLocationSettings,
              onOpenAppSettings: _openAppSettings,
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
    required this.onOpenMaps,
    required this.onOpenLocationSettings,
    required this.onOpenAppSettings,
  });

  final HospitalSearchState state;
  final SafetyCircleContact? existing;

  final Future<void> Function(HospitalSearchResult, SafetyCircleContact?)
  onSave;

  final Future<void> Function({HospitalSearchResult? result, String? area})
  onOpenMaps;

  final VoidCallback onOpenLocationSettings;
  final VoidCallback onOpenAppSettings;

  @override
  Widget build(BuildContext context) {
    final l10n = context.careL10n;

    final secondary = context.text.bodyMedium?.copyWith(
      color: context.colors.textSecondary,
    );

    return switch (state) {
      HospitalSearchIdle() => Text(
        l10n.careCircleChooseSearch,
        style: secondary,
      ),
      HospitalSearchLoading() => const Padding(
        padding: EdgeInsets.symmetric(vertical: 32),
        child: Center(child: CircularProgressIndicator()),
      ),
      HospitalSearchFailed(:final failure) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _Message(
            icon: PhosphorIconsRegular.info,
            text: _failureMessage(context, failure),
          ),
          const SizedBox(height: AppSpacing.tight),
          if (failure == HospitalSearchFailure.locationServiceOff)
            OutlinedButton.icon(
              onPressed: onOpenLocationSettings,
              icon: const Icon(Icons.location_on_outlined),
              label: Text(l10n.careCircleOpenLocationSettings),
            ),
          if (failure == HospitalSearchFailure.locationDeniedForever)
            OutlinedButton.icon(
              onPressed: onOpenAppSettings,
              icon: const Icon(Icons.settings_outlined),
              label: Text(l10n.careCircleOpenBloomSettings),
            ),
          OutlinedButton.icon(
            onPressed: () => onOpenMaps(area: _areaFromFailure(failure)),
            icon: const Icon(Icons.map_outlined),
            label: Text(l10n.careCircleSearchGoogleMaps),
          ),
        ],
      ),
      HospitalSearchLoaded(
        :final results,
        :final areaLabel,
        :final showDistance,
      ) =>
        results.isEmpty
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _Message(
                    icon: PhosphorIconsRegular.magnifyingGlass,
                    text: l10n.careCircleNoHospitals(areaLabel),
                  ),
                  const SizedBox(height: AppSpacing.tight),
                  OutlinedButton.icon(
                    onPressed: () =>
                        onOpenMaps(area: areaLabel.replaceFirst('near ', '')),
                    icon: const Icon(Icons.map_outlined),
                    label: Text(l10n.careCircleSearchInGoogleMaps),
                  ),
                ],
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.careCirclePlaceCount(results.length, areaLabel),
                    style: context.text.titleMedium,
                  ),
                  const SizedBox(height: AppSpacing.tight),
                  Text(l10n.careCircleMapDataNotice, style: secondary),
                  const SizedBox(height: AppSpacing.standard),
                  for (final result in results) ...[
                    HospitalResultCard(
                      result: result,
                      showDistance: showDistance,
                      onSave: () => onSave(result, existing),
                      onOpenMaps: () => onOpenMaps(result: result),
                    ),
                    const SizedBox(height: AppSpacing.standard),
                  ],
                  OutlinedButton.icon(
                    onPressed: () =>
                        onOpenMaps(area: areaLabel.replaceFirst('near ', '')),
                    icon: const Icon(Icons.map_outlined),
                    label: Text(l10n.careCircleExploreGoogleMaps),
                  ),
                ],
              ),
    };
  }

  static String _areaFromFailure(HospitalSearchFailure failure) {
    return 'near me';
  }

  static String _failureMessage(
    BuildContext context,
    HospitalSearchFailure failure,
  ) {
    final l10n = context.careL10n;

    return switch (failure) {
      HospitalSearchFailure.offline => l10n.careCircleSearchOffline,
      HospitalSearchFailure.timedOut => l10n.careCircleSearchTimedOut,
      HospitalSearchFailure.placeNotFound => l10n.careCirclePlaceNotFound,
      HospitalSearchFailure.locationDenied => l10n.careCircleLocationDenied,
      HospitalSearchFailure.locationDeniedForever =>
        l10n.careCircleLocationDeniedForever,
      HospitalSearchFailure.locationServiceOff =>
        l10n.careCircleLocationServiceOff,
      HospitalSearchFailure.locationUnavailable =>
        l10n.careCircleLocationUnavailable,
      HospitalSearchFailure.serviceError => l10n.careCircleSearchServiceError,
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
      padding: const EdgeInsets.all(AppSpacing.standard),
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
          const SizedBox(width: AppSpacing.standard),
          Expanded(child: Text(text, style: context.text.bodyMedium)),
        ],
      ),
    );
  }
}
