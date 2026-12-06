import 'package:bloom/features/auth/presentation/providers/auth_providers.dart';
import 'package:bloom/features/support/features/shared_experience/data/models/experience_sync_status.dart';
import 'package:bloom/features/support/features/shared_experience/presentation/controllers/shared_experience_controller.dart';
import 'package:bloom/features/support/features/shared_experience/presentation/provider/shared_experience_provider.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Uploads consented submissions when a mother is authenticated.
/// Failed uploads remain on-device and can be retried later.
bool _isSyncingPendingSubmissions = false;
final connectivityChangesProvider = StreamProvider<List<ConnectivityResult>>((
  ref,
) async* {
  final connectivity = Connectivity();

  //Check the current connection when the app starts
  yield await connectivity.checkConnectivity();

  // Listens for subsequent network chnages
  yield* connectivity.onConnectivityChanged;
});

Future<void> syncPendingExperienceSubmissions(WidgetRef ref) async {
  final client = ref.read(supabaseClientProvider);

  // Never mark a submission failed just because the mother is signed out.
  if (client.auth.currentUser == null) return;
  if (_isSyncingPendingSubmissions) return;
  _isSyncingPendingSubmissions = true;

  final repository = ref.read(experienceSubmissionRepositoryProvider);
  final remote = ref.read(experienceSubmissionRemoteDataSourceProvider);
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
