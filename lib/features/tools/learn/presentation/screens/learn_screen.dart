import 'dart:async';

import 'package:bloom/core/router/routes.dart';
import 'package:bloom/core/theme/app_colors.dart';
import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/core/widgets/app_nav_bar.dart';
import 'package:bloom/core/widgets/states/app_empty_view.dart';
import 'package:bloom/core/widgets/states/app_error_view.dart';
import 'package:bloom/features/tools/learn/domain/models/learn_entry.dart';
import 'package:bloom/features/tools/learn/presentation/providers/learn_providers.dart';
import 'package:bloom/features/tools/learn/presentation/screens/learn_glossary_detail_screen.dart';
import 'package:bloom/features/tools/learn/presentation/screens/learn_glossary_screen.dart';
import 'package:bloom/features/tools/learn/presentation/screens/learn_guide_detail_screen.dart';
import 'package:bloom/features/tools/learn/presentation/screens/learn_guides_screen.dart';
import 'package:bloom/features/tools/learn/presentation/widgets/learn_style.dart';
import 'package:bloom/features/tools/learn/presentation/widgets/learn_widgets.dart';

import 'package:bloom/features/tools/phr/presentation/widgets/phr_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

/// Learn landing page.
///
/// Reads the two bundled lists for the cards and counts, and the repository's
/// `search` (through `learnSearchProvider`) while she types. Everything comes
/// from the bundled JSON, so it works offline.
class LearnScreen extends ConsumerStatefulWidget {
  const LearnScreen({super.key, this.showBack = true});

  /// Pass false if Learn is a top-level tab with nothing to go back to.
  final bool showBack;

  @override
  ConsumerState<LearnScreen> createState() => _LearnScreenState();
}

class _LearnScreenState extends ConsumerState<LearnScreen> {
  static const _debounce = Duration(milliseconds: 250);

  final _controller = TextEditingController();
  Timer? _timer;
  String _query = '';

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _onQueryChanged(String text) {
    _timer?.cancel();
    _timer = Timer(_debounce, () {
      if (mounted) setState(() => _query = text.trim());
    });
  }

  @override
  Widget build(BuildContext context) {
    final guides = ref.watch(learnToolGuidesProvider);
    final glossary = ref.watch(learnGlossaryProvider);

    return Scaffold(
      backgroundColor: context.colors.background,
      appBar: LearnTopBar(showBack: widget.showBack),
      bottomNavigationBar: AppNavBar(
        currentIndex: 3,
        onTap: (index) {
          switch (index) {
            case 0:
              context.go(Routes.homeScreen);
              break;
            case 1:
              context.go(Routes.myPregnancyScreen);
              break;
            case 2:
              context.go(Routes.supportScreen);
              break;
            case 3:
              context.go(Routes.learnScreen);
              break;
            case 4:
              context.go(Routes.profileScreen);
              break;
          }
        },
      ),
      body: _body(context, guides, glossary),
    );
  }

  Widget _body(
    BuildContext context,
    AsyncValue<List<LearnEntry>> guides,
    AsyncValue<List<LearnEntry>> glossary,
  ) {
    if (guides.hasError || glossary.hasError) {
      return AppEmptyView(
        title: 'Couldn’t load Learn',
        message: 'Please try again.',
        actionLabel: 'Try again',
        onAction: () {
          ref.invalidate(learnToolGuidesProvider);
          ref.invalidate(learnGlossaryProvider);
        },
      );
    }

    final guideList = guides.value;
    final glossaryList = glossary.value;
    if (guideList == null || glossaryList == null) {
      return const Center(child: CircularProgressIndicator());
    }

    return SafeArea(
      child: ListView(
        padding: phrScreenInsets + EdgeInsets.only(bottom: AppSpacing.section),
        children: [
          Text('Learn', style: context.text.headlineLarge),
          SizedBox(height: AppSpacing.tight),
          Text(
            'Simple guides and plain-language explanations to help you feel '
            'confident with Bloom and your pregnancy.',
            style: context.text.bodyLarge?.copyWith(
              color: context.colors.textSecondary,
            ),
          ),
          SizedBox(height: AppSpacing.group),
          LearnSearchField(
            controller: _controller,
            hint: 'Search guides and pregnancy terms',
            onChanged: _onQueryChanged,
          ),
          SizedBox(height: AppSpacing.group),
          if (_query.isNotEmpty)
            _SearchResults(query: _query)
          else
            ..._browse(context, guideList, glossaryList),
        ],
      ),
    );
  }

