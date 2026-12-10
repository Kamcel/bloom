import 'package:bloom/core/models/dating_method.dart';
import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/core/utils/date_util.dart';
import 'package:bloom/features/my_pregnancy/data/models/pregnancy_record.dart';
import 'package:bloom/features/tools/due_date_calculator/presentation/widgets/due_date_calculator_style.dart';
import 'package:bloom/features/tools/phr/presentation/widgets/phr_ui.dart';

import 'package:dropdown_flutter/custom_dropdown.dart';
import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

/// Same defaults as the onboarding dating page: regular cycles of 28 days,
/// an 8 week scan, a day 5 embryo, last period as the method.
const int _defaultCycleLength = 28;
const int _defaultScanWeeks = 8;
const int _defaultScanDays = 0;
const int _defaultEmbryoAge = 5;

/// Fills in whatever the active method needs but hasn't been answered yet,
/// so what the form shows is exactly what gets calculated and saved.
/// Only touches answers for the active method.
PregnancyRecord applyMethodDefaults(PregnancyRecord draft) {
  final method = draft.datingMethod ?? DatingMethod.lastMenstrualPeriod;

  return switch (method) {
    DatingMethod.lastMenstrualPeriod => draft.copyWith(
      datingMethod: method,
      cyclesRegular: draft.cyclesRegular ?? true,
      cycleLengthDays: draft.cycleLengthDays ?? _defaultCycleLength,
    ),
    DatingMethod.ultrasound => draft.copyWith(
      datingMethod: method,
      ultrasoundGestationalWeeks:
          draft.ultrasoundGestationalWeeks ?? _defaultScanWeeks,
      ultrasoundGestationalDays:
          draft.ultrasoundGestationalDays ?? _defaultScanDays,
    ),
    DatingMethod.ivfTransfer => draft.copyWith(
      datingMethod: method,
      ivfEmbryoAgeDays: draft.ivfEmbryoAgeDays ?? _defaultEmbryoAge,
    ),
    _ => draft.copyWith(datingMethod: method),
  };
}

/// The form half of the calculator.
///
/// It never owns the answers. It shows [draft] and reports every edit through
/// [onChanged] as a new draft, so the screen stays the single holder of the
/// draft and nothing is written until she taps Save.
///
/// Controls, labels, ranges and defaults follow the onboarding dating page so
/// the calculator feels like the same part of the app.
class DueDateInputFields extends StatelessWidget {
  const DueDateInputFields({
    super.key,
    required this.draft,
    required this.onChanged,
  });

  final PregnancyRecord draft;
  final ValueChanged<PregnancyRecord> onChanged;

  /// Onboarding offers 20 to 40. The calculator's service only accepts 21 to
  /// 35 for regular cycles and says so if she picks outside that.
  static const List<int> _cycleLengths = [
    20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, //
    31, 32, 33, 34, 35, 36, 37, 38, 39, 40,
  ];

  DatingMethod get _method =>
      draft.datingMethod ?? DatingMethod.lastMenstrualPeriod;

  void _selectMethod(DatingMethod? value) {
    if (value == null) return;
    onChanged(applyMethodDefaults(draft.copyWith(datingMethod: value)));
  }

  /// The saved answer for the active method's date.
  DateTime? get _date => switch (_method) {
    DatingMethod.lastMenstrualPeriod => draft.lastMenstrualPeriod,
    DatingMethod.conceptionDate => draft.conceptionDate,
    DatingMethod.ivfTransfer => draft.ivfTransferDate,
    DatingMethod.ultrasound => draft.ultrasoundDate,
    DatingMethod.knownDueDate => draft.knownDueDate,
    DatingMethod.providerConfirmed => draft.providerConfirmedDueDate,
    DatingMethod.unknown => null,
  };

