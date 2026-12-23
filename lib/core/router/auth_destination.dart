import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:bloom/core/database/providers/database_provider.dart';
import 'package:bloom/core/router/routes.dart';
import 'package:bloom/features/my_pregnancy/presentation/provider/pregnancy_provider.dart';
import 'package:bloom/features/onboarding/presentation/providers/onboarding_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

Future<String> resolveAuthenticatedDestination(WidgetRef ref) async {
  // Right after sign-in the database may still be the previous account's.
  final userId = Supabase.instance.client.auth.currentUser?.id;
  if (ref.read(appDatabaseProvider).userId != userId) {
    ref.invalidate(appDatabaseProvider);
  }

  try {
    final completed = await ref
        .read(onboardingRepositoryProvider)
        .isOnboardingCompleted();

    if (!completed) return Routes.onboardingScreen;

    final pregnancy = await ref
        .read(pregnancyRepositoryProvider)
        .initializeFromOnboarding();

    if (pregnancy == null) {
      throw StateError(
        'Your onboarding is complete, but your pregnancy record is unavailable.',
      );
    }

    return Routes.homeScreen;
  } catch (error) {
    // If Supabase is temporarily unavailable, use the existing local
    // record only when it is already marked complete and has pregnancy data.
    final database = ref.read(appDatabaseProvider);
    final settings = await database.settingsDao.getSettings();

    if (settings?.onboardingCompleted == true) {
      final pregnancy = await ref
          .read(pregnancyRepositoryProvider)
          .getPregnancy();

      if (pregnancy != null) return Routes.homeScreen;
    }

    rethrow;
  }
}
