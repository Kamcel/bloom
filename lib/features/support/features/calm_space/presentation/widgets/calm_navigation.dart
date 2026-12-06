import 'package:bloom/features/support/features/calm_space/presentation/widgets/calm_constants.dart';
import 'package:flutter/material.dart';

/// Opens a screen as part of a practice. Every screen in the flow carries the
/// same route name.
Route<T> calmFlowRoute<T>(Widget screen) => MaterialPageRoute<T>(
  settings: const RouteSettings(name: kCalmFlowRoute),
  builder: (_) => screen,
);

/// Closes the whole practice flow and returns to the Calm space landing page.
void closeCalmFlow(BuildContext context) {
  Navigator.of(context)
      .popUntil((route) => route.settings.name != kCalmFlowRoute);
}
