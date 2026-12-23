import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/core/utils/edd_calculator.dart';
import 'package:bloom/features/my_pregnancy/data/models/pregnancy_record.dart';
import 'package:bloom/features/my_pregnancy/data/models/pregnancy_week_data.dart';
import 'package:bloom/features/my_pregnancy/presentation/provider/pregnancy_controller.dart';
import 'package:bloom/features/my_pregnancy/presentation/provider/pregnancy_week_content_controller.dart';
import 'package:bloom/features/my_pregnancy/presentation/widgets/expandable_information.dart';
import 'package:bloom/features/my_pregnancy/presentation/widgets/horizontal_step_selector.dart';
import 'package:bloom/features/my_pregnancy/presentation/widgets/info_banner.dart';
import 'package:bloom/features/my_pregnancy/presentation/widgets/guidance_card.dart';
import 'package:bloom/features/my_pregnancy/presentation/widgets/pregnancy_exercise_section.dart';
import 'package:bloom/features/my_pregnancy/presentation/widgets/pregnancy_glance_section.dart';
import 'package:bloom/features/my_pregnancy/presentation/widgets/section_heading.dart';
import 'package:bloom/features/my_pregnancy/presentation/widgets/week_overview.dart';
import 'package:bloom/features/my_pregnancy/presentation/widgets/week_story_card.dart';
import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Shown once both the pregnancy record and weekly content have loaded.
class PregnancySuccessView extends ConsumerStatefulWidget {
  const PregnancySuccessView({
    super.key,
    required this.record,
    required this.weeks,
    this.initialWeek,
  });

  final PregnancyRecord record;
  final List<PregnancyWeekData> weeks;
  final int? initialWeek;

  @override
  ConsumerState<PregnancySuccessView> createState() =>
      _PregnancySuccessViewState();
}

class _PregnancySuccessViewState extends ConsumerState<PregnancySuccessView> {
  int? _selectedWeek;

  @override
  void initState() {
    super.initState();
    _selectedWeek = widget.initialWeek;
  }

  Future<void> _refresh() async {
    await ref.read(pregnancyControllerProvider.notifier).refreshPregnancy();
    await ref.read(pregnancyWeekContentControllerProvider.notifier).refresh();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    final availableWeeks = widget.weeks.map((w) => w.weekNumber).toList()
      ..sort();

    final dueDate = widget.record.effectiveDueDate;
    final currentWeek = dueDate == null ? null : gestationalAge(dueDate).weeks;
    final minWeek = availableWeeks.first;
    final maxWeek = availableWeeks.last;

    final selectedWeek =
        _selectedWeek != null && availableWeeks.contains(_selectedWeek)
        ? _selectedWeek!
        : minWeek;

    final week = widget.weeks.firstWhere((w) => w.weekNumber == selectedWeek);

    return RefreshIndicator(
      onRefresh: _refresh,
      child: ListView(
        padding: const EdgeInsets.only(bottom: AppSpacing.breathing),
        children: [
          HorizontalStepSelector(
            title: l10n.pregnancyJourneyTitle,
            weeks: availableWeeks,
            selectedWeek: selectedWeek,
            onChanged: (value) => setState(() => _selectedWeek = value),
            surfaceColor: context.colors.background,
            textColor: context.colors.textPrimary,
          ),

          if (currentWeek != null &&
              currentWeek != selectedWeek &&
              currentWeek >= minWeek &&
              currentWeek <= maxWeek)
            InfoBanner(
              message: l10n.pregnancyCurrentWeekBanner(
                currentWeek,
                selectedWeek,
              ),
            ),

          if (currentWeek == null)
            InfoBanner(message: l10n.pregnancyDatesUnavailable),

          // Cross-fades when another week is picked.
          AnimatedSwitcher(
            duration: context.reduceMotion
                ? Duration.zero
                : const Duration(milliseconds: 250),
            child: Column(
              key: ValueKey(selectedWeek),
              children: [
                WeekOverview(week: week),
                ...week.tips.map((tip) => GuidanceCard(content: tip)),
                WeekStoryCard(
                  baby: week.babyDevelopment,
                  body: week.maternalChanges,
                ),
                if (week.weekNumber >= 3) PregnancyGlanceSection(week: week),
              ],
            ),
          ),

          SectionHeading(
            title: l10n.pregnancyLearnMoreTitle,
            subtitle: l10n.pregnancyLearnMoreSubtitle,
          ),
          PregnancyExerciseSection(weekNumber: selectedWeek),

          ExpandableInformation(
            title: l10n.pregnancyHormonesTitle,
            icon: Icons.bubble_chart_outlined,
            content: week.hcgInfo,
            fallback: l10n.pregnancyHormonesFallback,
          ),
          ExpandableInformation(
            title: l10n.pregnancyContractionsTitle,
            icon: Icons.waves_rounded,
            content: week.contractionInfo,
            fallback: l10n.pregnancyContractionsFallback,
          ),
        ],
      ),
    );
  }
}
