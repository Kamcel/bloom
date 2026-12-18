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
import 'package:bloom/l10n/app_localizations.dart';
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

  String _localizeError(AppLocalizations l10n, String message) {
    return switch (message) {
      'Please enter your name.' => l10n.onboardingErrorName,
      'Please select your country.' => l10n.onboardingErrorCountry,
      'Please select your state.' => l10n.onboardingErrorState,
      'Please select your city.' => l10n.onboardingErrorCity,
      'Please select how your pregnancy is dated.' =>
        l10n.onboardingErrorDatingMethod,
      'Please enter the first day of your last menstrual period.' =>
        l10n.onboardingErrorLastPeriod,
      'Please tell us whether your menstrual cycles are regular.' =>
        l10n.onboardingErrorCycleRegularity,
      'Please enter a cycle length between 21 and 35 days.' =>
        l10n.onboardingErrorCycleLength,
      'Please enter your conception date.' =>
        l10n.onboardingErrorConceptionDate,
      'Please enter your embryo transfer date.' =>
        l10n.onboardingErrorTransferDate,
      'Embryo age must be 3, 5 or 6 days.' => l10n.onboardingErrorEmbryoAge,
      'Please enter your ultrasound date.' =>
        l10n.onboardingErrorUltrasoundDate,
      'Please enter the gestational weeks from your scan.' =>
        l10n.onboardingErrorGestationalWeeks,
      'Gestational days must be between 0 and 6.' =>
        l10n.onboardingErrorGestationalDays,
      'Please enter your estimated due date.' =>
        l10n.onboardingErrorEstimatedDueDate,
      'Please enter the due date confirmed by your healthcare professional.' =>
        l10n.onboardingErrorConfirmedDueDate,
      'We could not calculate your estimated due date. Please check your information.' =>
        l10n.onboardingErrorCalculateDueDate,
      'Please check your pregnancy dating information.' =>
        l10n.onboardingErrorCheckDating,
      _ => message,
    };
  }

  void _showMessage(String message) {
    if (!mounted) return;

    final l10n = AppLocalizations.of(context)!;

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(_localizeError(l10n, message))));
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

  Widget _buildStepContent(int index, AppLocalizations l10n) {
    final page = widget.pages[index];
    final isDefaultPage =
        index < onboardingQuestions.length &&
        page.title == onboardingQuestions[index].title;

    final localizedPage = isDefaultPage
        ? OnboardingQuestionsPage(
            title: index == 0
                ? l10n.onboardingPersonalTitle
                : l10n.onboardingPregnancyTitle,
            subTitle: index == 0
                ? l10n.onboardingPersonalSubtitle
                : l10n.onboardingPregnancySubtitle,
          )
        : page;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.standard),
      child: switch (index) {
        0 => OnbaordingPersonal(questionsPage: localizedPage),
        1 => OnboardingPregnancy(questionsPage: localizedPage),
        2 => OnboardingExperience(questionsPage: localizedPage),
        _ => OnbaordingPersonal(questionsPage: localizedPage),
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    _listenToStepChanges();

    final l10n = AppLocalizations.of(context)!;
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
                Text(l10n.onboardingLoadError, textAlign: TextAlign.center),
                Gap.vMin,
                TextButton(
                  onPressed: () {
                    ref.invalidate(onboardingControllerProvider);
                  },
                  child: Text(l10n.commonRetry),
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
                itemBuilder: (context, index) => _buildStepContent(index, l10n),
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
                    label: view.step == totalSteps - 1
                        ? l10n.onboardingFinish
                        : l10n.commonContinue,
                    onPressed: view.submitting ? null : _goNextOrFinish,
                  ),
                  Gap.vMin,
                  TextButton(
                    onPressed: view.submitting ? null : _skipStepOrFinish,
                    child: Text(l10n.onboardingSkipForNow),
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
