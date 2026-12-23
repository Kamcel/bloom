import 'package:bloom/core/errors/bloom_error_message.dart';
import 'package:bloom/core/router/routes.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/core/widgets/custom_app_bar.dart';
import 'package:bloom/core/widgets/states/app_error_view.dart';
import 'package:bloom/features/profile/data/services/avatar_storage_service.dart';
import 'package:bloom/features/profile/presentation/providers/user_profile_providers.dart';
import 'package:bloom/features/profile/presentation/utils/profile_l10n.dart';
import 'package:bloom/features/profile/presentation/widgets/profile_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

typedef AvatarPicker = Future<String?> Function();

Future<String?> pickAndUploadAvatar(String userId) {
  return AvatarStorageService(supabase: Supabase.instance.client)
      .pickAndUpload(userId: userId);
}

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key, required this.userId, this.onChangeAvatar});

  final String userId;
  final AvatarPicker? onChangeAvatar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(userProfileProvider(userId));
    final l10n = context.profileL10n;

    return Scaffold(
      backgroundColor: context.colors.background,
      appBar: CustomAppBar(
        title: l10n.profileTitle,
        showBack: false,
        showSkip: false,
        actions: [
          IconButton(
            onPressed: () => context.push(Routes.settingsScreen),
            icon: const PhosphorIcon(PhosphorIconsRegular.gearSix),
          ),
        ],
      ),
      body: profile.when(
        skipLoadingOnReload: true,
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => AppErrorView(
          onRetry: () => ref.invalidate(userProfileProvider(userId)),
          message: BloomErrorMessage.from(error),
        ),
        data: (saved) => ProfileForm(
          userId: userId,
          saved: saved,
          onChangeAvatar: onChangeAvatar,
        ),
      ),
    );
  }
}
