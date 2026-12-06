import 'package:bloom/features/support/features/calm_space/data/models/calm_practice.dart';
import 'package:bloom/features/support/features/calm_space/presentation/widgets/calm_complete_view.dart';
import 'package:bloom/features/support/features/calm_space/presentation/widgets/calm_history_screen.dart';
import 'package:bloom/features/support/features/calm_space/presentation/widgets/calm_navigation.dart';

import 'package:flutter/material.dart';

/// Shown after the last step. Both buttons close the whole practice flow.
class CalmSessionCompleteScreen extends StatelessWidget {
  const CalmSessionCompleteScreen({
    super.key,
    required this.practice,
    required this.duration,
  });

  final CalmPractice practice;
  final Duration duration;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            tooltip: 'Close',
            onPressed: () => closeCalmFlow(context),
            icon: const Icon(Icons.close_rounded),
          ),
        ],
      ),
      body: SafeArea(
        child: CalmCompleteView(
          practice: practice,
          duration: duration,
          onTryAnother: () => closeCalmFlow(context),
          onViewSessions: () {
            // Keep the navigator: this screen is gone once the flow closes.
            final navigator = Navigator.of(context);
            closeCalmFlow(context);
            navigator.push(
              MaterialPageRoute(builder: (_) => const CalmHistoryScreen()),
            );
          },
        ),
      ),
    );
  }
}
