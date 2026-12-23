import 'package:bloom/core/errors/bloom_error_message.dart';
import 'package:bloom/core/widgets/custom_app_bar.dart';
import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/core/widgets/states/app_empty_view.dart';
import 'package:bloom/core/widgets/states/app_error_view.dart';
import 'package:bloom/features/tools/learn/presentation/providers/learn_providers.dart';
import 'package:bloom/features/tools/learn/presentation/screens/learn_screen.dart';
import 'package:bloom/features/tools/learn/presentation/widgets/learn_style.dart';
import 'package:bloom/features/tools/learn/presentation/widgets/learn_widgets.dart';

import 'package:bloom/features/tools/phr/presentation/widgets/phr_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

/// "How to use Bloom": every tool guide in one card.
class LearnGuidesScreen extends ConsumerWidget {
  const LearnGuidesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final guides = ref.watch(learnToolGuidesProvider);

    return Scaffold(
      backgroundColor: context.colors.background,
      appBar: const CustomAppBar(showBack: true, showSkip: false),
      body: guides.when(
        skipLoadingOnReload: true,
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => AppErrorView(
          onRetry: () => ref.invalidate(learnToolGuidesProvider),
          message: BloomErrorMessage.from(error),
        ),
        data: (list) {
          if (list.isEmpty) {
            return const AppEmptyView(
              title: 'No guides yet',
              message: 'Guides for Bloom’s tools will appear here.',
            );
          }

          return SafeArea(
            child: ListView(
              padding:
                  phrScreenInsets + EdgeInsets.only(bottom: AppSpacing.section),
              children: [
                LearnPageHeader(
                  icon: PhosphorIconsRegular.compass,
                  color: LearnAccent.lavender.resolve(context),
                  title: 'How to use Bloom',
                  subtitle: list.length == 1
                      ? '1 guide'
                      : '${list.length} guides',
                ),
                SizedBox(height: AppSpacing.group),
                LearnGroupedCard(
                  rows: [
                    for (final guide in list)
                      LearnRow(
                        icon: guide.visual.icon,
                        color: guide.visual.accent.resolve(context),
                        title: guide.title,
                        subtitle: guide.summary,
                        onTap: () => openLearnEntry(context, guide),
                      ),
                  ],
                ),
                SizedBox(height: AppSpacing.section),
                const LearnFootnote(),
              ],
            ),
          );
        },
      ),
    );
  }
}
