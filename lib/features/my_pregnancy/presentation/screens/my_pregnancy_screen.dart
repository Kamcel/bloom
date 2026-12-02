
import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/core/utils/edd_calculator.dart';
import 'package:bloom/features/my_pregnancy/data/models/pregnancy_measurement.dart';
import 'package:bloom/features/my_pregnancy/data/models/pregnancy_record.dart';
import 'package:bloom/features/my_pregnancy/data/models/pregnancy_state.dart';
import 'package:bloom/features/my_pregnancy/data/models/pregnancy_week_content_state.dart';
import 'package:bloom/features/my_pregnancy/data/models/pregnancy_week_data.dart';
import 'package:bloom/features/my_pregnancy/presentation/provider/pregnancy_controller.dart';
import 'package:bloom/features/my_pregnancy/presentation/provider/pregnancy_week_content_controller.dart';
import 'package:bloom/features/my_pregnancy/presentation/widgets/horizontal_step_selector.dart';
import 'package:bloom/features/my_pregnancy/presentation/widgets/stat_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MyPregnancyScreen extends ConsumerStatefulWidget {
  const MyPregnancyScreen({super.key});

  @override
  ConsumerState<MyPregnancyScreen> createState() =>
      _MyPregnancyScreenState();
}

class _MyPregnancyScreenState extends ConsumerState<MyPregnancyScreen> {
  int? _selectedWeek;

