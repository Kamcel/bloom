import 'package:bloom/core/router/routes.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/core/widgets/app_nav_bar.dart';
import 'package:bloom/core/widgets/custom_app_bar.dart';
import 'package:bloom/core/widgets/states/app_error_view.dart';
import 'package:bloom/features/profile/presentation/providers/user_profile_providers.dart';

import 'package:bloom/features/profile/presentation/widgets/profile_form.dart';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

/// Lets the screen ask the app to change her photo.
///
/// Return the new, permanent image URL (after uploading it to storage), or
/// null if she cancelled. The profile only ever stores that URL, never a
/// temporary picker path. Without this, the camera badge is hidden.
typedef AvatarPicker = Future<String?> Function();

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
      appBar: CustomAppBar(
        title: 'My profile',
        showBack: false,
        showSkip: false,
        actions: [
          IconButton(
            onPressed: () => context.push(Routes.settingsScreen),
            icon: const PhosphorIcon(PhosphorIconsRegular.gearSix),
          ),
        ],
      ),
      bottomNavigationBar: AppNavBar(
        currentIndex: 4,
        onTap: (index) {
          switch (index) {
            case 0:
              context.go(Routes.homeScreen);
              break;
            case 1:
              context.go(Routes.myPregnancyScreen);
              break;
            case 2:
              context.go(Routes.supportScreen);
              break;
            case 3:
              context.go(Routes.learnScreen);
              break;
            case 4:
              context.go(Routes.profileScreen);
              break;
          }
        },
      ),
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
