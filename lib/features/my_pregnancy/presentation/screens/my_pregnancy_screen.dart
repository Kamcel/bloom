import 'package:bloom/core/router/routes.dart';
import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/core/widgets/app_nav_bar.dart';
import 'package:bloom/features/my_pregnancy/data/models/pregnancy_state.dart';
import 'package:bloom/features/my_pregnancy/data/models/pregnancy_week_content_state.dart';
import 'package:bloom/features/my_pregnancy/presentation/provider/pregnancy_controller.dart';
import 'package:bloom/features/my_pregnancy/presentation/provider/pregnancy_week_content_controller.dart';
import 'package:bloom/core/widgets/states/app_empty_view.dart';
import 'package:bloom/core/widgets/states/app_error_view.dart';
import 'package:bloom/features/my_pregnancy/presentation/widgets/pregnancy_loading_view.dart';
import 'package:bloom/features/my_pregnancy/presentation/widgets/pregnancy_success_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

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
      bottomNavigationBar: AppNavBar(
        currentIndex: 1,
        onTap: (index) {
          switch (index) {
            case 0:
              context.go(Routes.homeScreen);
              break;
            case 1:
              context.go(Routes.myPregnancyScreen);
              break;
            case 2:
              context.go(Routes.supportScreen);
              break;
            case 3:
              context.go(Routes.learnScreen);
              break;
            case 4:
              context.go(Routes.profileScreen);
              break;
          }
        },
      ),
      body: pregnancyState.when(
        initial: () => const PregnancyLoadingView(),
        loading: () => const PregnancyLoadingView(),
        empty: () => const AppEmptyView(
          title: 'Pregnancy Not Found',
          message:
              'It seems you don\'t have any pregnancy information available.',
        ),
        error: (message) => AppErrorView(
          message: message,
          onRetry: () =>
              ref.read(pregnancyControllerProvider.notifier).refreshPregnancy(),
        ),
        success: (record) => contentState.when(
          initial: () => const PregnancyLoadingView(),
          loading: () => const PregnancyLoadingView(),
          empty: () => const AppEmptyView(
            title: 'No Content Available',
            message: 'There is no content available for your current pregnancy status.',
          ),
          error: (message) => AppErrorView(
            message: message,
            onRetry: () => ref
                .read(pregnancyWeekContentControllerProvider.notifier)
                .refresh(),
          ),
          success: (weeks) => weeks.isEmpty
              ? const AppEmptyView(
                  title: 'No Content Available',
                  message: 'There is no content available for your current pregnancy status.',
                )
              : PregnancySuccessView(record: record, weeks: weeks),
        ),
      ),
    );
  }
}