  @override
  Widget build(BuildContext context) {
    final pregnancyState = ref.watch(pregnancyControllerProvider);
    final contentState =
        ref.watch(pregnancyWeekContentControllerProvider);

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('My Pregnancy', style: context.text.headlineLarge),
            const SizedBox(height: AppSpacing.tight),
            Text(
              'Your journey, week by week',
              style: context.text.bodySmall,
            ),
          ],
        ),
      ),
      body: pregnancyState.when(
        initial: () => const _LoadingView(),
        loading: () => const _LoadingView(),
        empty: () => const _PregnancyEmptyView(),
        error: (message) => _ErrorView(
          message: message,
          onRetry: () => ref
              .read(pregnancyControllerProvider.notifier)
              .refreshPregnancy(),
        ),
        success: (record) => contentState.when(
          initial: () => const _LoadingView(),
          loading: () => const _LoadingView(),
          empty: () => const _ContentEmptyView(),
          error: (message) => _ErrorView(
            message: message,
            onRetry: () => ref
                .read(pregnancyWeekContentControllerProvider.notifier)
                .refresh(),
          ),
          success: (weeks) =>
              _buildPregnancyContent(record: record, weeks: weeks),
        ),
      ),
    );
  }

  Widget _buildPregnancyContent({
    required PregnancyRecord record,
    required List<PregnancyWeekData> weeks,
  }) {
    if (weeks.isEmpty) return const _ContentEmptyView();

    final availableWeeks = weeks.map((week) => week.weekNumber).toList()
      ..sort();

    final dueDate = record.effectiveDueDate;
    final age = dueDate == null ? null : gestationalAge(dueDate);

    final currentWeek = age?.weeks;
    final minWeek = availableWeeks.first;
    final maxWeek = availableWeeks.last;

    // Start the selector at Week 1.
    final selectedWeek = _selectedWeek != null &&
            availableWeeks.contains(_selectedWeek)
        ? _selectedWeek!
        : minWeek;

    final weekData = weeks.firstWhere(
      (week) => week.weekNumber == selectedWeek,
    );

    return RefreshIndicator(
      onRefresh: () async {
        await ref
            .read(pregnancyControllerProvider.notifier)
            .refreshPregnancy();
        await ref
            .read(pregnancyWeekContentControllerProvider.notifier)
            .refresh();
      },
      child: ListView(
        padding: const EdgeInsets.only(bottom: AppSpacing.breathing),
        children: [
          HorizontalStepSelector(
            title: 'Your pregnancy journey',
            weeks: availableWeeks,
            selectedWeek: selectedWeek,
            onChanged: (week) {
              setState(() => _selectedWeek = week);
            },
            surfaceColor: context.colors.background,
            textColor: context.colors.textPrimary,
          ),

          if (currentWeek != null &&
              currentWeek != selectedWeek &&
              currentWeek >= minWeek &&
              currentWeek <= maxWeek)
            _InfoBanner(
              message:
                  'You are currently $currentWeek weeks pregnant. '
                  'You are viewing week $selectedWeek.',
            ),

          if (currentWeek == null)
            const _InfoBanner(
              message:
                  'Your pregnancy dates are not available yet. '
                  'You can still explore the weekly information below.',
            ),

          _WeekOverview(week: weekData),

          _SectionHeading(
            title: 'Your baby this week',
            subtitle: 'A little look at how your baby is growing.',
          ),

          _BabyDevelopmentCard(week: weekData),

          // Fetal measurements are only displayed from Week 3.
          if (weekData.weekNumber >= 3) ...[
            _SectionHeading(
              title: 'Pregnancy at a glance',
              subtitle: 'General reference information for this week.',
            ),

            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.standard,
                ),
                child: Wrap(
                  spacing: AppSpacing.standard,
                  runSpacing: AppSpacing.standard,
                  children: [
                    StatCard(
                      statIcon: const Icon(Icons.straighten_rounded),
                      title: 'Size',
                      stat: _measurementText(weekData.fetalLength),
                      backgroundColor: context.colors.card,
                    ),
                    StatCard(
                      statIcon:
                          const Icon(Icons.monitor_weight_outlined),
                      title: 'Weight',
                      stat: _measurementText(weekData.fetalWeight),
                      backgroundColor: context.colors.card,
                    ),
                    StatCard(
                      statIcon: const Icon(Icons.science_outlined),
                      title: 'HCG',
                      stat: _rangeText(weekData.hcgRange),
                      backgroundColor: context.colors.card,
                    ),
                    StatCard(
                      statIcon:
                          const Icon(Icons.favorite_outline_rounded),
                      title: 'Heart rate',
                      stat: _heartRateText(weekData),
                      backgroundColor: context.colors.card,
                    ),
                  ],
                ),
              ),
            ),
          ],

          const _SectionHeading(
            title: 'Your body this week',
            subtitle:
                'Changes you may notice as your pregnancy progresses.',
          ),

          _InformationCard(content: weekData.maternalChanges),

          const _SectionHeading(
            title: 'A little guidance',
            subtitle: 'Helpful things to keep in mind this week.',
          ),

          ...weekData.tips.map(
            (tip) => _InformationCard(content: tip),
          ),

          const _SectionHeading(
            title: 'Learn more',
            subtitle: 'Explore more about your pregnancy.',
          ),

          _ExpandableInformation(
            title: 'Suggested pregnancy exercise',
            icon: Icons.directions_walk_rounded,
            content: null,
            fallback:
                'Choose gentle movement that feels comfortable for you. '
                'Ask your healthcare professional which activities are '
                'appropriate for your pregnancy.',
          ),

          _ExpandableInformation(
            title: 'Understanding pregnancy hormones',
            icon: Icons.bubble_chart_outlined,
            content: weekData.hcgInfo,
            fallback:
                'Hormonal changes support your pregnancy and may '
                'contribute to changes in your body and emotions.',
          ),

          _ExpandableInformation(
            title: 'Understanding contractions',
            icon: Icons.waves_rounded,
            content: weekData.contractionInfo,
            fallback:
                'Contractions can feel different throughout pregnancy. '
                'If you are concerned about pain, bleeding, fluid leakage, '
                'or regular contractions, contact your maternity care team.',
          ),
        ],
      ),
    );
  }

  String _measurementText(dynamic measurement) {
    if (measurement == null) return 'Not available';

    final value = measurement.value;
    final formatted = value == value.roundToDouble()
        ? value.toInt().toString()
        : value.toString();

    final unit = switch (measurement.unit) {
      MeasurementUnit.mm => 'mm',
      MeasurementUnit.cm => 'cm',
      MeasurementUnit.g => 'g',
      MeasurementUnit.kg => 'kg',
      MeasurementUnit.oz => 'oz',
      MeasurementUnit.lb => 'lb',
      _ => '',
    };

    return '$formatted $unit';
  }

  String _rangeText(dynamic range) {
    if (range == null) return 'Not available';

    return '${_formatNumber(range.minValue)}–'
        '${_formatNumber(range.maxValue)} ${range.unit}';
  }

  String _heartRateText(PregnancyWeekData week) {
    final range = week.fetalHeartRateRange;
    if (range != null) return _rangeText(range);

    final estimate = week.fetalHeartRateEstimate;
    if (estimate != null) {
      return '${_formatNumber(estimate.value)} ${estimate.unit}';
    }

    return 'Not available';
  }

  String _formatNumber(num value) {
    return value == value.roundToDouble()
        ? value.toInt().toString()
        : value.toString();
  }
}

class _WeekOverview extends StatelessWidget {
  const _WeekOverview({required this.week});

  final PregnancyWeekData week;

