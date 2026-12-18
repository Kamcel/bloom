import 'package:bloom/features/my_pregnancy/presentation/screens/my_pregnancy_screen.dart';
import 'package:bloom/features/support/features/calm_space/presentation/screens/calm_space_screen.dart';
import 'package:bloom/features/support/features/journals/presentation/screens/journal_screen.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/screens/mood_check_in_screen.dart';
import 'package:bloom/features/tools/baby_movement_tracker/presentation/screens/movement_history_screen.dart';
import 'package:bloom/features/tools/baby_movement_tracker/presentation/screens/movement_home_screen.dart';
import 'package:bloom/features/tools/contraction_tracker/screens/contraction_tracker_screen.dart';
import 'package:bloom/features/tools/due_date_calculator/presentation/screens/due_date_calculator_screen.dart';
import 'package:bloom/features/tools/phr/presentation/screens/phr_home_screen.dart';
import 'package:bloom/features/tools/preparation_checklist/presentation/screens/preparation_checklist_screen.dart';
import 'package:bloom/features/tools/safety_circle/presentation/screens/safety_circle_screen.dart';
import 'package:flutter/material.dart';

/// Where each guide's "Open this tool" button goes.
///
/// Keys are the `related_tool_id` values in `learn_content.json`. A guide
/// whose id isn't listed here simply shows no button, so adding a tool later
/// is one line and an unfinished tool can never open a dead screen.
///
/// This is the only file in Learn that knows about other features.
final Map<String, WidgetBuilder> learnToolRoutes = {
  'due-date-calculator': (_) => const DueDateCalculatorScreen(),

  'care-circle': (_) => const SafetyCircleScreen(),

  // Add the others as their screens are ready, for example:
  'mood-tracker': (_) => const MoodCheckInScreen(),
  'pregnancy-assessment': (_) => const JournalScreen(),
  'growth-tracker': (_) => const MyPregnancyScreen(),
  'calm-space': (_) => const CalmSpaceScreen(),
  // 'care-library': (_) => const CareLibraryScreen(),
  'contraction-tracker': (_) => const ContractionTrackerScreen(),
  'baby-movement-tracker': (context) => MovementHomeScreen(
    onOpenHistory: () {
      Navigator.of(context).push(
        MaterialPageRoute<void>(builder: (_) => const MovementHistoryScreen()),
      );
    },
  ),
  'birth-preparation-checklist': (_) => const PreparationChecklistScreen(),
  'personal-health-record': (_) => const PhrHomeScreen(),
};

//TODO: Comeback and add screens
