import 'package:bloom/core/router/routes.dart';
import 'package:bloom/features/my_pregnancy/data/models/pregnancy_state.dart';
import 'package:bloom/features/my_pregnancy/presentation/provider/pregnancy_controller.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/provider/mood_view_provider.dart';
import 'package:bloom/features/tools/safety_circle/presentation/provider/safety_circle_provider.dart';
import 'package:bloom/features/home/presentation/widgets/home_greeting_section.dart';
import 'package:bloom/features/home/presentation/widgets/pregnancy_overview_card.dart';
import 'package:bloom/features/home/presentation/widgets/baby_growth_preview_card.dart';
import 'package:bloom/features/home/presentation/widgets/mood_check_in_card.dart';
import 'package:bloom/features/home/presentation/widgets/daily_support_card.dart';
import 'package:bloom/features/home/presentation/widgets/safety_circle_preview_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pregnancyState = ref.watch(pregnancyControllerProvider);
    final todayMood = ref.watch(todayMoodEntryProvider);
    final safetyContacts = ref.watch(safetyCircleContactsProvider());

    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  const HomeGreetingSection(),
                  const SizedBox(height: 24),

                  pregnancyState.when(
                    initial: () => const _HomeLoadingCard(),
                    loading: () => const _HomeLoadingCard(),
                    empty: () => const _HomeMessageCard(
                      title: 'Your pregnancy journey',
                      message: 'Your pregnancy information will appear here.',
                    ),
                    error: (message) => _HomeMessageCard(
                      title: 'We couldn’t load your pregnancy',
                      message: message,
                      onRetry: () => ref
                          .read(pregnancyControllerProvider.notifier)
                          .refreshPregnancy(),
                    ),
                    success: (record) => PregnancyOverviewCard(
                      dueDate: record.effectiveDueDate,
                      onTap: () => context.push(Routes.myPregnancyScreen),
                    ),
                  ),

                  const SizedBox(height: 16),

                  pregnancyState.maybeWhen(
                    success: (record) => BabyGrowthPreviewCard(
                      dueDate: record.effectiveDueDate,
                      onTap: () => context.push(Routes.myPregnancyScreen),
                    ),
                    orElse: () => const SizedBox.shrink(),
                  ),

                  const SizedBox(height: 16),

                  MoodCheckInCard(
                    mood: todayMood?.mood,
                    onTap: () => context.push(Routes.moodCheckInScreen),
                  ),

                  const SizedBox(height: 16),

                  DailySupportCard(
                    onTap: () => context.push(Routes.supportScreen),
                  ),

                  const SizedBox(height: 16),

                  safetyContacts.when(
                    data: (contacts) => SafetyCirclePreviewCard(
                      contactCount: contacts
                          .where((c) => c.name.isNotEmpty)
                          .length,
                      onTap: () => context.push(Routes.safetyCircleScreen),
                    ),
                    loading: () => const _HomeLoadingCard(),
                    error: (_, __) => SafetyCirclePreviewCard(
                      contactCount: 0,
                      onTap: () => context.push(Routes.safetyCircleScreen),
                    ),
                  ),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HomeLoadingCard extends StatelessWidget {
  const _HomeLoadingCard();

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      height: 110,
      child: Center(child: CircularProgressIndicator()),
    );
  }
}

class _HomeMessageCard extends StatelessWidget {
  const _HomeMessageCard({
    required this.title,
    required this.message,
    this.onRetry,
  });

  final String title;
  final String message;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            Text(message),
            if (onRetry != null)
              TextButton(onPressed: onRetry, child: const Text('Try again')),
          ],
        ),
      ),
    );
  }
}
