import 'package:bloom/core/router/routes.dart';
import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';

import 'package:bloom/features/home/presentation/widgets/daily_support_card.dart';
import 'package:bloom/features/home/presentation/widgets/home_baby_size.dart';
import 'package:bloom/features/home/presentation/widgets/home_card.dart';
import 'package:bloom/features/home/presentation/widgets/home_header.dart';
import 'package:bloom/features/home/presentation/widgets/home_text.dart';
import 'package:bloom/features/home/presentation/widgets/mood_check_in_card.dart';
import 'package:bloom/features/home/presentation/widgets/pregnancy_overview_card.dart';
import 'package:bloom/features/home/presentation/widgets/safety_circle_preview_card.dart';
import 'package:bloom/features/my_pregnancy/data/models/pregnancy_state.dart';
import 'package:bloom/features/my_pregnancy/presentation/provider/pregnancy_controller.dart';

import 'package:bloom/features/profile/presentation/providers/user_profile_providers.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/provider/mood_view_provider.dart';

import 'package:bloom/features/tools/phr/presentation/widgets/phr_ui.dart';
import 'package:bloom/features/tools/safety_circle/presentation/provider/safety_circle_provider.dart';
import 'package:bloom/core/utils/edd_calculator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// Home.
///
/// A `CustomScrollView` with a pinned collapsing header (see
/// `HomeHeaderDelegate`) followed by the cards. When she lets go partway
/// through the collapse, the header settles fully open or fully closed.
///
/// What this screen can't know is passed in:
/// - [userId]: lets it read her name and photo. Without it the greeting says
///   "Welcome to Bloom" and the avatar shows a person icon.
/// - [onOpenProfile] / [onOpenNotifications]: where the avatar and bell go.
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

  /// If she stops scrolling with the header half-collapsed, finish the job.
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
    await ref.read(pregnancyControllerProvider.notifier).refreshPregnancy();
  }

  @override
  Widget build(BuildContext context) {
    final pregnancyState = ref.watch(pregnancyControllerProvider);
    final todayMood = ref.watch(todayMoodEntryProvider);
    final safetyContacts = ref.watch(safetyCircleContactsProvider());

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
                  greeting: greetingFor(now),
                  dayPart: dayPartAt(now),
                  firstName: firstName,
                  avatarName: profile?.name,
                  avatarUrl: profile?.avatarUrl,
                  hasUnread: widget.hasUnreadNotifications,
                  onAvatarTap: widget.onOpenProfile,
                  onBellTap: widget.onOpenNotifications,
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
                      child: _pregnancyCard(context, pregnancyState),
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
                      child: safetyContacts.when(
                        data: (contacts) => SafetyCirclePreviewCard(
                          // Hidden contacts stay out of Home.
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
                        'A little more supported, every step of the way.',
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

  Widget _pregnancyCard(BuildContext context, PregnancyState state) {
    return state.when(
      initial: () => const HomeInfoCard.loading(),
      loading: () => const HomeInfoCard.loading(),
      empty: () => const HomeInfoCard.message(
        title: 'Your pregnancy journey',
        message: 'Your pregnancy information will appear here.',
      ),
      error: (message) => HomeInfoCard.message(
        title: 'We couldn’t load your pregnancy',
        message: message,
        onRetry: () =>
            ref.read(pregnancyControllerProvider.notifier).refreshPregnancy(),
      ),
      success: (record) {
        final dueDate = record.effectiveDueDate;
        final weeks = dueDate == null ? null : gestationalAge(dueDate).weeks;

        return PregnancyOverviewCard(
          dueDate: dueDate,
          babySize: weeks == null ? null : babySizeForWeek(weeks),
          onTap: () => context.push(Routes.myPregnancyScreen),
        );
      },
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

  // Keeps the card built when it scrolls away, so it doesn't replay.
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