  @override
  Widget build(BuildContext context) {
    final imagePath = week.weekNumber <= 2
        ? 'assets/images/bloom_illustration_no_mask.png'
        : week.fetalAssetPath;

    return Padding(
      padding: const EdgeInsets.all(AppSpacing.standard),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Week ${week.weekNumber}',
            style: context.text.headlineMedium,
          ),
          const SizedBox(height: AppSpacing.tight),
          Text(
            week.weekNumber <= 2
                ? 'Your pregnancy journey is beginning'
                : week.fetalStageLabel ?? week.fruitName,
            style: context.text.bodyMedium?.copyWith(
              color: context.colors.textSecondary,
            ),
          ),
          const SizedBox(height: AppSpacing.standard),
          ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.feature),
            child: Image.asset(
              imagePath,
              width: double.infinity,
              height: 220,
              fit: BoxFit.contain,
              errorBuilder: (_, __, ___) => Container(
                height: 180,
                alignment: Alignment.center,
                color: context.colors.card,
                child: Icon(
                  Icons.child_friendly_rounded,
                  size: 64,
                  color: context.colors.icon,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BabyDevelopmentCard extends StatelessWidget {
  const _BabyDevelopmentCard({required this.week});

  final PregnancyWeekData week;

  @override
  Widget build(BuildContext context) {
    final content = week.babyDevelopment;

    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: AppSpacing.standard,
        vertical: AppSpacing.tight,
      ),
      padding: const EdgeInsets.all(AppSpacing.standard),
      decoration: BoxDecoration(
        color: context.colors.card,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(content.title, style: context.text.titleMedium),
          const SizedBox(height: AppSpacing.tight),
          Text(
            content.description,
            style: context.text.bodyMedium?.copyWith(
              color: context.colors.textSecondary,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}

class _InformationCard extends StatelessWidget {
  const _InformationCard({required this.content});

  final dynamic content;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: AppSpacing.standard,
        vertical: AppSpacing.tight,
      ),
      padding: const EdgeInsets.all(AppSpacing.standard),
      decoration: BoxDecoration(
        color: context.colors.card,
        borderRadius: BorderRadius.circular(AppRadius.card),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(content.title, style: context.text.titleMedium),
          const SizedBox(height: AppSpacing.tight),
          Text(
            content.description,
            style: context.text.bodyMedium?.copyWith(
              color: context.colors.textSecondary,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}

class _ExpandableInformation extends StatelessWidget {
  const _ExpandableInformation({
    required this.title,
    required this.icon,
    required this.content,
    required this.fallback,
  });

  final String title;
  final IconData icon;
  final dynamic content;
  final String fallback;

  @override
  Widget build(BuildContext context) {
    final description = content?.description ?? fallback;

    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: AppSpacing.standard,
        vertical: AppSpacing.tight,
      ),
      decoration: BoxDecoration(
        color: context.colors.card,
        borderRadius: BorderRadius.circular(AppRadius.card),
      ),
      child: ExpansionTile(
        leading: Icon(icon, color: context.colors.primary),
        title: Text(title, style: context.text.titleSmall),
        childrenPadding: const EdgeInsets.fromLTRB(
          AppSpacing.standard,
          0,
          AppSpacing.standard,
          AppSpacing.standard,
        ),
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              description,
              style: context.text.bodyMedium?.copyWith(
                color: context.colors.textSecondary,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionHeading extends StatelessWidget {
  const _SectionHeading({
    required this.title,
    required this.subtitle,
  });

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.standard,
        AppSpacing.section,
        AppSpacing.standard,
        AppSpacing.tight,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: context.text.titleLarge),
          const SizedBox(height: AppSpacing.tight),
          Text(
            subtitle,
            style: context.text.bodySmall?.copyWith(
              color: context.colors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoBanner extends StatelessWidget {
  const _InfoBanner({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: AppSpacing.standard,
        vertical: AppSpacing.tight,
      ),
      padding: const EdgeInsets.all(AppSpacing.standard),
      decoration: BoxDecoration(
        color: context.colors.primarySoft.withValues(alpha: 0.35),
        borderRadius: BorderRadius.circular(AppRadius.card),
      ),
      child: Text(
        message,
        style: context.text.bodySmall?.copyWith(
          color: context.colors.textPrimary,
        ),
      ),
    );
  }
}

class _LoadingView extends StatelessWidget {
  const _LoadingView();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: CircularProgressIndicator(),
    );
  }
}

class _PregnancyEmptyView extends StatelessWidget {
  const _PregnancyEmptyView();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(AppSpacing.section),
        child: Text(
          'Your pregnancy details are not available yet. '
          'Complete your pregnancy setup to see your journey here.',
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}

class _ContentEmptyView extends StatelessWidget {
  const _ContentEmptyView();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'Pregnancy week information is not available yet.',
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  const _ErrorView({
    required this.message,
    required this.onRetry,
  });

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.section),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline_rounded, size: 40),
            const SizedBox(height: AppSpacing.standard),
            const Text('Something went wrong.'),
            const SizedBox(height: AppSpacing.tight),
            Text(
              message,
              textAlign: TextAlign.center,
              style: context.text.bodySmall,
            ),
            const SizedBox(height: AppSpacing.standard),
            FilledButton(
              onPressed: onRetry,
              child: const Text('Try again'),
            ),
          ],
        ),
      ),
    );
  }
}
