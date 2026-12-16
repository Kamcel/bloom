import 'package:bloom/features/onboarding/data/models/onboarding_questions_page.dart';

const List<OnboardingQuestionsPage> onboardingQuestions = [
  OnboardingQuestionsPage(
    title: 'Let\'s get to know you',
    subTitle:
        'First we\'d love to know a little about you. This helps make your Bloom experience feel more personal.',
  ),
  OnboardingQuestionsPage(
    title: 'Let\'s get to know your pregnancy',
    subTitle:
        'This helps Bloom personalize your updates. Dates are estimates, and you can change them anytime.',
  ),

  // V2: Preserved for future use; intentionally excluded from the MVP flow.
  // OnboardingQuestionsPage(
  //   title: 'Is this your first pregnancy?',
  //   subTitle:
  //       'It helps Bloom understand your journey. There\'s no judgement, and no wrong answer.',
  // ),
];
