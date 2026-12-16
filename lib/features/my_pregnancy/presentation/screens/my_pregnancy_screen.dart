import 'package:bloom/core/widgets/main_screen_app_bar.dart';
import 'package:bloom/features/my_pregnancy/data/models/pregnancy_state.dart';
import 'package:bloom/features/my_pregnancy/data/models/pregnancy_week_content_state.dart';
import 'package:bloom/features/my_pregnancy/presentation/provider/pregnancy_controller.dart';
import 'package:bloom/features/my_pregnancy/presentation/provider/pregnancy_week_content_controller.dart';
import 'package:bloom/core/widgets/states/app_empty_view.dart';
import 'package:bloom/core/widgets/states/app_error_view.dart';
import 'package:bloom/features/my_pregnancy/presentation/widgets/pregnancy_loading_view.dart';
import 'package:bloom/features/my_pregnancy/presentation/widgets/pregnancy_success_view.dart';
import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Only decides WHICH state to show. Each state is its own widget.
class MyPregnancyScreen extends ConsumerWidget {
  const MyPregnancyScreen({super.key, this.initialWeek});

  final int? initialWeek;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final pregnancyState = ref.watch(pregnancyControllerProvider);
    final contentState = ref.watch(pregnancyWeekContentControllerProvider);

    return Scaffold(
      appBar: MainScreenAppBar(
        title: l10n.pregnancyScreenTitle,
        subTitle: l10n.pregnancyScreenSubtitle,
      ),
      body: pregnancyState.when(
        initial: () => const PregnancyLoadingView(),
        loading: () => const PregnancyLoadingView(),
        empty: () => AppEmptyView(
          title: l10n.pregnancyNotFoundTitle,
          message: l10n.pregnancyNotFoundMessage,
        ),
        error: (message) => AppErrorView(
          message: message,
          onRetry: () => ref
              .read(pregnancyControllerProvider.notifier)
              .refreshPregnancy(),
        ),
        success: (record) => contentState.when(
          initial: () => const PregnancyLoadingView(),
          loading: () => const PregnancyLoadingView(),
          empty: () => AppEmptyView(
            title: l10n.pregnancyNoContentTitle,
            message: l10n.pregnancyNoContentMessage,
          ),
          error: (message) => AppErrorView(
            message: message,
            onRetry: () => ref
                .read(pregnancyWeekContentControllerProvider.notifier)
                .refresh(),
          ),
          success: (weeks) => weeks.isEmpty
              ? AppEmptyView(
                  title: l10n.pregnancyNoContentTitle,
                  message: l10n.pregnancyNoContentMessage,
                )
              : PregnancySuccessView(
                  record: record,
                  weeks: weeks,
                  initialWeek: initialWeek,
                ),
        ),
      ),
    );
  }
}