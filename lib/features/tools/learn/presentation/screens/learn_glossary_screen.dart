import 'package:bloom/core/errors/bloom_error_message.dart';
import 'package:bloom/core/widgets/custom_app_bar.dart';

import 'dart:async';

import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/core/widgets/states/app_empty_view.dart';
import 'package:bloom/core/widgets/states/app_error_view.dart';
import 'package:bloom/features/tools/learn/domain/models/learn_entry.dart';
import 'package:bloom/features/tools/learn/presentation/providers/learn_providers.dart';
import 'package:bloom/features/tools/learn/presentation/screens/learn_screen.dart';
import 'package:bloom/features/tools/learn/presentation/utils/learn_glossary_utils.dart';
import 'package:bloom/features/tools/learn/presentation/widgets/learn_style.dart';
import 'package:bloom/features/tools/learn/presentation/widgets/learn_widgets.dart';

import 'package:bloom/features/tools/phr/presentation/widgets/phr_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

/// Pregnancy glossary: search on top, an A to Z strip, then terms grouped by
/// letter. The search box and the strip stay put while the list scrolls, so
/// she can jump to another letter from anywhere.
class LearnGlossaryScreen extends ConsumerStatefulWidget {
  const LearnGlossaryScreen({super.key});

  @override
  ConsumerState<LearnGlossaryScreen> createState() =>
      _LearnGlossaryScreenState();
}

class _LearnGlossaryScreenState extends ConsumerState<LearnGlossaryScreen> {
  static const _debounce = Duration(milliseconds: 250);

  final _controller = TextEditingController();
  final Map<String, GlobalKey> _sectionKeys = {};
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

  void _jumpTo(String letter) {
    final target = _sectionKeys[letter]?.currentContext;
    if (target == null) return;
    Scrollable.ensureVisible(
      target,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final glossary = ref.watch(learnGlossaryProvider);

    return Scaffold(
      backgroundColor: context.colors.background,
      appBar: const CustomAppBar(showBack: true, showSkip: false),
      body: glossary.when(
        skipLoadingOnReload: true,
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => AppErrorView(
          onRetry: () => ref.invalidate(learnGlossaryProvider),
          message: BloomErrorMessage.from(error),
        ),
        data: (entries) {
          if (entries.isEmpty) {
            return const AppEmptyView(
              title: 'No terms yet',
              message: 'Pregnancy terms will appear here.',
            );
          }
          return _content(context, GlossarySections.from(entries));
        },
      ),
    );
  }

  Widget _content(BuildContext context, GlossarySections sections) {
    final searching = _query.isNotEmpty;
    final rose = LearnAccent.rose.resolve(context);

    return SafeArea(
      child: Column(
        children: [
          Padding(
            padding: phrScreenInsets,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    LearnIconTile(
                      icon: PhosphorIconsRegular.bookOpenText,
                      color: rose,
                      size: 52,
                    ),
                    SizedBox(width: AppSpacing.standard),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Pregnancy glossary',
                            style: context.text.headlineSmall,
                          ),
                          Text(
                            sections.termCount == 1
                                ? '1 term'
                                : '${sections.termCount} terms',
                            style: context.text.bodyMedium?.copyWith(
                              color: context.colors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: AppSpacing.standard),
                LearnSearchField(
                  controller: _controller,
                  hint: 'Search pregnancy terms',
                  onChanged: _onQueryChanged,
                ),
                if (!searching) ...[
                  SizedBox(height: AppSpacing.standard),
                  _LetterStrip(sections: sections, onTap: _jumpTo),
                ],
                SizedBox(height: AppSpacing.standard),
              ],
            ),
          ),
          Expanded(
            child: searching
                ? _SearchList(query: _query)
                : _SectionList(
                    sections: sections,
                    keyFor: (letter) =>
                        _sectionKeys.putIfAbsent(letter, GlobalKey.new),
                  ),
          ),
        ],
      ),
    );
  }
}

class _LetterStrip extends StatelessWidget {
  const _LetterStrip({required this.sections, required this.onTap});

  final GlossarySections sections;
  final ValueChanged<String> onTap;