  List<Widget> _browse(
    BuildContext context,
    List<LearnEntry> guides,
    List<LearnEntry> glossary,
  ) {
    if (guides.isEmpty && glossary.isEmpty) {
      return [
        const AppEmptyView(
          title: 'Nothing here yet',
          message: 'New guides and terms will appear here.',
        ),
      ];
    }

    final featured = guides.isEmpty
        ? null
        : guides.firstWhere(
            (g) => g.id == 'due-date-calculator',
            orElse: () => guides.first,
          );
    final more = guides.where((g) => g.id != featured?.id).take(4).toList();

    void openGuides() => Navigator.of(
      context,
    ).push(MaterialPageRoute<void>(builder: (_) => const LearnGuidesScreen()));
    void openGlossary() => Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => const LearnGlossaryScreen()),
    );

    return [
      if (featured != null) ...[
        _HeroCard(
          entry: featured,
          onTap: () => openLearnEntry(context, featured),
        ),
        SizedBox(height: AppSpacing.group),
      ],
      Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: _ExploreCard(
              icon: PhosphorIconsRegular.compass,
              accent: LearnAccent.lavender,
              title: 'How to use Bloom',
              count: '${guides.length} guides',
              onTap: openGuides,
            ),
          ),
          SizedBox(width: AppSpacing.standard),
          Expanded(
            child: _ExploreCard(
              icon: PhosphorIconsRegular.bookOpenText,
              accent: LearnAccent.rose,
              title: 'Pregnancy glossary',
              count: '${glossary.length} terms, A to Z',
              onTap: openGlossary,
            ),
          ),
        ],
      ),
      if (more.isNotEmpty) ...[
        SizedBox(height: AppSpacing.group),
        LearnSectionTitle(
          title: 'More guides',
          actionLabel: 'See all',
          onAction: openGuides,
        ),
        SizedBox(height: AppSpacing.tight),
        LearnGroupedCard(
          rows: [
            for (final guide in more)
              LearnRow(
                icon: guide.visual.icon,
                color: guide.visual.accent.resolve(context),
                title: guide.title,
                subtitle: guide.summary,
                onTap: () => openLearnEntry(context, guide),
              ),
          ],
        ),
      ],
      SizedBox(height: AppSpacing.section),
      const LearnFootnote(),
    ];
  }
}

/// Opens the right detail page for a guide or a glossary term.
void openLearnEntry(BuildContext context, LearnEntry entry) {
  Navigator.of(context).push(
    MaterialPageRoute<void>(
      builder: (_) => entry.isToolGuide
          ? LearnGuideDetailScreen(entry: entry)
          : LearnGlossaryDetailScreen(entry: entry),
    ),
  );
}

class _HeroCard extends StatelessWidget {
  const _HeroCard({required this.entry, required this.onTap});

  final LearnEntry entry;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final onPrimary = context.colors.onPrimary;