  void _setDate(DateTime picked) {
    final date = DateTime.utc(picked.year, picked.month, picked.day);

    onChanged(switch (_method) {
      DatingMethod.lastMenstrualPeriod => draft.copyWith(
        lastMenstrualPeriod: date,
      ),
      DatingMethod.conceptionDate => draft.copyWith(conceptionDate: date),
      DatingMethod.ivfTransfer => draft.copyWith(ivfTransferDate: date),
      DatingMethod.ultrasound => draft.copyWith(ultrasoundDate: date),
      DatingMethod.knownDueDate => draft.copyWith(knownDueDate: date),
      DatingMethod.providerConfirmed => draft.copyWith(
        providerConfirmedDueDate: date,
      ),
      DatingMethod.unknown => draft,
    });
  }

  @override
  Widget build(BuildContext context) {
    final method = _method;
    final colors = context.colors;

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    // Same bounds as onboarding: due dates look ahead, everything else looks
    // back up to 300 days (the core limit for a current pregnancy).
    final firstDate = method.uiIsDueDateMethod
        ? today
        : today.subtract(const Duration(days: 300));
    final lastDate = method.uiIsDueDateMethod
        ? today.add(const Duration(days: 300))
        : today;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _SectionLabel(
          icon: PhosphorIconsRegular.calculator,
          text: 'How would you like to calculate?',
        ),
        SizedBox(height: AppSpacing.tight),
        DropdownFlutter<DatingMethod>(
          items: DatingMethod.values,
          initialItem: method,
          headerBuilder: (context, selectedItem, enabled) => Text(
            selectedItem.uiLabel,
            style: context.text.bodyLarge,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          listItemBuilder: (context, item, isSelected, onItemSelect) => Text(
            item.uiLabel,
            style: context.text.bodyLarge?.copyWith(
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
          onChanged: _selectMethod,
        ),
        SizedBox(height: AppSpacing.tight),
        Text(
          method.uiHint,
          style: context.text.bodySmall?.copyWith(color: colors.textSecondary),
        ),
        if (method != DatingMethod.unknown) ...[
          SizedBox(height: AppSpacing.group),
          _DateField(
            label: method.uiDateLabel,
            value: _date,
            first: firstDate,
            last: lastDate,
            onPicked: _setDate,
          ),
        ],
        if (method == DatingMethod.lastMenstrualPeriod) ...[
          SizedBox(height: AppSpacing.group),
          const _SectionLabel(
            icon: PhosphorIconsRegular.arrowsClockwise,
            text: 'Are your menstrual cycles generally regular?',
          ),
          SwitchListTile.adaptive(
            contentPadding: EdgeInsets.zero,
            title: Text(
              draft.cyclesRegular == false
                  ? 'No, they are irregular'
                  : 'Yes, they are regular',
              style: context.text.bodyMedium,
            ),
            value: draft.cyclesRegular ?? true,
            onChanged: (value) =>
                onChanged(draft.copyWith(cyclesRegular: value)),
          ),
          if (draft.cyclesRegular != false) ...[
            SizedBox(height: AppSpacing.tight),
            const _SectionLabel(
              icon: PhosphorIconsRegular.calendarDots,
              text: 'What is your usual cycle length?',
            ),
            SizedBox(height: AppSpacing.tight),
            DropdownFlutter<int>(
              items: _cycleLengths,
              initialItem: draft.cycleLengthDays ?? _defaultCycleLength,
              headerBuilder: (context, days, enabled) =>
                  Text('$days days', style: context.text.bodyLarge),
              listItemBuilder: (context, days, isSelected, onItemSelect) =>
                  Text(
                    '$days days',
                    style: context.text.bodyLarge?.copyWith(
                      fontWeight: isSelected
                          ? FontWeight.w600
                          : FontWeight.w400,
                    ),
                  ),
              onChanged: (value) {
                if (value != null) {
                  onChanged(draft.copyWith(cycleLengthDays: value));
                }
              },
            ),
            if (_outsideRange(draft.cycleLengthDays)) ...[
              SizedBox(height: AppSpacing.tight),
              Text(
                'Cycle lengths between 21 and 35 days can adjust your due '
                'date. Outside that range, please pick "irregular" and '
                'confirm your dating with your healthcare provider.',
                style: context.text.bodySmall?.copyWith(
                  color: colors.textSecondary,
                ),
              ),
            ],
          ],
        ],
        if (method == DatingMethod.ultrasound) ...[
          SizedBox(height: AppSpacing.group),
          const _SectionLabel(
            icon: PhosphorIconsRegular.baby,
            text: 'How far along were you at the scan?',
          ),
          SizedBox(height: AppSpacing.tight),
          Row(
            children: [
              Expanded(
                child: DropdownButtonFormField<int>(
                  initialValue:
                      draft.ultrasoundGestationalWeeks ?? _defaultScanWeeks,
                  decoration: const InputDecoration(labelText: 'Weeks'),
                  items: List.generate(
                    41,
                    (w) => DropdownMenuItem(value: w, child: Text('$w wks')),
                  ),
                  onChanged: (value) {
                    if (value != null) {
                      onChanged(
                        draft.copyWith(ultrasoundGestationalWeeks: value),
                      );
                    }
                  },
                ),
              ),
              SizedBox(width: AppSpacing.standard),
              Expanded(
                child: DropdownButtonFormField<int>(
                  initialValue:
                      draft.ultrasoundGestationalDays ?? _defaultScanDays,
                  decoration: const InputDecoration(labelText: 'Days'),
                  items: List.generate(
                    7,
                    (d) => DropdownMenuItem(value: d, child: Text('$d days')),
                  ),
                  onChanged: (value) {
                    if (value != null) {
                      onChanged(
                        draft.copyWith(ultrasoundGestationalDays: value),
                      );
                    }
                  },
                ),
              ),
            ],
          ),
        ],
        if (method == DatingMethod.ivfTransfer) ...[
          SizedBox(height: AppSpacing.group),
          DropdownButtonFormField<int>(
            initialValue: draft.ivfEmbryoAgeDays ?? _defaultEmbryoAge,
            decoration: const InputDecoration(labelText: 'Embryo age'),
            items: [
              for (final age in const [3, 5, 6])
                DropdownMenuItem(value: age, child: Text('Day $age embryo')),
            ],
            onChanged: (value) {
              if (value != null) {
                onChanged(draft.copyWith(ivfEmbryoAgeDays: value));
              }
            },
          ),
        ],
      ],
    );
  }

  static bool _outsideRange(int? days) =>
      days != null && (days < 21 || days > 35);
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        PhosphorIcon(icon, color: context.colors.primary, size: 20),
        SizedBox(width: AppSpacing.tight),
        Expanded(child: Text(text, style: context.text.labelLarge)),
      ],
    );
  }
}