  @override
  Widget build(BuildContext context) {
    final letters = [
      if (sections.hasLetter('#')) '#',
      ...GlossarySections.alphabet,
    ];

    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: letters.length,
        separatorBuilder: (context, index) => const SizedBox(width: 6),
        itemBuilder: (context, index) {
          final letter = letters[index];
          final enabled = sections.hasLetter(letter);
          final accent = LearnAccent.rose.resolve(context);

          return Semantics(
            button: enabled,
            enabled: enabled,
            label: enabled ? 'Jump to $letter' : '$letter, no terms',
            child: Material(
              color: enabled
                  ? accent.withValues(alpha: 0.12)
                  : Colors.transparent,
              shape: const CircleBorder(),
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: enabled ? () => onTap(letter) : null,
                child: SizedBox.square(
                  dimension: 40,
                  child: Center(
                    child: Text(
                      letter,
                      style: context.text.labelLarge?.copyWith(
                        color: enabled
                            ? accent
                            : context.colors.textSecondary.withValues(
                                alpha: 0.35,
                              ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

/// Browse mode: every letter with terms, each with its own header.
///
/// A plain scroll view plus Column (not a lazy list) so every section has a
/// built context and the letter strip can always scroll to it. Fine for a few
/// hundred short rows.
class _SectionList extends StatelessWidget {
  const _SectionList({required this.sections, required this.keyFor});

  final GlossarySections sections;
  final GlobalKey Function(String letter) keyFor;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: phrScreenInsets + EdgeInsets.only(bottom: AppSpacing.section),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final letter in sections.letters) ...[
            KeyedSubtree(
              key: keyFor(letter),
              child: _LetterHeader(letter: letter),
            ),
            SizedBox(height: AppSpacing.tight),
            _TermCard(entries: sections.sections[letter]!),
            SizedBox(height: AppSpacing.group),
          ],
          const LearnFootnote(),
        ],
      ),
    );
  }
}

class _LetterHeader extends StatelessWidget {
  const _LetterHeader({required this.letter});

  final String letter;

  @override
  Widget build(BuildContext context) {
    final accent = LearnAccent.rose.resolve(context);

    return Row(
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: accent.withValues(alpha: 0.12),
          ),
          child: Center(
            child: Text(
              letter,
              style: context.text.titleMedium?.copyWith(color: accent),
            ),
          ),
        ),
        SizedBox(width: AppSpacing.tight + 4),
        Expanded(
          child: Divider(
            height: 1,
            color: context.colors.textSecondary.withValues(alpha: 0.15),
          ),
        ),
      ],
    );
  }
}

class _TermCard extends StatelessWidget {
  const _TermCard({required this.entries});

  final List<LearnEntry> entries;

  @override
  Widget build(BuildContext context) {
    return LearnGroupedCard(
      rows: [
        for (final entry in entries)
          LearnRow(
            icon: entry.visual.icon,
            color: entry.visual.accent.resolve(context),
            title: entry.title,
            subtitle: entry.summary,
            onTap: () => openLearnEntry(context, entry),
          ),
      ],
    );
  }
}

/// Search mode: one flat list of matching terms, best-first by title.
/// The repository searches guides too, so keep only glossary terms here.
class _SearchList extends ConsumerWidget {
  const _SearchList({required this.query});

  final String query;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final results = ref.watch(learnSearchProvider(query));

    return results.when(
      skipLoadingOnReload: true,
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stackTrace) => AppErrorView(
        onRetry: () => ref.invalidate(learnSearchProvider(query)),
        message: BloomErrorMessage.from(error),
      ),
      data: (entries) {
        final terms = GlossarySections.from(
          entries.where((entry) => !entry.isToolGuide),
        ).sections.values.expand((list) => list).toList();

        if (terms.isEmpty) {
          return AppEmptyView(
            title: 'No terms match “$query”',
            message: 'Try a shorter word, or check the spelling.',
          );
        }

        return SingleChildScrollView(
          padding:
              phrScreenInsets + EdgeInsets.only(bottom: AppSpacing.section),
          child: _TermCard(entries: terms),
        );
      },
    );
  }
}
