import 'package:bloom/core/widgets/states/app_empty_view.dart';
import 'package:bloom/features/support/features/calm_space/data/models/calm_practice.dart';
import 'package:bloom/features/support/features/calm_space/presentation/provider/calm_space_provider.dart';
import 'package:bloom/features/support/features/calm_space/presentation/widgets/calm_history_screen.dart';
import 'package:bloom/features/support/features/calm_space/presentation/widgets/calm_navigation.dart';
import 'package:bloom/features/support/features/calm_space/presentation/widgets/calm_practice_detail_screen.dart';

import 'package:bloom/features/support/features/calm_space/presentation/widgets/calm_practice_list.dart';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The entry point. Always available: it needs no mood check-in or assessment.
/// The catalogue is a plain list (no loading or error), so the only states
/// are "practices" and "none yet".
class CalmSpaceScreen extends ConsumerWidget {
  const CalmSpaceScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final practices = ref.watch(calmPracticesProvider);

    void openPractice(CalmPractice practice) {
      Navigator.of(context)
          .push(calmFlowRoute(CalmPracticeDetailScreen(practice: practice)));
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Calm space')),
      body: SafeArea(
        child: practices.isEmpty
            ? const AppEmptyView(
                title: 'Calm space is being prepared',
                message: 'Please check back soon.',
              )
            : CalmPracticeList(
                practices: practices,
                onOpenPractice: openPractice,
                onOpenHistory: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const CalmHistoryScreen()),
                ),
              ),
      ),
    );
  }
}
