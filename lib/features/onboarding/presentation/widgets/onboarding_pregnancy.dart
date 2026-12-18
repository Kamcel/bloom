import 'package:bloom/core/models/dating_method.dart';
import 'package:bloom/core/models/dating_result.dart';
import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/core/utils/date_util.dart';
import 'package:bloom/core/utils/edd_calculator.dart';
import 'package:bloom/features/onboarding/data/models/onboarding_data.dart';
import 'package:bloom/features/onboarding/data/models/onboarding_questions_page.dart';
import 'package:bloom/features/onboarding/presentation/providers/onboarding_controller.dart';
import 'package:bloom/l10n/app_localizations.dart';
import 'package:dropdown_flutter/custom_dropdown.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

extension DatingMethodLabel on DatingMethod {
  String localizedLabel(AppLocalizations l10n) => switch (this) {
    DatingMethod.lastMenstrualPeriod => l10n.onboardingDatingLmp,
    DatingMethod.conceptionDate => l10n.onboardingDatingConception,
    DatingMethod.ivfTransfer => l10n.onboardingDatingIvf,
    DatingMethod.ultrasound => l10n.onboardingDatingUltrasound,
    DatingMethod.knownDueDate => l10n.onboardingDatingKnownDueDate,
    DatingMethod.unknown => l10n.onboardingDatingUnknown,
    DatingMethod.providerConfirmed => l10n.onboardingDatingProviderConfirmed,
  };
}

class OnboardingPregnancy extends ConsumerStatefulWidget {
  final OnboardingQuestionsPage questionsPage;

  const OnboardingPregnancy({super.key, required this.questionsPage});

  @override
  ConsumerState<OnboardingPregnancy> createState() =>
      _OnboardingPregnancyState();
}

