import 'package:bloom/core/database/providers/database_provider.dart';
import 'package:bloom/features/profile/data/models/user_profile.dart';
import 'package:bloom/features/profile/data/repository/user_profile_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'user_profile_providers.g.dart';

@riverpod
UserProfileRepository userProfileRepository(Ref ref) {
  final database = ref.watch(appDatabaseProvider);

  return UserProfileRepository(database.userProfileDao);
}

@riverpod
Stream<UserProfile?> userProfile(Ref ref, String userId) {
  final repository = ref.watch(userProfileRepositoryProvider);

  return repository.watchProfile(userId);
}
