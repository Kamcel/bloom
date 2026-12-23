import 'package:bloom/core/widgets/ticket_card.dart';
import 'package:bloom/core/router/routes.dart';
import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/core/utils/edd_calculator.dart';

import 'package:bloom/features/home/presentation/widgets/daily_support_card.dart';
import 'package:bloom/features/home/presentation/widgets/home_baby_size.dart';
import 'package:bloom/features/home/presentation/widgets/home_card.dart';
import 'package:bloom/features/home/presentation/widgets/home_header.dart';
import 'package:bloom/features/home/presentation/widgets/home_text.dart';
import 'package:bloom/features/home/presentation/widgets/mood_check_in_card.dart';
import 'package:bloom/features/home/presentation/widgets/pregnancy_overview_card.dart';
import 'package:bloom/features/home/presentation/widgets/safety_circle_preview_card.dart';

import 'package:bloom/features/my_pregnancy/data/models/pregnancy_state.dart';
import 'package:bloom/features/my_pregnancy/data/models/pregnancy_week_content_state.dart';
import 'package:bloom/features/my_pregnancy/data/models/pregnancy_week_data.dart';
import 'package:bloom/features/my_pregnancy/presentation/provider/pregnancy_controller.dart';
import 'package:bloom/features/my_pregnancy/presentation/provider/pregnancy_week_content_controller.dart';

import 'package:bloom/features/profile/presentation/providers/user_profile_providers.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/provider/mood_view_provider.dart';

import 'package:bloom/features/tools/phr/presentation/provider/phr_provider.dart';
import 'package:bloom/features/tools/phr/presentation/widgets/phr_ui.dart';
import 'package:bloom/features/tools/safety_circle/presentation/provider/safety_circle_provider.dart';

