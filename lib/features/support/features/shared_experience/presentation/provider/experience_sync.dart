
import 'package:bloom/features/auth/presentation/providers/auth_providers.dart';
import 'package:bloom/features/support/features/shared_experience/data/models/experience_sync_status.dart';
import 'package:bloom/features/support/features/shared_experience/presentation/controllers/shared_experience_controller.dart';
import 'package:bloom/features/support/features/shared_experience/presentation/provider/shared_experience_provider.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

bool _isSyncingPendingSubmissions = false;

/// Monitors network connectivity changes.
final connectivityChangesProvider =
    StreamProvider<List<ConnectivityResult>>((ref) async* {
  final connectivity = Connectivity();

  // Check connectivity when the provider starts.
  yield await connectivity.checkConnectivity();

  // Listen for subsequent connectivity changes.
  yield* connectivity.onConnectivityChanged;
});

/// Uploads consented submissions when a mother is authenticated.
/// Failed uploads remain on-device and can be retried later.
Future<void> syncPendingExperienceSubmissions(WidgetRef ref) async {
  final client = ref.read(supabaseClientProvider);

  // Do not attempt uploads when signed out.
  if (client.auth.currentUser == null) return;

  // Prevent simultaneous upload loops.
  if (_isSyncingPendingSubmissions) return;

  _isSyncingPendingSubmissions = true;

  try {
    final repository = ref.read(
      experienceSubmissionRepositoryProvider,
    );

    final remote = ref.read(
      experienceSubmissionRemoteDataSourceProvider,
    );

    final pending = await repository.getReadyForSync();

    for (final submission in pending) {
      try {
        await remote.submitForReview(submission);

        await repository.updateSyncStatus(
          submission.id,
          ExperienceSyncStatus.synced,
        );
      } catch (_) {
        await repository.updateSyncStatus(
          submission.id,
          ExperienceSyncStatus.failed,
        );
      }
    }
  } finally {
    _isSyncingPendingSubmissions = false;
  }
}

/// Pushes pending submissions, then refreshes approved experiences.
Future<void> syncSharedExperiences(WidgetRef ref) async {
  await syncPendingExperienceSubmissions(ref);

  final remote = ref.read(sharedExperienceRemoteDataSourceProvider);

  final experiences = await remote.fetchAllExperiences();

  await ref
      .read(sharedExperienceControllerProvider.notifier)
      .cacheExperiences(experiences);
}