    return Semantics(
      button: true,
      label: 'Featured guide: ${entry.title}',
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(AppRadius.feature),
        clipBehavior: Clip.antiAlias,
        child: Ink(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [AppColor.deepLavender, AppColor.primaryDeep],
            ),
          ),
          child: InkWell(
            onTap: onTap,
            child: Stack(
              children: [
                // Soft shapes, so the card has some life without an image.
                Positioned(
                  right: -30,
                  top: -30,
                  child: _Bubble(size: 150, alpha: 0.10, color: onPrimary),
                ),
                Positioned(
                  right: 50,
                  bottom: -40,
                  child: _Bubble(size: 110, alpha: 0.07, color: onPrimary),
                ),
                Padding(
                  padding: EdgeInsets.all(AppSpacing.group),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 56,
                        height: 56,
                        decoration: BoxDecoration(
                          color: onPrimary.withValues(alpha: 0.18),
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Center(
                          child: PhosphorIcon(
                            entry.visual.icon,
                            color: onPrimary,
                            size: 28,
                          ),
                        ),
                      ),
                      SizedBox(height: AppSpacing.section),
                      Text(
                        'START HERE',
                        style: context.text.labelSmall?.copyWith(
                          color: onPrimary.withValues(alpha: 0.8),
                          letterSpacing: 1.2,
                        ),
                      ),
                      SizedBox(height: AppSpacing.tight),
                      Text(
                        entry.title,
                        style: context.text.headlineSmall?.copyWith(
                          color: onPrimary,
                        ),
                      ),
                      SizedBox(height: AppSpacing.tight),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Expanded(
                            child: Text(
                              entry.summary,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: context.text.bodyMedium?.copyWith(
                                color: onPrimary.withValues(alpha: 0.9),
                              ),
                            ),
                          ),
                          SizedBox(width: AppSpacing.standard),
                          Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: onPrimary.withValues(alpha: 0.7),
                                width: 1.5,
                              ),
                            ),
                            child: Center(
                              child: PhosphorIcon(
                                PhosphorIconsRegular.arrowRight,
                                color: onPrimary,
                                size: 20,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Bubble extends StatelessWidget {
  const _Bubble({required this.size, required this.alpha, required this.color});

  final double size;
  final double alpha;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color.withValues(alpha: alpha),
      ),
    );
  }
}

class _ExploreCard extends StatelessWidget {
  const _ExploreCard({
    required this.icon,
    required this.accent,
    required this.title,
    required this.count,
    required this.onTap,
  });

  final IconData icon;
  final LearnAccent accent;
  final String title;
  final String count;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = accent.resolve(context);

    return Material(
      color: color.withValues(alpha: 0.08),
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.feature),
        side: BorderSide(color: color.withValues(alpha: 0.2)),
      ),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.all(AppSpacing.standard),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              LearnIconTile(icon: icon, color: color, size: 52),
              SizedBox(height: AppSpacing.standard),
              Text(title, style: context.text.titleMedium),
              SizedBox(height: 2),
              Text(
                count,
                style: context.text.bodySmall?.copyWith(
                  color: context.colors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Live results for what she's typing, guides and terms together.
class _SearchResults extends ConsumerWidget {
  const _SearchResults({required this.query});

  final String query;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final results = ref.watch(learnSearchProvider(query));

    return results.when(
      skipLoadingOnReload: true,
      loading: () => const Padding(
        padding: EdgeInsets.symmetric(vertical: 32),
        child: Center(child: CircularProgressIndicator()),
      ),
      error: (error, stackTrace) => AppErrorView(
        onRetry: () => ref.invalidate(learnSearchProvider(query)),
        message: '$error',
      ),
      data: (entries) {
        if (entries.isEmpty) {
          return Padding(
            padding: EdgeInsets.only(top: AppSpacing.group),
            child: AppEmptyView(
              title: 'Nothing found for “$query”',
              message: 'Try a shorter word, like “due date” or “scan”.',
            ),
          );
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              entries.length == 1 ? '1 result' : '${entries.length} results',
              style: context.text.labelLarge?.copyWith(
                color: context.colors.textSecondary,
              ),
            ),
            SizedBox(height: AppSpacing.tight),
            LearnGroupedCard(
              rows: [
                for (final entry in entries)
                  LearnRow(
                    icon: entry.visual.icon,
                    color: entry.visual.accent.resolve(context),
                    tag: entry.isToolGuide ? 'Guide' : 'Glossary',
                    title: entry.title,
                    subtitle: entry.summary,
                    onTap: () => openLearnEntry(context, entry),
                  ),
              ],
            ),
          ],
        );
      },
    );
  }
}
