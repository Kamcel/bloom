import 'dart:async';

import 'package:bloom/core/router/routes.dart';
import 'package:bloom/core/widgets/app_shell.dart';
import 'package:bloom/features/auth/presentation/screens/create_new_password_screen.dart';
import 'package:bloom/features/auth/presentation/screens/forgot_password_screen.dart';
import 'package:bloom/features/auth/presentation/screens/login_screen.dart';
import 'package:bloom/features/auth/presentation/screens/reset_password_screen.dart';
import 'package:bloom/features/auth/presentation/screens/sign_up_screen.dart';
import 'package:bloom/features/auth/presentation/widgets/auth_event_listener.dart';
import 'package:bloom/features/home/presentation/screens/home_screen.dart';
import 'package:bloom/features/my_pregnancy/presentation/screens/my_pregnancy_screen.dart';
import 'package:bloom/features/onboarding/presentation/screens/onboarding_screen.dart';
import 'package:bloom/features/onboarding/presentation/screens/splash_screen.dart';
import 'package:bloom/features/onboarding/presentation/screens/welcome_screen_1.dart';
import 'package:bloom/features/onboarding/presentation/screens/welcome_screen_2.dart';
import 'package:bloom/features/onboarding/presentation/screens/welcome_screen_3.dart';
import 'package:bloom/features/profile/presentation/screens/profile_screen.dart';
import 'package:bloom/features/profile/presentation/screens/settings_screen.dart';
import 'package:bloom/features/support/features/journals/presentation/screens/journal_screen.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/screens/mood_check_in_screen.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/screens/mood_history_screen.dart';
import 'package:bloom/features/support/features/shared_experience/presentation/screens/shared_experiences_screen.dart';
import 'package:bloom/features/support/screens/support_screen.dart';
import 'package:bloom/features/tools/baby_movement_tracker/presentation/screens/movement_history_screen.dart';
import 'package:bloom/features/tools/baby_movement_tracker/presentation/screens/movement_home_screen.dart';
import 'package:bloom/features/tools/baby_movement_tracker/presentation/screens/movement_session_details_screen.dart';
import 'package:bloom/features/tools/contraction_tracker/screens/contraction_tracker_screen.dart';
import 'package:bloom/features/tools/due_date_calculator/presentation/screens/due_date_calculator_screen.dart';
import 'package:bloom/features/tools/learn/presentation/screens/learn_screen.dart';
import 'package:bloom/features/tools/phr/presentation/screens/phr_home_screen.dart';
import 'package:bloom/features/tools/preparation_checklist/presentation/screens/preparation_checklist_screen.dart';
import 'package:bloom/features/tools/presentation/screens/tools_screen.dart';
import 'package:bloom/features/tools/safety_circle/presentation/screens/safety_circle_screen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Notifies GoRouter whenever Supabase authentication changes.
class _AuthRefreshListenable extends ChangeNotifier {
  _AuthRefreshListenable() {
    _subscription = Supabase.instance.client.auth.onAuthStateChange.listen((
      data,
    ) {
      if (data.event == AuthChangeEvent.passwordRecovery) {
        _isPasswordRecovery = true;
      } else if (data.event == AuthChangeEvent.userUpdated ||
          data.event == AuthChangeEvent.signedOut) {
        _isPasswordRecovery = false;
      }

      notifyListeners();
    });
  }

  late final StreamSubscription _subscription;

  bool _isPasswordRecovery = false;

  bool get isPasswordRecovery => _isPasswordRecovery;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}

/// Routes available without a verified session.
/// Onboarding is intentionally excluded: it is an authenticated setup flow.
const Set<String> _publicRoutes = {
  Routes.splash,
  Routes.welcome1,
  Routes.welcome2,
  Routes.welcome3,
  Routes.signUpScreen,
  Routes.loginScreen,
  Routes.forgotPasswordScreen,
  Routes.resetPasswordScreen,
  Routes.createNewPasswordScreen,
};