/// Tappable field that opens the date picker. Shows the date with core's
/// `dateFormat()`, the same as onboarding.
class _DateField extends StatelessWidget {
  const _DateField({
    required this.label,
    required this.value,
    required this.first,
    required this.last,
    required this.onPicked,
  });

  final String label;
  final DateTime? value;
  final DateTime first;
  final DateTime last;
  final ValueChanged<DateTime> onPicked;

  Future<void> _pick(BuildContext context) async {
    final current = value == null
        ? (last.isAfter(DateTime.now()) ? first : last)
        : DateTime(value!.year, value!.month, value!.day);
    final initial = current.isBefore(first)
        ? first
        : (current.isAfter(last) ? last : current);

    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: first,
      lastDate: last,
    );
    if (picked != null) onPicked(picked);
  }

  @override
  Widget build(BuildContext context) {
    final date = value;

    return Semantics(
      button: true,
      label: label,
      child: InkWell(
        onTap: () => _pick(context),
        borderRadius: BorderRadius.circular(kPhrControlRadius),
        child: InputDecorator(
          decoration: InputDecoration(
            labelText: label,
            prefixIcon: PhosphorIcon(
              PhosphorIconsRegular.calendarBlank,
              color: context.colors.icon,
            ),
          ),
          child: Text(
            date == null ? 'Select a date' : date.dateFormat(),
            style: context.text.bodyLarge?.copyWith(
              color: date == null ? context.colors.textSecondary : null,
            ),
          ),
        ),
      ),
    );
  }
}
