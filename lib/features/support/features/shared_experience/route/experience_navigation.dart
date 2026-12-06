import 'package:bloom/features/support/features/shared_experience/utils/experience_constants.dart';
import 'package:flutter/material.dart';

/// Opens a screen as part of the share flow (write, review, confirmation).
/// Every screen in the flow carries the same route name.
Route<T> experienceFlowRoute<T>(Widget screen) => MaterialPageRoute<T>(
  settings: const RouteSettings(name: kExperienceFlowRoute),
  builder: (_) => screen,
);

/// Closes the whole share flow and returns to whatever opened it
/// (the feed or My stories), however many flow screens are on top.
void closeExperienceFlow(BuildContext context) {
  Navigator.of(context)
      .popUntil((route) => route.settings.name != kExperienceFlowRoute);
}