GoRouter createRouter({String? initialLocation}) {
  final authRefresh = _AuthRefreshListenable();
  final supabase = Supabase.instance.client;

  return GoRouter(
    initialLocation: initialLocation ?? Routes.splash,
    refreshListenable: authRefresh,
    redirect: (context, state) {
      final location = state.matchedLocation;
      final currentUser = supabase.auth.currentUser;

      final isAuthenticated =
          currentUser != null && currentUser.emailConfirmedAt != null;

      // Password recovery must take priority over ordinary navigation.
      if (authRefresh.isPasswordRecovery &&
          location != Routes.createNewPasswordScreen) {
        return Routes.createNewPasswordScreen;
      }

      // Splash handles the initial app startup decision.
      if (location == Routes.splash) {
        return null;
      }

      // Password recovery must remain accessible.
      if (location == Routes.createNewPasswordScreen) {
        return null;
      }

      // Onboarding is available to authenticated users who have not completed
      // setup. It must not be treated as an auth-only screen and redirected
      // straight back to Home.
      if (location == Routes.onboardingScreen) {
        return isAuthenticated ? null : Routes.loginScreen;
      }

      // Authenticated users should pass through SplashScreen.
      // SplashScreen checks onboarding and restores pregnancy data
      // before deciding whether to open onboarding or Home.
      if (isAuthenticated && _publicRoutes.contains(location)) {
        return Routes.splash;
      }

      // Every other non-public route requires a verified session.
      if (!isAuthenticated && !_publicRoutes.contains(location)) {
        return Routes.loginScreen;
      }

      return null;
    },
    routes: [
      ShellRoute(
        builder: (context, state, child) {
          return AuthEventListener(child: child);
        },
        routes: [
          GoRoute(
            path: Routes.splash,
            builder: (context, state) => const SplashScreen(),
          ),
          GoRoute(
            path: Routes.welcome1,
            builder: (context, state) => const WelcomeScreen1(),
          ),
          GoRoute(
            path: Routes.welcome2,
            builder: (context, state) => const WelcomeScreen2(),
          ),
          GoRoute(
            path: Routes.welcome3,
            builder: (context, state) => const WelcomeScreen3(),
          ),
          GoRoute(
            path: Routes.onboardingScreen,
            builder: (context, state) => const OnboardingScreen(),
          ),
          GoRoute(
            path: Routes.signUpScreen,
            builder: (context, state) => const SignUpScreen(),
          ),
          GoRoute(
            path: Routes.loginScreen,
            builder: (context, state) => const LoginScreen(),
          ),
          GoRoute(
            path: Routes.forgotPasswordScreen,
            builder: (context, state) => const ForgotPasswordScreen(),
          ),
          GoRoute(
            path: Routes.resetPasswordScreen,
            builder: (context, state) {
              final extra = state.extra;
              final email = extra is String ? extra : '';
              return ResetPasswordEmailSentScreen(email: email);
            },
          ),
          GoRoute(
            path: Routes.createNewPasswordScreen,
            builder: (context, state) => const CreateNewPasswordScreen(),
          ),

          // Support features
          GoRoute(
            path: Routes.journalScreen,
            builder: (context, state) => const JournalScreen(),
          ),
          GoRoute(
            path: Routes.moodCheckInScreen,
            builder: (context, state) => const MoodCheckInScreen(),
          ),
          GoRoute(
            path: Routes.moodHistoryScreen,
            builder: (context, state) => const MoodHistoryScreen(),
          ),
          GoRoute(
            path: Routes.sharedExperiencesScreen,
            builder: (context, state) => const SharedExperiencesScreen(),
          ),

          // Pregnancy tools
          GoRoute(
            path: Routes.contractionTrackerScreen,
            builder: (context, state) => const ContractionTrackerScreen(),
          ),
          GoRoute(
            path: Routes.movementHomeScreen,
            builder: (context, state) => MovementHomeScreen(
              onOpenHistory: () {
                context.push(Routes.movementHistoryScreen);
              },
            ),
          ),
          GoRoute(
            path: Routes.movementHistoryScreen,
            builder: (context, state) => const MovementHistoryScreen(),
          ),
          GoRoute(
            path: Routes.movementSessionDetailsScreen,
            builder: (context, state) {
              final sessionId = state.pathParameters['sessionId'] ?? '';
              return MovementSessionDetailsScreen(sessionId: sessionId);
            },
          ),
          GoRoute(
            path: Routes.phrHomeScreen,
            builder: (context, state) => const PhrHomeScreen(),
          ),
          GoRoute(
            path: Routes.safetyCircleScreen,
            builder: (context, state) => const SafetyCircleScreen(),
          ),
          GoRoute(
            path: Routes.dueDateCalculatorScreen,
            builder: (context, state) => const DueDateCalculatorScreen(),
          ),
          GoRoute(
            path: Routes.preparationCheckListScreen,
            builder: (context, state) => const PreparationChecklistScreen(),
          ),
          GoRoute(
            path: Routes.learnScreen,
            builder: (context, state) => const LearnScreen(),
          ),

          // Settings
          GoRoute(
            path: Routes.settingsScreen,
            builder: (context, state) {
              final userId = supabase.auth.currentUser?.id ?? '';
              return SettingsScreen(
                userId: userId,
                onChangeAvatar: () => pickAndUploadAvatar(userId),
              );
            },
          ),

          // Main app navigation
          StatefulShellRoute.indexedStack(
            builder: (context, state, navigationShell) {
              return AppShell(navigationShell: navigationShell);
            },
            branches: [
              StatefulShellBranch(
                routes: [
                  GoRoute(
                    path: Routes.homeScreen,
                    builder: (context, state) {
                      final userId = supabase.auth.currentUser?.id ?? '';
                      return HomeScreen(
                        userId: userId,
                        onOpenProfile: () {
                          context.push(Routes.profileScreen, extra: userId);
                        },
                      );
                    },
                  ),
                ],
              ),
              StatefulShellBranch(
                routes: [
                  GoRoute(
                    path: Routes.myPregnancyScreen,
                    builder: (context, state) {
                      final week = state.extra is int
                          ? state.extra as int
                          : null;
                      return MyPregnancyScreen(initialWeek: week);
                    },
                  ),
                ],
              ),
              StatefulShellBranch(
                routes: [
                  GoRoute(
                    path: Routes.supportScreen,
                    builder: (context, state) => const SupportScreen(),
                  ),
                ],
              ),
              StatefulShellBranch(
                routes: [
                  GoRoute(
                    path: Routes.toolsScreen,
                    builder: (context, state) => const ToolsScreen(),
                  ),
                ],
              ),
              StatefulShellBranch(
                routes: [
                  GoRoute(
                    path: Routes.profileScreen,
                    builder: (context, state) {
                      final userId = supabase.auth.currentUser?.id ?? '';
                      return ProfileScreen(
                        userId: userId,
                        onChangeAvatar: () => pickAndUploadAvatar(userId),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    ],
  );
}
