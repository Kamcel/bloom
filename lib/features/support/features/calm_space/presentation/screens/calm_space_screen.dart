import 'package:bloom/core/widgets/states/app_empty_view.dart';
import 'package:bloom/features/support/features/calm_space/data/models/calm_practice.dart';
import 'package:bloom/features/support/features/calm_space/presentation/provider/calm_space_provider.dart';
import 'package:bloom/features/support/features/calm_space/presentation/screens/calm_history_screen.dart';
import 'package:bloom/features/support/features/calm_space/presentation/widgets/calm_navigation.dart';
import 'package:bloom/features/support/features/calm_space/presentation/widgets/calm_practice_detail_screen.dart';
import 'package:bloom/features/support/features/calm_space/presentation/widgets/calm_practice_list.dart';
import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CalmSpaceScreen extends ConsumerWidget {
  const CalmSpaceScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final practices = ref.watch(calmPracticesProvider);

    void openPractice(CalmPractice practice) {
      Navigator.of(context)
          .push(calmFlowRoute(CalmPracticeDetailScreen(practice: practice)));
    }

    return Scaffold(
      appBar: AppBar(title: Text(l10n.supportCalmSpaceTitle)),
      body: SafeArea(
        child: practices.isEmpty
            ? AppEmptyView(
                title: l10n.calmSpacePreparingTitle,
                message: l10n.calmSpacePreparingMessage,
              )
            : CalmPracticeList(
                practices: practices,
                onOpenPractice: openPractice,
                onOpenHistory: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => const CalmHistoryScreen(),
                    ),
                  );
                },
              ),
      ),
    );
  }
}
