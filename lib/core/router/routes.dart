class Routes {
  Routes._();

  //Auth Flow
  static const String splash = '/splash';
  static const String welcome = '/welcome';
  static const String welcome1 = '/welcome1';
  static const String welcome2 = '/welcome2';
  static const String welcome3 = '/welcome3';
  static const String onboardingScreen = '/onboardingScreen';

  //Auth screens
  static const String signUpScreen = '/signUpScreen';
  static const String loginScreen = '/loginScreen';
  static const String forgotPasswordScreen = '/forgotPasswordScreen';
  static const String resetPasswordScreen = '/resetPasswordScreen';
  static const String createNewPasswordScreen = '/createNewPasswordScreen';

  //Feature screens
  static const String homeScreen = '/homeScreen';
  static const String myPregnancyScreen = '/myPregnancyScreen';
  static const String journalScreen = '/journalScreen';
  static const String journalEntriesScreen = '/journalEntriesScreen';
  static const String moodCheckInScreen = '/moodCheckInScreen';
  static const String moodHistoryScreen = '/moodHistoryScreen';
  static const String sharedExperiencesScreen = '/sharedExperiencesScreen';
  static const String supportScreen = '/supportScreen';
  static const String activeContractionScreen = '/activeContractionScreen';
  static const String contractionTrackerScreen = '/contractionTrackerScreen';
  static const String movementHomeScreen = '/movementHomeScreen';
  static const String movementHistoryScreen = '/movementHistoryScreen';
  static const String movementSessionDetailsScreen =
      '/movementSessionDetailsScreen/:sessionId';
  static const String phrHomeScreen = '/phrHomeScreen';
  static const String safetyCircleScreen = '/safetyCircleScreen';
  static const String dueDateCalculatorScreen = '/dueDateCalculatorScreen';
  static const String learnScreen = '/learnScreen';
  static const String preparationCheckListScreen =
      '/preparationCheckListScreen';
  static const String profileScreen = '/profileScreen';
  static const String settingsScreen = '/settingsScreen';
  static const String toolsScreen = '/toolsScreen';
}
