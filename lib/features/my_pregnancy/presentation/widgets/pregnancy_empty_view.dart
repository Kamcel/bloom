import 'package:bloom/core/theme/app_dimension.dart';
import 'package:flutter/material.dart';

class PregnancyEmptyView extends StatelessWidget {
  const PregnancyEmptyView({super.key, required this.message});

  /// No saved pregnancy record yet.
  const PregnancyEmptyView.setupIncomplete({super.key})
    : message =
          'Your pregnancy details are not available yet. '
          'Complete your pregnancy setup to see your journey here.';

  /// Pregnancy exists, but the weekly content list is empty.
  const PregnancyEmptyView.contentUnavailable({super.key})
    : message = 'Pregnancy week information is not available yet.';

  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.section),
        child: Text(message, textAlign: TextAlign.center),
      ),
    );
  }
}
