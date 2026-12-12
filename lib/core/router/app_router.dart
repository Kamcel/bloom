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

import 'package:bloom/features/onboarding/presentation/screens/welcome_screen.dart';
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

GoRouter createRouter({String? initialLocation}) {
  return GoRouter(
    initialLocation: initialLocation ?? Routes.splash,
    routes: [
      // Every screen sits inside this shell, so AuthEventListener stays
      // mounted for the whole session. That keeps the auth controller alive
      // and lets a password-recovery link open the "create new password"
      // screen from anywhere in the app.
      ShellRoute(
        builder: (context, state, child) => AuthEventListener(child: child),
        routes: [
          GoRoute(
            path: Routes.welcome,
            builder: (context, state) => const WelcomeScreen(
              imageUrl: 'assets/images/bloom_illustration.png',
              title: 'Bloom',
              description: 'A little more supported, every step of the way',
              description2: 'Pregnancy comes with many emotions. You don\'t have to navigate them alone',
            ),
          ),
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

          // The page titles come from onboardingQuestions
          // (onboarding_constants.dart). Do not pass `pages:` here.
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

          // TODO: replace with the real home screen. The splash screen sends
          // signed-in users here, so the route has to exist.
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

          GoRoute(
            path: Routes.contractionTrackerScreen,
            builder: (context, state) => const ContractionTrackerScreen(),
          ),
          GoRoute(
            path: Routes.movementHomeScreen,
            builder: (context, state) => MovementHomeScreen(
              onOpenHistory: () => context.push(Routes.movementHistoryScreen),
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

          GoRoute(
            path: Routes.settingsScreen,
            builder: (context, state) {
              final userId =
                  Supabase.instance.client.auth.currentUser?.id ?? '';

              if (userId.isEmpty) {
                return const Scaffold(
                  body: Center(
                    child: Text('Please sign in to access settings.'),
                  ),
                );
              }
              return SettingsScreen(
                userId: userId,
                onChangeAvatar: () => pickAndUploadAvatar(userId),
              );
            },
          ),

          //App Navigation:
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
                      final userId =
                          Supabase.instance.client.auth.currentUser?.id ?? '';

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
                    builder: (context, state) => const MyPregnancyScreen(),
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
                      final userId =
                          Supabase.instance.client.auth.currentUser?.id ?? '';
                      if (userId.isEmpty) {
                        return const Scaffold(
                          body: Center(
                            child: Text('Please sign in to access profile.'),
                          ),
                        );
                      }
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