import 'package:bloom/l10n/app_localizations.dart';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// Home.
///
/// A CustomScrollView with a pinned collapsing header followed by the cards.
class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({
    super.key,
    this.userId,
    this.onOpenProfile,
    this.onOpenNotifications,
    this.hasUnreadNotifications = false,
  });

  final String? userId;
  final VoidCallback? onOpenProfile;
  final VoidCallback? onOpenNotifications;
  final bool hasUnreadNotifications;

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final _scroll = ScrollController();

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  /// If scrolling stops with the header half-collapsed, finish the animation.
  void _settleHeader() {
    if (!_scroll.hasClients) return;

    const range = HomeHeaderDelegate.collapseRange;
    final offset = _scroll.offset;

    if (offset <= 0 || offset >= range) return;

    _scroll.animateTo(
      offset < range / 2 ? 0 : range,
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOutCubic,
    );
  }

  Future<void> _refresh() async {
    ref.invalidate(safetyCircleContactsProvider());
    ref.invalidate(phrRecordsProvider);
    await ref.read(pregnancyControllerProvider.notifier).refreshPregnancy();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    final pregnancyState = ref.watch(pregnancyControllerProvider);
    final weekContentState = ref.watch(pregnancyWeekContentControllerProvider);
    final todayMood = ref.watch(todayMoodEntryProvider);
    final safetyContacts = ref.watch(safetyCircleContactsProvider());
    final phrRecords = ref.watch(phrRecordsProvider);

    final userId = widget.userId;

    final profile = userId == null
        ? null
        : ref.watch(userProfileProvider(userId)).value;

    final firstName = firstNameOf(profile?.name);

    final now = DateTime.now();
    final topInset = MediaQuery.paddingOf(context).top;
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    final sidePadding = phrScreenInsets.left;

    return Scaffold(
      backgroundColor: context.colors.background,
      body: NotificationListener<ScrollEndNotification>(
        onNotification: (notification) {
          if (notification.depth == 0) _settleHeader();
          return false;
        },
        child: RefreshIndicator(
          onRefresh: _refresh,
          edgeOffset: topInset + HomeHeaderDelegate.toolbarHeight,
          child: CustomScrollView(
            controller: _scroll,
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              SliverPersistentHeader(
                pinned: true,
                delegate: HomeHeaderDelegate(
                  topInset: topInset,
                  horizontalPadding: sidePadding,
                  greeting: switch (dayPartAt(now)) {
                    DayPart.morning => l10n.homeGreetingMorning,
                    DayPart.afternoon => l10n.homeGreetingAfternoon,
                    DayPart.evening => l10n.homeGreetingEvening,
                  },
                  dayPart: dayPartAt(now),
                  firstName: firstName,
                  avatarName: profile?.name,
                  avatarUrl: profile?.avatarUrl,
                  hasUnread: widget.hasUnreadNotifications,
                  onAvatarTap: widget.onOpenProfile,
                  onBellTap: () => context.push(Routes.learnScreen),
                ),
              ),
              SliverPadding(
                padding: EdgeInsets.fromLTRB(
                  sidePadding,
                  AppSpacing.tight,
                  sidePadding,
                  bottomInset + AppSpacing.section,
                ),
                sliver: SliverList.list(
                  children: [
                    _Reveal(
                      index: 0,
                      child: _pregnancyCard(
                        context,
                        pregnancyState,
                        weekContentState,
                      ),
                    ),
                    SizedBox(height: AppSpacing.standard),
                    _Reveal(
                      index: 1,
                      child: MoodCheckInCard(
                        mood: todayMood?.mood,
                        onTap: () => context.push(Routes.moodCheckInScreen),
                      ),
                    ),
                    SizedBox(height: AppSpacing.standard),
                    _Reveal(
                      index: 2,
                      child: DailySupportCard(
                        firstName: firstName,
                        onTap: () => context.push(Routes.supportScreen),
                      ),
                    ),
                    SizedBox(height: AppSpacing.standard),
                    _Reveal(
                      index: 3,
                      child: _PhrHomeCard(
                        recordCount: phrRecords.maybeWhen(
                          data: (records) => records.length,
                          orElse: () => null,
                        ),
                        onTap: () => context.push(Routes.phrHomeScreen),
                      ),
                    ),
                    SizedBox(height: AppSpacing.standard),
                    _Reveal(
                      index: 4,
                      child: safetyContacts.when(
                        data: (contacts) => SafetyCirclePreviewCard(
                          contactNames: [
                            for (final contact in contacts)
                              if (!contact.isHidden &&
                                  contact.name.trim().isNotEmpty)
                                contact.name,
                          ],
                          onTap: () => context.push(Routes.safetyCircleScreen),
                        ),
                        loading: () => const HomeInfoCard.loading(),
                        error: (error, stackTrace) => SafetyCirclePreviewCard(
                          contactNames: const [],
                          onTap: () => context.push(Routes.safetyCircleScreen),
                        ),
                      ),
                    ),
                    SizedBox(height: AppSpacing.group),
                    Center(
                      child: Text(
                        l10n.homeTagline,
                        textAlign: TextAlign.center,
                        style: context.text.bodySmall?.copyWith(
                          color: context.colors.textSecondary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _pregnancyCard(
    BuildContext context,
    PregnancyState state,
    PregnancyWeekContentState weekContentState,
  ) {
    final l10n = AppLocalizations.of(context)!;

    return state.when(
      initial: () => const HomeInfoCard.loading(),
      loading: () => const HomeInfoCard.loading(),
      empty: () => HomeInfoCard.message(
        title: l10n.homeYourJourney,
        message: l10n.homePregnancyInfoMessage,
      ),
      error: (message) => HomeInfoCard.message(
        title: l10n.homePregnancyLoadErrorTitle,
        message: message,
        onRetry: () =>
            ref.read(pregnancyControllerProvider.notifier).refreshPregnancy(),
      ),
      success: (record) {
        final dueDate = record.effectiveDueDate;

        final weeks = dueDate == null ? null : gestationalAge(dueDate).weeks;

        final List<PregnancyWeekData> weeklyContent = weekContentState
            .maybeWhen(
              success: (weeks) => weeks,
              orElse: () => <PregnancyWeekData>[],
            );

        final babySize = weeks == null
            ? null
            : babySizeForWeek(weeks, weeklyContent);

        return PregnancyOverviewCard(
          dueDate: dueDate,
          babySize: babySize,
          onTap: () {
            context.push(Routes.myPregnancyScreen, extra: weeks);
          },
        );
      },
    );
  }
}

class _PhrHomeCard extends StatelessWidget {
  const _PhrHomeCard({required this.recordCount, required this.onTap});

  final int? recordCount;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    final subtitle = recordCount == null
        ? l10n.homePhrSubtitle
        : recordCount == 0
        ? l10n.homePhrEmpty
        : l10n.homePhrRecordsSaved(recordCount!);

    return TicketCard(
      onTap: onTap,
      color: const Color(0xFFF6DFD3),
      semanticLabel: '${l10n.homePhrTitle}. $subtitle',
      footer: subtitle,
      title: Text(
        l10n.homePhrTitle,
        style: context.text.headlineMedium?.copyWith(color: HomeInk.text),
      ),
      art: const TicketArt(
        child: Icon(
          Icons.medical_information_outlined,
          color: Color(0xFFB77B9B),
          size: 40,
        ),
      ),
    );
  }
}

/// Fades and lifts a card in, one after another, the first time it appears.
class _Reveal extends StatefulWidget {
  const _Reveal({required this.index, required this.child});

  final int index;
  final Widget child;

  @override
  State<_Reveal> createState() => _RevealState();
}

class _RevealState extends State<_Reveal> with AutomaticKeepAliveClientMixin {
  bool _shown = false;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();

    Future<void>.delayed(Duration(milliseconds: 90 * widget.index), () {
      if (mounted) setState(() => _shown = true);
    });
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    if (context.reduceMotion) return widget.child;

    return AnimatedSlide(
      offset: _shown ? Offset.zero : const Offset(0, 0.06),
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeOutCubic,
      child: AnimatedOpacity(
        opacity: _shown ? 1 : 0,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeOut,
        child: widget.child,
      ),
    );
  }
}
