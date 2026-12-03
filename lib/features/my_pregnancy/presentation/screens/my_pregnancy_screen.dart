import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/my_pregnancy/data/models/pregnancy_state.dart';
import 'package:bloom/features/my_pregnancy/data/models/pregnancy_week_content_state.dart';
import 'package:bloom/features/my_pregnancy/presentation/provider/pregnancy_controller.dart';
import 'package:bloom/features/my_pregnancy/presentation/provider/pregnancy_week_content_controller.dart';
import 'package:bloom/features/my_pregnancy/presentation/widgets/pregnancy_empty_view.dart';
import 'package:bloom/features/my_pregnancy/presentation/widgets/pregnancy_error_view.dart';
import 'package:bloom/features/my_pregnancy/presentation/widgets/pregnancy_loading_view.dart';
import 'package:bloom/features/my_pregnancy/presentation/widgets/pregnancy_success_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Only decides WHICH state to show. Each state is its own widget.
class MyPregnancyScreen extends ConsumerWidget {
  const MyPregnancyScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pregnancyState = ref.watch(pregnancyControllerProvider);
    final contentState = ref.watch(pregnancyWeekContentControllerProvider);

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        toolbarHeight: 76,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('My Pregnancy', style: context.text.headlineLarge),
            const SizedBox(height: AppSpacing.tight),
            Text('Your journey, week by week', style: context.text.bodySmall),
          ],
        ),
      ),
      body: pregnancyState.when(
        initial: () => const PregnancyLoadingView(),
        loading: () => const PregnancyLoadingView(),
        empty: () => const PregnancyEmptyView.setupIncomplete(),
        error: (message) => PregnancyErrorView(
          message: message,
          onRetry: () =>
              ref.read(pregnancyControllerProvider.notifier).refreshPregnancy(),
        ),
        success: (record) => contentState.when(
          initial: () => const PregnancyLoadingView(),
          loading: () => const PregnancyLoadingView(),
          empty: () => const PregnancyEmptyView.contentUnavailable(),
          error: (message) => PregnancyErrorView(
            message: message,
            onRetry: () => ref
                .read(pregnancyWeekContentControllerProvider.notifier)
                .refresh(),
          ),
          success: (weeks) => weeks.isEmpty
              ? const PregnancyEmptyView.contentUnavailable()
              : PregnancySuccessView(record: record, weeks: weeks),
        ),
      ),
    );
  }
}
