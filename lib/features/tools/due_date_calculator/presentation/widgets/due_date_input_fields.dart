import 'package:bloom/core/models/dating_method.dart';
import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/core/utils/date_util.dart';
import 'package:bloom/features/my_pregnancy/data/models/pregnancy_record.dart';
import 'package:bloom/features/tools/due_date_calculator/presentation/widgets/due_date_calculator_style.dart';
import 'package:bloom/features/tools/phr/presentation/widgets/phr_ui.dart';
import 'package:bloom/l10n/app_localizations.dart';

import 'package:dropdown_flutter/custom_dropdown.dart';
import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

const int _defaultCycleLength = 28;
const int _defaultScanWeeks = 8;
const int _defaultScanDays = 0;
const int _defaultEmbryoAge = 5;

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

class DueDateInputFields extends StatelessWidget {
  const DueDateInputFields({
    super.key,
    required this.draft,
    required this.onChanged,
  });

  final PregnancyRecord draft;
  final ValueChanged<PregnancyRecord> onChanged;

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

  DatingMethod get _method =>
      draft.datingMethod ?? DatingMethod.lastMenstrualPeriod;

  void _selectMethod(DatingMethod? value) {
    if (value == null) return;
    onChanged(applyMethodDefaults(draft.copyWith(datingMethod: value)));
  }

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
    final l10n = AppLocalizations.of(context)!;
    final method = _method;
    final colors = context.colors;

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    final firstDate = method.uiIsDueDateMethod
        ? today
        : today.subtract(const Duration(days: 300));
    final lastDate = method.uiIsDueDateMethod
        ? today.add(const Duration(days: 300))
        : today;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SectionLabel(
          icon: PhosphorIconsRegular.calculator,
          text: l10n.dueDateCalculateMethod,
        ),
        SizedBox(height: AppSpacing.tight),
        DropdownFlutter<DatingMethod>(
          items: DatingMethod.values,
          initialItem: method,
          headerBuilder: (context, selectedItem, enabled) => Text(
            selectedItem.localizedLabel(l10n),
            style: context.text.bodyLarge,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          listItemBuilder: (context, item, isSelected, onItemSelect) => Text(
            item.localizedLabel(l10n),
            style: context.text.bodyLarge?.copyWith(
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
          onChanged: _selectMethod,
        ),
        SizedBox(height: AppSpacing.tight),
        Text(
          method.localizedHint(l10n),
          style: context.text.bodySmall?.copyWith(color: colors.textSecondary),
        ),
        if (method != DatingMethod.unknown) ...[
          SizedBox(height: AppSpacing.group),
          _DateField(
            label: method.localizedDateLabel(l10n),
            placeholder: l10n.dueDateSelectDate,
            value: _date,
            first: firstDate,
            last: lastDate,
            onPicked: _setDate,
          ),
        ],
        if (method == DatingMethod.lastMenstrualPeriod) ...[
          SizedBox(height: AppSpacing.group),
          _SectionLabel(
            icon: PhosphorIconsRegular.arrowsClockwise,
            text: l10n.dueDateRegularQuestion,
          ),
          SwitchListTile.adaptive(
            contentPadding: EdgeInsets.zero,
            title: Text(
              draft.cyclesRegular == false
                  ? l10n.dueDateRegularNo
                  : l10n.dueDateRegularYes,
              style: context.text.bodyMedium,
            ),
            value: draft.cyclesRegular ?? true,
            onChanged: (value) =>
                onChanged(draft.copyWith(cyclesRegular: value)),
          ),
          if (draft.cyclesRegular != false) ...[
            SizedBox(height: AppSpacing.tight),
            _SectionLabel(
              icon: PhosphorIconsRegular.calendarDots,
              text: l10n.dueDateCycleLength,
            ),
            SizedBox(height: AppSpacing.tight),
            DropdownFlutter<int>(
              items: _cycleLengths,
              initialItem: draft.cycleLengthDays ?? _defaultCycleLength,
              headerBuilder: (context, days, enabled) =>
                  Text(l10n.dueDateDays(days), style: context.text.bodyLarge),
              listItemBuilder: (context, days, isSelected, onItemSelect) =>
                  Text(
                    l10n.dueDateDays(days),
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
                l10n.dueDateCycleRange,
                style: context.text.bodySmall?.copyWith(
                  color: colors.textSecondary,
                ),
              ),
            ],
          ],
        ],
        if (method == DatingMethod.ultrasound) ...[
          SizedBox(height: AppSpacing.group),
          _SectionLabel(
            icon: PhosphorIconsRegular.baby,
            text: l10n.dueDateScanAge,
          ),
          SizedBox(height: AppSpacing.tight),
          Row(
            children: [
              Expanded(
                child: DropdownButtonFormField<int>(
                  initialValue:
                      draft.ultrasoundGestationalWeeks ?? _defaultScanWeeks,
                  decoration: InputDecoration(labelText: l10n.dueDateWeeks),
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
                  decoration: InputDecoration(labelText: l10n.dueDateDaysLabel),
                  items: List.generate(
                    7,
                    (d) => DropdownMenuItem(
                      value: d,
                      child: Text(l10n.dueDateDays(d)),
                    ),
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
            decoration: InputDecoration(labelText: l10n.dueDateEmbryoAge),
            items: [
              for (final age in const [3, 5, 6])
                DropdownMenuItem(
                  value: age,
                  child: Text(l10n.dueDateEmbryoDay(age)),
                ),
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

class _DateField extends StatelessWidget {
  const _DateField({
    required this.label,
    required this.placeholder,
    required this.value,
    required this.first,
    required this.last,
    required this.onPicked,
  });

  final String label;
  final String placeholder;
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
            date == null ? placeholder : date.dateFormat(),
            style: context.text.bodyLarge?.copyWith(
              color: date == null ? context.colors.textSecondary : null,
            ),
          ),
        ),
      ),
    );
  }
}
