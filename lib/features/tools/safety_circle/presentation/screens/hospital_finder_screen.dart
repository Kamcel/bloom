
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
    ref.read(hospitalFinderControllerProvider.notifier).searchPlace(
          _placeController.text,
        );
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
      uri = Uri.https(
        'www.google.com',
        '/maps/search/',
        {
          'api': '1',
          'query': '${result.latitude},${result.longitude}',
          'query_place_id': '',
        },
      );
    } else {
      final query = area == null || area.trim().isEmpty
          ? 'hospitals near me'
          : 'hospitals near $area';

      uri = Uri.https(
        'www.google.com',
        '/maps/search/',
        {
          'api': '1',
          'query': query,
        },
      );
    }

    try {
      final opened = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );

      if (!opened && mounted) {
        showScSnack(
          context,
          'Google Maps could not be opened. Please try again.',
        );
      }
    } catch (error, stackTrace) {
      if (kDebugMode) {
        debugPrint('[HospitalFinder] Maps launch failed: $error\n$stackTrace');
      }

      if (mounted) {
        showScSnack(
          context,
          'Google Maps could not be opened. Please try again.',
        );
      }
    }
  }

  Future<void> _openLocationSettings() async {
    try {
      await Geolocator.openLocationSettings();
    } catch (_) {
      if (mounted) {
        showScSnack(context, 'Please enable location in your phone settings.');
      }
    }
  }

  Future<void> _openAppSettings() async {
    try {
      await Geolocator.openAppSettings();
    } catch (_) {
      if (mounted) {
        showScSnack(context, 'Please enable Bloom’s location permission.');
      }
    }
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
          SnackBar(
            content: Text('${result.name} saved. It’s on your phone now.'),
          ),
        );
    } catch (error, stackTrace) {
      if (kDebugMode) {
        debugPrint('[SafetyCircle] Hospital save failed: $error\n$stackTrace');
      }

      if (mounted) {
        showScSnack(
          context,
          'Couldn’t save that hospital. Please try again.',
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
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
          padding: const EdgeInsets.symmetric(
            vertical: AppSpacing.standard,
          ),
          children: [
            Text(
              'Find hospitals and maternity clinics near you or in another '
              'town. Search results need an internet connection. Your saved '
              'hospital remains available offline.',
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
                label: const Text('Use my location'),
              ),
            ),
            const SizedBox(height: AppSpacing.standard),
            Row(
              children: [
                Expanded(
                  child: Divider(
                    color: context.colors.textSecondary.withValues(
                      alpha: 0.2,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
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
                    color: context.colors.textSecondary.withValues(
                      alpha: 0.2,
                    ),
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
                    decoration: const InputDecoration(
                      hintText: 'e.g. Bauchi or Ningi',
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
  final Future<void> Function(
    HospitalSearchResult,
    SafetyCircleContact?,
  ) onSave;
  final Future<void> Function({
    HospitalSearchResult? result,
    String? area,
  }) onOpenMaps;
  final VoidCallback onOpenLocationSettings;
  final VoidCallback onOpenAppSettings;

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
      HospitalSearchFailed(:final failure) => Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _Message(
              icon: PhosphorIconsRegular.info,
              text: _failureMessage(failure),
            ),
            const SizedBox(height: AppSpacing.tight),
            if (failure == HospitalSearchFailure.locationServiceOff)
              OutlinedButton.icon(
                onPressed: onOpenLocationSettings,
                icon: const Icon(Icons.location_on_outlined),
                label: const Text('Open location settings'),
              ),
            if (failure == HospitalSearchFailure.locationDeniedForever)
              OutlinedButton.icon(
                onPressed: onOpenAppSettings,
                icon: const Icon(Icons.settings_outlined),
                label: const Text('Open Bloom settings'),
              ),
            OutlinedButton.icon(
              onPressed: () => onOpenMaps(
                area: _areaFromFailure(failure),
              ),
              icon: const Icon(Icons.map_outlined),
              label: const Text('Search hospitals in Google Maps'),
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
                    text: 'We couldn’t find any hospitals $areaLabel in '
                        'OpenStreetMap. Try a nearby town or use Google Maps '
                        'to search more broadly.',
                  ),
                  const SizedBox(height: AppSpacing.tight),
                  OutlinedButton.icon(
                    onPressed: () => onOpenMaps(
                      area: areaLabel.replaceFirst('near ', ''),
                    ),
                    icon: const Icon(Icons.map_outlined),
                    label: const Text('Search in Google Maps'),
                  ),
                ],
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${results.length} ${results.length == 1 ? 'place' : 'places'} $areaLabel',
                    style: context.text.titleMedium,
                  ),
                  const SizedBox(height: AppSpacing.tight),
                  Text(
                    'Details come from public map data and may be out of '
                    'date. Please call to confirm before you travel.',
                    style: secondary,
                  ),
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
                    onPressed: () => onOpenMaps(
                      area: areaLabel.replaceFirst('near ', ''),
                    ),
                    icon: const Icon(Icons.map_outlined),
                    label: const Text('Explore more in Google Maps'),
                  ),
                ],
              ),
    };
  }

  static String _areaFromFailure(HospitalSearchFailure failure) {
    return switch (failure) {
      HospitalSearchFailure.locationDenied ||
      HospitalSearchFailure.locationDeniedForever ||
      HospitalSearchFailure.locationServiceOff ||
      HospitalSearchFailure.locationUnavailable => 'near me',
      _ => 'near me',
    };
  }

  static String _failureMessage(HospitalSearchFailure failure) {
    return switch (failure) {
      HospitalSearchFailure.offline =>
        'We couldn’t connect to the hospital search service. Check your '
            'internet connection and try again. You can also search in Google Maps.',
      HospitalSearchFailure.timedOut =>
        'The hospital search is taking too long. Please try again or use '
            'Google Maps instead.',
      HospitalSearchFailure.placeNotFound =>
        'We couldn’t find that place. Check the spelling or try a nearby '
            'town or LGA.',
      HospitalSearchFailure.locationDenied =>
        'Bloom doesn’t have location permission. You can still search by '
            'town or LGA above.',
      HospitalSearchFailure.locationDeniedForever =>
        'Location permission is disabled for Bloom. You can enable it in '
            'your phone settings or search by town or LGA.',
      HospitalSearchFailure.locationServiceOff =>
        'Your phone’s location service is switched off. Turn it on or '
            'search by town or LGA.',
      HospitalSearchFailure.locationUnavailable =>
        'We couldn’t determine your location. Try again or search by '
            'town or LGA.',
      HospitalSearchFailure.serviceError =>
        'The hospital search service is temporarily unavailable. Please '
            'try again or continue in Google Maps.',
    };
  }
}

class _Message extends StatelessWidget {
  const _Message({
    required this.icon,
    required this.text,
  });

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
          PhosphorIcon(
            icon,
            color: context.colors.icon,
            size: 22,
          ),
          const SizedBox(width: AppSpacing.standard),
          Expanded(
            child: Text(
              text,
              style: context.text.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }
}