class _OnboardingPregnancyState extends ConsumerState<OnboardingPregnancy>
    with AutomaticKeepAliveClientMixin {
  static const List<int> _cycleLengths = [
    20,
    21,
    22,
    23,
    24,
    25,
    26,
    27,
    28,
    29,
    30,
    31,
    32,
    33,
    34,
    35,
    36,
    37,
    38,
    39,
    40,
  ];

  final TextEditingController _dateController = TextEditingController();

  DatingMethod _selectedMethod = DatingMethod.lastMenstrualPeriod;
  DateTime? _selectedDate;

  bool _cyclesRegular = true;
  int _cycleLengthDays = 28;

  int _gestationalWeeks = 8;
  int _gestationalDays = 0;
  int _embryoAgeDays = 5;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();

    final data = ref.read(onboardingControllerProvider).value?.data;
    if (data == null) return;

    _restoreFromData(data);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _initializeController();
    });
  }

  @override
  void dispose() {
    _dateController.dispose();
    super.dispose();
  }

  void _restoreFromData(OnboardingData data) {
    _selectedMethod = data.datingMethod ?? DatingMethod.lastMenstrualPeriod;

    _cyclesRegular = data.cyclesRegular ?? true;
    _cycleLengthDays = data.cycleLengthDays ?? 28;

    _gestationalWeeks = data.ultrasoundGestationalWeeks ?? 8;
    _gestationalDays = data.ultrasoundGestationalDays ?? 0;

    _embryoAgeDays = data.ivfEmbryoAgeDays ?? 5;

    _selectedDate = switch (_selectedMethod) {
      DatingMethod.lastMenstrualPeriod => data.lastMenstrualPeriod,
      DatingMethod.conceptionDate => data.conceptionDate,
      DatingMethod.ivfTransfer => data.ivfTransferDate,
      DatingMethod.ultrasound => data.ultrasoundDate,
      DatingMethod.knownDueDate => data.knownDueDate,
      DatingMethod.providerConfirmed => data.providerConfirmedDueDate,
      DatingMethod.unknown => null,
    };

    _dateController.text = _selectedDate?.dateFormat() ?? '';
  }

  void _initializeController() {
    final controller = ref.read(onboardingControllerProvider.notifier);
    final data = ref.read(onboardingControllerProvider).value?.data;
    if (data == null) return;

    final updated = data.copyWith(
      datingMethod: data.datingMethod ?? _selectedMethod,
      cyclesRegular: data.cyclesRegular ?? _cyclesRegular,
      cycleLengthDays: data.cycleLengthDays ?? _cycleLengthDays,
      ultrasoundGestationalWeeks: data.datingMethod == DatingMethod.ultrasound
          ? _gestationalWeeks
          : data.ultrasoundGestationalWeeks,
      ultrasoundGestationalDays: data.datingMethod == DatingMethod.ultrasound
          ? _gestationalDays
          : data.ultrasoundGestationalDays,
      ivfEmbryoAgeDays: data.datingMethod == DatingMethod.ivfTransfer
          ? _embryoAgeDays
          : data.ivfEmbryoAgeDays,
    );

    if (updated != data) controller.updateData(updated);
  }

  bool get _requiresDate => _selectedMethod != DatingMethod.unknown;

  bool get _isDueDateMethod =>
      _selectedMethod == DatingMethod.knownDueDate ||
      _selectedMethod == DatingMethod.providerConfirmed;

  String _dateFieldLabel(AppLocalizations l10n) => switch (_selectedMethod) {
    DatingMethod.lastMenstrualPeriod => l10n.onboardingFirstDayLastPeriod,
    DatingMethod.conceptionDate => l10n.onboardingConceptionDate,
    DatingMethod.ivfTransfer => l10n.onboardingTransferDate,
    DatingMethod.ultrasound => l10n.onboardingScanDate,
    DatingMethod.knownDueDate => l10n.onboardingEstimatedDueDate,
    DatingMethod.providerConfirmed => l10n.onboardingProviderConfirmedDueDate,
    DatingMethod.unknown => '',
  };

  DateTime get _firstDate => _isDueDateMethod
      ? DateUtils.dateOnly(DateTime.now())
      : DateUtils.dateOnly(DateTime.now().subtract(const Duration(days: 300)));

  DateTime get _lastDate => _isDueDateMethod
      ? DateUtils.dateOnly(DateTime.now().add(const Duration(days: 300)))
      : DateUtils.dateOnly(DateTime.now());

  bool get _cycleLengthOutsideTypicalRange =>
      _cycleLengthDays < 21 || _cycleLengthDays > 35;

  String? _cycleGuidance(AppLocalizations l10n) {
    if (!_cyclesRegular) {
      return l10n.onboardingIrregularCycleGuidance;
    }

    if (_cycleLengthOutsideTypicalRange) {
      return l10n.onboardingUnusualCycleGuidance;
    }

    return null;
  }

  String _localizedDatingError(String message, AppLocalizations l10n) {
    return switch (message) {
      'The last period date cannot be in the future.' =>
        l10n.onboardingDateCannotBeFuture,
      'That date is too long ago for a current pregnancy.' =>
        l10n.onboardingDateTooOld,
      'Gestational weeks must be between 0 and 40.' =>
        l10n.onboardingInvalidGestationalWeeks,
      'Gestational days must be between 0 and 6.' =>
        l10n.onboardingErrorGestationalDays,
      'Gestational age cannot exceed 40 weeks.' =>
        l10n.onboardingGestationalAgeTooHigh,
      'The scan date cannot be in the future.' =>
        l10n.onboardingDateCannotBeFuture,
      'The conception date cannot be in the future.' =>
        l10n.onboardingDateCannotBeFuture,
      'The transfer date cannot be in the future.' =>
        l10n.onboardingDateCannotBeFuture,
      'Embryo age must be 3, 5 or 6 days.' => l10n.onboardingErrorEmbryoAge,
      _ => message,
    };
  }

  ({DatingResult? result, String? error}) _computeDating(
    AppLocalizations l10n,
  ) {
    if (!_requiresDate) {
      return (result: null, error: null);
    }

    final date = _selectedDate;

    if (date == null) {
      return (result: null, error: null);
    }

    try {
      final result = switch (_selectedMethod) {
        DatingMethod.lastMenstrualPeriod => eddFromLastPeriod(
          lastPeriod: date,
          cyclesRegular: _cyclesRegular,
          cycleLengthDays: _cycleLengthDays,
        ),
        DatingMethod.conceptionDate => eddFromConception(date),
        DatingMethod.ivfTransfer => eddFromIvfTransfer(
          transferDate: date,
          embryoAgeDays: _embryoAgeDays,
        ),
        DatingMethod.ultrasound => eddFromUltrasound(
          scanDate: date,
          gestationalWeeks: _gestationalWeeks,
          gestationalDays: _gestationalDays,
        ),
        DatingMethod.knownDueDate => DatingResult(
          edd: dateOnly(date),
          method: DatingMethod.knownDueDate,
          confidence: DatingConfidence.good,
          note: l10n.onboardingUserProvidedDueDateNote,
        ),
        DatingMethod.providerConfirmed => providerConfirmedEdd(date),
        DatingMethod.unknown => null,
      };

      return (result: result, error: null);
    } on ArgumentError catch (e) {
      return (
        result: null,
        error: _localizedDatingError(e.message.toString(), l10n),
      );
    }
  }

  String? _localizedResultNote(String? note, AppLocalizations l10n) {
    if (note == null) return null;

    if (note.startsWith('When cycles vary')) {
      return l10n.onboardingIrregularDatingNote;
    }

    if (note.startsWith('Based on the due date you provided')) {
      return l10n.onboardingUserProvidedDueDateNote;
    }

    return note;
  }

  void _selectMethod(DatingMethod? value) {
    if (value == null) return;

    final data = ref.read(onboardingControllerProvider).asData?.value.data;

    setState(() {
      _selectedMethod = value;

      _selectedDate = switch (value) {
        DatingMethod.lastMenstrualPeriod => data?.lastMenstrualPeriod,
        DatingMethod.conceptionDate => data?.conceptionDate,
        DatingMethod.ivfTransfer => data?.ivfTransferDate,
        DatingMethod.ultrasound => data?.ultrasoundDate,
        DatingMethod.knownDueDate => data?.knownDueDate,
        DatingMethod.providerConfirmed => data?.providerConfirmedDueDate,
        DatingMethod.unknown => null,
      };

      _dateController.text = _selectedDate?.dateFormat() ?? '';

      _cyclesRegular = data?.cyclesRegular ?? _cyclesRegular;
      _cycleLengthDays = data?.cycleLengthDays ?? _cycleLengthDays;

      _gestationalWeeks = data?.ultrasoundGestationalWeeks ?? 8;
      _gestationalDays = data?.ultrasoundGestationalDays ?? 0;
      _embryoAgeDays = data?.ivfEmbryoAgeDays ?? 5;
    });

    if (data == null) return;

    ref
        .read(onboardingControllerProvider.notifier)
        .updateData(
          data.copyWith(
            datingMethod: value,
            cyclesRegular: value == DatingMethod.lastMenstrualPeriod
                ? _cyclesRegular
                : data.cyclesRegular,
            cycleLengthDays: value == DatingMethod.lastMenstrualPeriod
                ? _cycleLengthDays
                : data.cycleLengthDays,
            ultrasoundGestationalWeeks: value == DatingMethod.ultrasound
                ? _gestationalWeeks
                : data.ultrasoundGestationalWeeks,
            ultrasoundGestationalDays: value == DatingMethod.ultrasound
                ? _gestationalDays
                : data.ultrasoundGestationalDays,
            ivfEmbryoAgeDays: value == DatingMethod.ivfTransfer
                ? _embryoAgeDays
                : data.ivfEmbryoAgeDays,
          ),
        );
  }

  Future<void> _pickDate() async {
    final fallback = _isDueDateMethod ? _firstDate : _lastDate;
    final rawInitial = _selectedDate ?? fallback;

    final initial = rawInitial.isBefore(_firstDate)
        ? _firstDate
        : rawInitial.isAfter(_lastDate)
        ? _lastDate
        : rawInitial;

    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: _firstDate,
      lastDate: _lastDate,
    );

    if (!mounted || picked == null) return;

    setState(() {
      _selectedDate = picked;
      _dateController.text = picked.dateFormat();
    });

    final controller = ref.read(onboardingControllerProvider.notifier);

    switch (_selectedMethod) {
      case DatingMethod.lastMenstrualPeriod:
        controller.updateLastMenstrualPeriod(picked);
        break;
      case DatingMethod.conceptionDate:
        controller.updateConceptionDate(picked);
        break;
      case DatingMethod.ivfTransfer:
        controller.updateIVFTransferDate(picked);
        break;
      case DatingMethod.ultrasound:
        controller.updateUltrasoundDate(picked);
        break;
      case DatingMethod.knownDueDate:
        controller.updateKnownDueDate(picked);
        break;
      case DatingMethod.providerConfirmed:
        controller.updateProviderConfirmedDueDate(picked);
        break;
      case DatingMethod.unknown:
        break;
    }
  }

  void _updateCycleRegularity(bool value) {
    setState(() {
      _cyclesRegular = value;
    });

    ref
        .read(onboardingControllerProvider.notifier)
        .updateCycleRegularity(value);
  }

  void _updateCycleLength(int? value) {
    if (value == null) return;

    setState(() {
      _cycleLengthDays = value;
    });

    ref.read(onboardingControllerProvider.notifier).updateCycleLength(value);
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context)!;

    final datingState = _computeDating(l10n);
    final cycleGuidance = _cycleGuidance(l10n);

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.onboardingPregnancyTitle,
            style: textTheme.headlineLarge?.copyWith(
              color: colors.onSurface,
              fontWeight: FontWeight.w600,
            ),
          ),
          Gap.vMin,
          Text(
            l10n.onboardingPregnancySubtitle,
            style: textTheme.bodyLarge?.copyWith(
              color: colors.onSurfaceVariant,
              fontWeight: FontWeight.w400,
            ),
          ),
          Gap.vGroup,
          Text(
            l10n.onboardingDatingQuestion,
            style: textTheme.bodyLarge?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
          Gap.vMin,
          DropdownFlutter<DatingMethod>(
            items: DatingMethod.values,
            initialItem: _selectedMethod,
            headerBuilder: (context, selectedItem, enabled) {
              return Text(
                selectedItem.localizedLabel(l10n),
                style: textTheme.bodyLarge?.copyWith(color: colors.onSurface),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              );
            },
            listItemBuilder: (context, item, isSelected, onItemSelect) {
              return Text(
                item.localizedLabel(l10n),
                style: textTheme.bodyLarge?.copyWith(
                  color: colors.onSurface,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                ),
              );
            },
            onChanged: _selectMethod,
          ),
          if (_requiresDate) ...[
            Gap.vStandard,
            Text(
              _dateFieldLabel(l10n),
              style: textTheme.bodyLarge?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
            Gap.vMin,
            TextFormField(
              controller: _dateController,
              readOnly: true,
              style: TextStyle(color: colors.onSurface),
              onTap: _pickDate,
              decoration: InputDecoration(
                hintText: l10n.onboardingSelectDate,
                suffixIcon: const Icon(Icons.calendar_today_outlined),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
              ),
            ),
          ],
          if (_selectedMethod == DatingMethod.lastMenstrualPeriod) ...[
            Gap.vStandard,
            Text(
              l10n.onboardingCyclesRegularQuestion,
              style: textTheme.bodyLarge?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
            SwitchListTile.adaptive(
              contentPadding: EdgeInsets.zero,
              title: Text(
                _cyclesRegular
                    ? l10n.onboardingCyclesRegularYes
                    : l10n.onboardingCyclesRegularNo,
                style: textTheme.bodyMedium?.copyWith(color: colors.onSurface),
              ),
              value: _cyclesRegular,
              onChanged: _updateCycleRegularity,
            ),
            Gap.vMin,
            Text(
              l10n.onboardingCycleLengthQuestion,
              style: textTheme.bodyLarge?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
            Gap.vMin,
            DropdownFlutter<int>(
              items: _cycleLengths,
              initialItem: _cycleLengthDays,
              headerBuilder: (context, selectedDays, enabled) {
                return Text(
                  l10n.onboardingDays(selectedDays),
                  style: textTheme.bodyLarge?.copyWith(color: colors.onSurface),
                );
              },
              listItemBuilder: (context, days, isSelected, onItemSelect) {
                return Text(
                  l10n.onboardingDays(days),
                  style: textTheme.bodyLarge?.copyWith(
                    color: colors.onSurface,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                  ),
                );
              },
              onChanged: _updateCycleLength,
            ),
            if (cycleGuidance != null) ...[
              Gap.vMin,
              Text(
                cycleGuidance,
                style: textTheme.bodySmall?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
            ],
          ],
          if (_selectedMethod == DatingMethod.ultrasound) ...[
            Gap.vStandard,
            Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<int>(
                    initialValue: _gestationalWeeks,
                    decoration: InputDecoration(
                      labelText: l10n.onboardingWeeks,
                      border: const OutlineInputBorder(),
                    ),
                    items: List.generate(
                      41,
                      (w) => DropdownMenuItem(
                        value: w,
                        child: Text(l10n.onboardingWeeksShort(w)),
                      ),
                    ),
                    onChanged: (v) {
                      if (v == null) return;

                      setState(() {
                        _gestationalWeeks = v;
                      });

                      ref
                          .read(onboardingControllerProvider.notifier)
                          .updateUltrasoundGestationalWeeks(v);
                    },
                  ),
                ),
                Gap.hStandard,
                Expanded(
                  child: DropdownButtonFormField<int>(
                    initialValue: _gestationalDays,
                    decoration: InputDecoration(
                      labelText: l10n.onboardingDaysLabel,
                      border: const OutlineInputBorder(),
                    ),
                    items: List.generate(
                      7,
                      (d) => DropdownMenuItem(
                        value: d,
                        child: Text(l10n.onboardingDays(d)),
                      ),
                    ),
                    onChanged: (v) {
                      if (v == null) return;

                      setState(() {
                        _gestationalDays = v;
                      });

                      ref
                          .read(onboardingControllerProvider.notifier)
                          .updateUltrasoundGestationalDays(v);
                    },
                  ),
                ),
              ],
            ),
          ],
          if (_selectedMethod == DatingMethod.ivfTransfer) ...[
            Gap.vStandard,
            DropdownButtonFormField<int>(
              initialValue: _embryoAgeDays,
              decoration: InputDecoration(
                labelText: l10n.onboardingEmbryoAge,
                border: const OutlineInputBorder(),
              ),
              items: const [3, 5, 6]
                  .map(
                    (age) => DropdownMenuItem(
                      value: age,
                      child: Text(l10n.onboardingEmbryoDay(age)),
                    ),
                  )
                  .toList(),
              onChanged: (v) {
                if (v == null) return;

                setState(() {
                  _embryoAgeDays = v;
                });

                ref
                    .read(onboardingControllerProvider.notifier)
                    .updateIVFEmbryoAge(v);
              },
            ),
          ],
          if (_selectedMethod == DatingMethod.unknown) ...[
            Gap.vStandard,
            Text(
              l10n.onboardingUnknownDatingGuidance,
              style: textTheme.bodyMedium?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
          ],
          if (datingState.error != null) ...[
            Gap.vMin,
            Text(
              datingState.error!,
              style: textTheme.bodySmall?.copyWith(color: colors.error),
            ),
          ] else if (datingState.result != null) ...[
            Gap.vStandard,
            Builder(
              builder: (context) {
                final result = datingState.result!;
                final age = gestationalAge(result.edd);
                final currentTrimester = trimester(result.edd);

                final confidenceLabel =
                    result.confidence == DatingConfidence.confirmed
                    ? l10n.onboardingConfidenceConfirmed
                    : result.confidence == DatingConfidence.low
                    ? l10n.onboardingConfidenceNeedsConfirmation
                    : l10n.onboardingConfidenceEstimated;

                final resultNote = _localizedResultNote(result.note, l10n);

                return Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(AppSpacing.standard),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(AppSpacing.standard),
                    color: colors.primaryContainer,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.tight,
                          vertical: AppSpacing.tight / 2,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(999),
                          color: colors.surface,
                        ),
                        child: Text(
                          confidenceLabel,
                          style: textTheme.labelMedium?.copyWith(
                            color: colors.onSurface,
                          ),
                        ),
                      ),
                      Gap.vMin,
                      Text(
                        l10n.onboardingEstimatedDueDate,
                        style: textTheme.bodyMedium?.copyWith(
                          color: colors.onPrimaryContainer,
                        ),
                      ),
                      Gap.vMin,
                      Text(
                        result.edd.dateFormat(),
                        style: textTheme.headlineMedium?.copyWith(
                          color: colors.onPrimaryContainer,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Gap.vMin,
                      Text(
                        l10n.onboardingGestationalAge(
                          age.weeks,
                          age.days,
                          currentTrimester,
                        ),
                        style: textTheme.bodyLarge?.copyWith(
                          color: colors.onPrimaryContainer,
                        ),
                      ),
                      if (resultNote != null) ...[
                        Gap.vMin,
                        Text(
                          resultNote,
                          style: textTheme.bodySmall?.copyWith(
                            color: colors.onPrimaryContainer,
                          ),
                        ),
                      ],
                    ],
                  ),
                );
              },
            ),
          ],
        ],
      ),
    );
  }
}
