import 'package:bloom/features/support/features/shared_experience/presentation/controllers/shared_experience_controller.dart';
import 'package:bloom/features/support/features/shared_experience/presentation/provider/shared_experience_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Pulls the approved stories from the server into the local cache.
/// The feed reads only the cache, so it keeps working offline.
/// The calling screen must `ref.watch(sharedExperienceControllerProvider)`
/// so the auto-dispose controller stays alive during the await.
Future<void> syncSharedExperiences(WidgetRef ref) async {
  final remote = ref.read(sharedExperienceRemoteDataSourceProvider);
  final experiences = await remote.fetchAllExperiences();

  await ref
      .read(sharedExperienceControllerProvider.notifier)
      .cacheExperiences(experiences);
}
