import 'package:bloom/core/models/app_language.dart';
import 'package:bloom/core/providers/app_language_provider.dart';
import 'package:bloom/core/theme/app_colors.dart';
import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/profile/presentation/providers/user_profile_providers.dart';

import 'package:bloom/features/profile/presentation/screens/profile_screen.dart';
import 'package:bloom/features/profile/presentation/widgets/language_sheet.dart';
import 'package:bloom/features/profile/presentation/widgets/settings_widgets.dart';
import 'package:bloom/features/tools/learn/presentation/screens/learn_screen.dart';
import 'package:bloom/features/tools/phr/presentation/widgets/phr_app_bar.dart';
import 'package:bloom/features/tools/phr/presentation/widgets/phr_ui.dart';
import 'package:bloom/features/tools/safety_circle/presentation/screens/safety_circle_screen.dart';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

/// Settings.
///
/// Reads the profile from `userProfileProvider(userId)` and the saved
/// language from `appLanguageControllerProvider`. Everything else is a link
/// to a screen that already exists.
///
/// Things this screen can't know are passed in, so it never has to guess at
/// your auth or storage code:
/// - [userId]: the signed-in Supabase user id.
/// - [onLogOut]: signs out. The Log out button is hidden without it.
/// - [onChangeAvatar]: uploads a new photo and returns its permanent URL.
/// - [onOpenTerms] / [onOpenPrivacy]: each row is hidden without its callback.
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({
    super.key,
    required this.userId,
    this.onLogOut,
    this.onChangeAvatar,
    this.onOpenTerms,
    this.onOpenPrivacy,
  });

  final String userId;
  final Future<void> Function()? onLogOut;
  final AvatarPicker? onChangeAvatar;
  final VoidCallback? onOpenTerms;
  final VoidCallback? onOpenPrivacy;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(userProfileProvider(userId)).value;
    final language =
        ref.watch(appLanguageControllerProvider).value ?? AppLanguage.english;

    final legalTiles = [
      if (onOpenTerms != null)
        SettingsTile(
          icon: PhosphorIconsRegular.fileText,
          color: context.colors.secondary,
          title: 'Terms of service',
          onTap: onOpenTerms!,
        ),
      if (onOpenPrivacy != null)
        SettingsTile(
          icon: PhosphorIconsRegular.lockKey,
          color: AppColor.primaryDeep,
          title: 'Privacy policy',
          onTap: onOpenPrivacy!,
        ),
    ];

    return Scaffold(
      backgroundColor: context.colors.background,
      appBar: const PhrAppBar(title: 'Settings'),
      body: ListView(
        padding:
            phrScreenInsets +
            EdgeInsets.symmetric(vertical: AppSpacing.standard),
        children: [
          SettingsProfileCard(
            profile: profile,
            onTap: () => _push(
              context,
              ProfileScreen(userId: userId, onChangeAvatar: onChangeAvatar),
            ),
          ),
          SizedBox(height: AppSpacing.group),
          SettingsGroup(
            tiles: [
              SettingsTile(
                icon: PhosphorIconsRegular.usersThree,
                color: AppColor.mutedRose,
                title: 'Safety Circle',
                subtitle: 'People you can turn to',
                onTap: () => _push(context, const SafetyCircleScreen()),
              ),
              SettingsTile(
                icon: PhosphorIconsRegular.translate,
                color: AppColor.deepLavender,
                title: 'Language',
                value: language.label,
                onTap: () => showLanguageSheet(context),
              ),
            ],
          ),
          SizedBox(height: AppSpacing.standard),
          SettingsGroup(
            tiles: [
              SettingsTile(
                icon: PhosphorIconsRegular.bookOpenText,
                color: context.colors.success,
                title: 'Learn',
                subtitle: 'Guides and pregnancy terms',
                onTap: () => _push(context, const LearnScreen()),
              ),
              ...legalTiles,
            ],
          ),
          if (onLogOut != null) ...[
            SizedBox(height: AppSpacing.section),
            SizedBox(
              height: kPhrButtonHeight,
              child: OutlinedButton.icon(
                onPressed: () => _confirmLogOut(context),
                style: OutlinedButton.styleFrom(
                  foregroundColor: Theme.of(context).colorScheme.error,
                  side: BorderSide(
                    color: Theme.of(context).colorScheme.error
                        .withValues(alpha: 0.4),
                  ),
                ),
                icon: const PhosphorIcon(PhosphorIconsRegular.signOut),
                label: const Text('Log out'),
              ),
            ),
          ],
        ],
      ),
    );
  }

  void _push(BuildContext context, Widget screen) {
    Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => screen));
  }

  Future<void> _confirmLogOut(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Log out of Bloom?'),
        content: const Text('You’ll need to sign in again to use Bloom.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            style: TextButton.styleFrom(
              foregroundColor: Theme.of(dialogContext).colorScheme.error,
            ),
            child: const Text('Log out'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;

    try {
      await onLogOut!();
    } catch (_) {
      if (context.mounted) {
        showPhrSnack(context, 'Couldn’t log out. Please try again.');
      }
    }
  }
}
