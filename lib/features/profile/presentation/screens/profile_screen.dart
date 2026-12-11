import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/core/widgets/states/app_error_view.dart';
import 'package:bloom/features/my_pregnancy/presentation/provider/pregnancy_provider.dart';
import 'package:bloom/features/profile/presentation/providers/user_profile_providers.dart';

import 'package:bloom/features/profile/presentation/widgets/profile_form.dart';

import 'package:bloom/features/tools/phr/presentation/widgets/phr_app_bar.dart';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Lets the screen ask the app to change her photo.
///
/// Return the new, permanent image URL (after uploading it to storage), or
/// null if she cancelled. The profile only ever stores that URL, never a
/// temporary picker path. Without this, the camera badge is hidden.
typedef AvatarPicker = Future<String?> Function();

final profilePregnancyProvider = StreamProvider.autoDispose((ref) {
  final repository = ref.watch(pregnancyRepositoryProvider);
  return repository.watchPregnancy();
});

/// Profile page.
///
/// Reads `userProfileProvider(userId)`, edits a local draft, and writes with
/// `UserProfileRepository.saveProfile` when she taps Save. Works offline,
/// since the profile lives in the local database.
class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key, required this.userId, this.onChangeAvatar});

  final String userId;
  final AvatarPicker? onChangeAvatar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(userProfileProvider(userId));

    return Scaffold(
      backgroundColor: context.colors.background,
      appBar: const PhrAppBar(title: 'My profile'),
      body: profile.when(
        skipLoadingOnReload: true,
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => AppErrorView(
          onRetry: () => ref.invalidate(userProfileProvider(userId)),
          message: '$error',
        ),
        // The form copies the saved profile once. Later saves don't reset
        // what she is typing.
        data: (saved) => ProfileForm(
          userId: userId,
          saved: saved,
          onChangeAvatar: onChangeAvatar,
        ),
      ),
    );
  }
}
