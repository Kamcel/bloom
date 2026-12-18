import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/onboarding/data/models/onboarding_questions_page.dart';
import 'package:bloom/features/onboarding/presentation/providers/onboarding_controller.dart';
import 'package:bloom/l10n/app_localizations.dart';
import 'package:csc_picker_plus/csc_picker_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class OnbaordingPersonal extends ConsumerStatefulWidget {
  final OnboardingQuestionsPage questionsPage;

  const OnbaordingPersonal({super.key, required this.questionsPage});

  @override
  ConsumerState<OnbaordingPersonal> createState() => _OnbaordingPersonalState();
}

class _OnbaordingPersonalState extends ConsumerState<OnbaordingPersonal>
    with AutomaticKeepAliveClientMixin {
  final TextEditingController _firstNameController = TextEditingController();

  String? _initialCountry;
  String? _initialState;
  String? _initialCity;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();

    final data = ref.read(onboardingControllerProvider).value?.data;

    _firstNameController.text = data?.name ?? '';
    _initialCountry = data?.country;
    _initialState = data?.state;
    _initialCity = data?.city;
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    ref.listen<String?>(
      onboardingControllerProvider.select((a) => a.value?.data.name),
      (previous, next) {
        if (next == null || next.isEmpty) return;

        if (_firstNameController.text.isEmpty &&
            _firstNameController.text != next) {
          _firstNameController.text = next;
        }
      },
    );

    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context)!;

    final fieldDecoration = BoxDecoration(
      color: colors.surfaceContainerHighest,
      borderRadius: BorderRadius.circular(8.0),
      border: Border.all(color: colors.outline),
    );

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (widget.questionsPage.title.isNotEmpty) ...[
            Text(
              widget.questionsPage.title,
              style: textTheme.headlineLarge?.copyWith(
                color: colors.onSurface,
                fontWeight: FontWeight.w600,
              ),
            ),
            Gap.vMin,
          ],
          if (widget.questionsPage.subTitle.isNotEmpty) ...[
            Text(
              widget.questionsPage.subTitle,
              style: textTheme.bodyLarge?.copyWith(
                color: colors.onSurfaceVariant,
                fontWeight: FontWeight.w400,
              ),
            ),
            Gap.vGroup,
          ],
          Text(
            l10n.onboardingFirstName,
            style: textTheme.bodyLarge?.copyWith(
              color: colors.onSurfaceVariant,
              fontWeight: FontWeight.w400,
            ),
          ),
          Gap.vMin,
          TextFormField(
            controller: _firstNameController,
            style: TextStyle(color: colors.onSurface),
            textCapitalization: TextCapitalization.words,
            onChanged: (value) {
              ref.read(onboardingControllerProvider.notifier).updateName(value);
            },
            decoration: InputDecoration(
              hintText: l10n.onboardingFirstNameHint,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.0),
              ),
            ),
          ),
          Gap.vGroup,
          Text(
            l10n.onboardingLocation,
            style: textTheme.bodyLarge?.copyWith(
              color: colors.onSurfaceVariant,
              fontWeight: FontWeight.w400,
            ),
          ),
          Gap.vMin,
          CSCPickerPlus(
            layout: Layout.vertical,
            showStates: true,
            showCities: true,
            currentCountry: _initialCountry,
            currentState: _initialState,
            currentCity: _initialCity,
            dropdownDecoration: fieldDecoration,
            disabledDropdownDecoration: fieldDecoration.copyWith(
              color: colors.surfaceContainerHighest.withValues(alpha: 0.5),
            ),
            selectedItemStyle: textTheme.bodyLarge?.copyWith(
              color: colors.onSurface,
            ),
            dropdownHeadingStyle: textTheme.titleMedium?.copyWith(
              color: colors.onSurface,
              fontWeight: FontWeight.w600,
            ),
            dropdownItemStyle: textTheme.bodyMedium?.copyWith(
              color: colors.onSurface,
            ),
            onCountryChanged: (value) {
              ref
                  .read(onboardingControllerProvider.notifier)
                  .updateCountry(value);
            },
            onStateChanged: (value) {
              ref
                  .read(onboardingControllerProvider.notifier)
                  .updateState(value);
            },
            onCityChanged: (value) {
              ref.read(onboardingControllerProvider.notifier).updateCity(value);
            },
          ),
        ],
      ),
    );
  }
}
