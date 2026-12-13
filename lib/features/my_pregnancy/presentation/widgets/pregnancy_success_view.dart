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
import 'package:bloom/features/my_pregnancy/presentation/widgets/information_card.dart';
import 'package:bloom/features/my_pregnancy/presentation/widgets/pregnancy_exercise_section.dart';
import 'package:bloom/features/my_pregnancy/presentation/widgets/pregnancy_glance_section.dart';
import 'package:bloom/features/my_pregnancy/presentation/widgets/section_heading.dart';
import 'package:bloom/features/my_pregnancy/presentation/widgets/week_overview.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Shown once both the pregnancy record and the weekly content have loaded.
/// Owns the selected-week state, so the screen itself stays stateless.
class PregnancySuccessView extends ConsumerStatefulWidget {
  const PregnancySuccessView({
    super.key,
    required this.record,
    required this.weeks,
    this.initialWeek,
  });

  final PregnancyRecord record;

  /// Must not be empty. The screen shows the "content unavailable" view first.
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
    final availableWeeks = widget.weeks.map((w) => w.weekNumber).toList()
      ..sort();

    final dueDate = widget.record.effectiveDueDate;
    final currentWeek = dueDate == null ? null : gestationalAge(dueDate).weeks;
    final minWeek = availableWeeks.first;
    final maxWeek = availableWeeks.last;

    // Start the selector at the first available week.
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
            title: 'Your pregnancy journey',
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
              message:
                  'You are currently $currentWeek weeks pregnant. '
                  'You are viewing week $selectedWeek.',
            ),

          if (currentWeek == null)
            const InfoBanner(
              message:
                  'Your pregnancy dates are not available yet. '
                  'You can still explore the weekly information below.',
            ),

          WeekOverview(week: week),

          const SectionHeading(
            title: 'Your baby this week',
            subtitle: 'A little look at how your baby is growing.',
          ),
          InformationCard(content: week.babyDevelopment),

          // Fetal measurements are only displayed from Week 3.
          if (week.weekNumber >= 3) PregnancyGlanceSection(week: week),

          const SectionHeading(
            title: 'Your body this week',
            subtitle: 'Changes you may notice as your pregnancy progresses.',
          ),
          InformationCard(content: week.maternalChanges),

          const SectionHeading(
            title: 'A little guidance',
            subtitle: 'Helpful things to keep in mind this week.',
          ),
          ...week.tips.map((tip) => InformationCard(content: tip)),

          const SectionHeading(
            title: 'Learn more',
            subtitle: 'Explore more about your pregnancy.',
          ),
          PregnancyExerciseSection(weekNumber: selectedWeek),

          ExpandableInformation(
            title: 'Understanding pregnancy hormones',
            icon: Icons.bubble_chart_outlined,
            content: week.hcgInfo,
            fallback:
                'Hormonal changes support your pregnancy and may '
                'contribute to changes in your body and emotions.',
          ),
          ExpandableInformation(
            title: 'Understanding contractions',
            icon: Icons.waves_rounded,
            content: week.contractionInfo,
            fallback:
                'Contractions can feel different throughout pregnancy. '
                'If you are concerned about pain, bleeding, fluid leakage, '
                'or regular contractions, contact your maternity care team.',
          ),
        ],
      ),
    );
  }
}
