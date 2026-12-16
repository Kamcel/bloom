import 'package:bloom/core/router/routes.dart';
import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/core/widgets/app_button.dart';
import 'package:bloom/features/onboarding/data/constants/onboarding_constants.dart';
import 'package:bloom/features/onboarding/data/models/onboarding_questions_page.dart';
import 'package:bloom/features/onboarding/presentation/providers/onboarding_controller.dart';
import 'package:bloom/features/onboarding/presentation/widgets/onbaording_personal.dart';
import 'package:bloom/features/onboarding/presentation/widgets/onboarding_appbar.dart';
import 'package:bloom/features/onboarding/presentation/widgets/onboarding_expereince.dart';
import 'package:bloom/features/onboarding/presentation/widgets/onboarding_pregnancy.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  final List<OnboardingQuestionsPage> pages;
  final VoidCallback? onCompleted;

  const OnboardingScreen({
    super.key,
    this.pages = onboardingQuestions,
    this.onCompleted,
  });

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  PageController? _pageController;

  @override
  void dispose() {
    _pageController?.dispose();
    super.dispose();
  }

  void _showMessage(String message) {
    if (!mounted) return;

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  void _listenToStepChanges() {
    ref.listen(
      onboardingControllerProvider.select((a) => a.value?.currentStep),
      (previous, next) {
        final pc = _pageController;

        if (next == null || pc == null || !pc.hasClients) return;
        if (pc.page?.round() == next) return;

        pc.animateToPage(
          next,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOutCubic,
        );
      },
    );
  }

  Future<void> _goNextOrFinish() async {
    final controller = ref.read(onboardingControllerProvider.notifier);
    final onboardingState = ref.read(onboardingControllerProvider).value;

    if (onboardingState == null || onboardingState.isSubmitting) return;

    final validationError = switch (onboardingState.currentStep) {
      0 => controller.validatePersonalInformation(onboardingState.data),
      1 => controller.validatePregnancyInformation(onboardingState.data),
      _ => null,
    };

    if (validationError != null) {
      _showMessage(validationError);
      return;
    }

    if (onboardingState.currentStep < OnboardingController.totalSteps - 1) {
      try {
        await controller.nextStep();
      } catch (e, stack) {
        debugPrint('Next step error: $e');
        debugPrintStack(stackTrace: stack);
        _showMessage('We could not save your progress.');
      }
      return;
    }

    try {
      await controller.completeOnboarding();
      widget.onCompleted?.call();

      if (!mounted) return;
      context.go(Routes.homeScreen);
    } catch (e, stack) {
      debugPrint('Finish onboarding error: $e');
      debugPrintStack(stackTrace: stack);

      _showMessage('We could not save your progress. Please try again.');
    }
  }

  Future<void> _skipStepOrFinish() async {
    final controller = ref.read(onboardingControllerProvider.notifier);
    final onboardingState = ref.read(onboardingControllerProvider).value;

    if (onboardingState == null || onboardingState.isSubmitting) return;

    if (onboardingState.currentStep < OnboardingController.totalSteps - 1) {
      try {
        await controller.skipStep();
      } catch (e, stack) {
        debugPrint('Skip step error: $e');
        debugPrintStack(stackTrace: stack);
        _showMessage('We could not save your progress.');
      }
      return;
    }

    try {
      await controller.completeOnboarding(allowIncomplete: true);
      widget.onCompleted?.call();

      if (!mounted) return;
      context.go(Routes.homeScreen);
    } catch (e, stack) {
      debugPrint('Skip onboarding error: $e');
      debugPrintStack(stackTrace: stack);

      _showMessage('We could not save your progress. Please try again.');
    }
  }

  Future<void> _handleBack() async {
    final onboardingState = ref.read(onboardingControllerProvider).value;

    if (onboardingState == null) return;

    if (onboardingState.currentStep > 0) {
      try {
        await ref.read(onboardingControllerProvider.notifier).previousStep();
      } catch (error, stackTrace) {
        debugPrint('Onboarding back error: $error');
        debugPrintStack(stackTrace: stackTrace);

        _showMessage('We could not save your progress. Please try again.');
      }
    } else if (context.canPop()) {
      context.pop();
    }
  }

  Widget _buildStepContent(int index) {
    final page = widget.pages[index];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.standard),
      child: switch (index) {
        0 => OnbaordingPersonal(questionsPage: page),
        1 => OnboardingPregnancy(questionsPage: page),
        2 => OnboardingExperience(questionsPage: page),
        _ => OnbaordingPersonal(questionsPage: page),
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    _listenToStepChanges();

    final colors = Theme.of(context).colorScheme;

    final view = ref.watch(
      onboardingControllerProvider.select(
        (a) => (
          loaded: a.hasValue,
          failed: a.hasError && !a.hasValue,
          step: a.value?.currentStep ?? 0,
          submitting: a.value?.isSubmitting ?? false,
        ),
      ),
    );

    if (view.failed) {
      return Scaffold(
        backgroundColor: colors.surface,
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.standard),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'We could not load your onboarding progress.',
                  textAlign: TextAlign.center,
                ),
                Gap.vMin,
                TextButton(
                  onPressed: () {
                    ref.invalidate(onboardingControllerProvider);
                  },
                  child: const Text('Try again'),
                ),
              ],
            ),
          ),
        ),
      );
    }

    if (!view.loaded) {
      return Scaffold(
        backgroundColor: colors.surface,
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    final totalSteps = widget.pages.length;

    final pageController = _pageController ??= PageController(
      initialPage: view.step.clamp(0, totalSteps - 1).toInt(),
    );

    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: colors.surface,
      appBar: OnboardingAppbar(
        currentStep: view.step + 1,
        totalSteps: totalSteps,
        onBack: _handleBack,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                physics: const NeverScrollableScrollPhysics(),
                controller: pageController,
                itemCount: totalSteps,
                itemBuilder: (context, index) => _buildStepContent(index),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.standard,
                AppSpacing.tight,
                AppSpacing.standard,
                AppSpacing.tight,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AppButton(
                    label: view.step == totalSteps - 1 ? 'Finish' : 'Continue',
                    onPressed: view.submitting ? null : _goNextOrFinish,
                  ),
                  Gap.vMin,
                  TextButton(
                    onPressed: view.submitting ? null : _skipStepOrFinish,
                    child: const Text('Skip for now'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
