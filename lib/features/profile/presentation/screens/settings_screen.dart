import 'package:bloom/core/models/app_language.dart';
import 'package:bloom/core/providers/app_language_provider.dart';
import 'package:bloom/core/theme/app_colors.dart';
import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/core/widgets/custom_app_bar.dart';
import 'package:bloom/features/profile/presentation/providers/user_profile_providers.dart';
import 'package:bloom/features/profile/presentation/screens/profile_screen.dart';
import 'package:bloom/features/profile/presentation/screens/reminders_security_screen.dart';
import 'package:bloom/features/profile/presentation/widgets/language_sheet.dart';
import 'package:bloom/features/profile/presentation/widgets/settings_widgets.dart';
import 'package:bloom/features/profile/presentation/widgets/theme_mode_section.dart';
import 'package:bloom/features/tools/learn/presentation/screens/learn_screen.dart';
import 'package:bloom/features/tools/phr/presentation/widgets/phr_ui.dart';
import 'package:bloom/features/tools/safety_circle/presentation/screens/safety_circle_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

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

  String get _email => Supabase.instance.client.auth.currentUser?.email ?? '';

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
      appBar: const CustomAppBar(
        title: 'Settings',
        showBack: true,
        showSkip: false,
      ),
      body: SafeArea(
        child: ListView(
          padding:
              phrScreenInsets +
              EdgeInsets.symmetric(vertical: AppSpacing.standard),
          children: [
            SettingsProfileCard(
              profile: profile,
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => ProfileScreen(
                      userId: userId,
                      onChangeAvatar: onChangeAvatar,
                    ),
                  ),
                );
              },
            ),

            SizedBox(height: AppSpacing.group),

            const ThemeModeSection(),

            SizedBox(height: AppSpacing.standard),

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
                  icon: PhosphorIconsRegular.bell,
                  color: AppColor.deepLavender,
                  title: 'Reminders & Security',
                  subtitle: 'Manage notifications and privacy',
                  onTap: () => _push(context, const RemindersSecurityScreen()),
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

            _SectionHeading(title: 'SUPPORT & INFORMATION'),

            SizedBox(height: AppSpacing.tight),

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

            SizedBox(height: AppSpacing.standard),

            _SectionHeading(title: 'ACCOUNT'),

            SizedBox(height: AppSpacing.tight),

            SettingsGroup(
              tiles: [
                SettingsTile(
                  icon: PhosphorIconsRegular.envelopeSimple,
                  color: AppColor.deepLavender,
                  title: 'Email address',
                  subtitle: _email.isEmpty ? 'No email available' : _email,
                  onTap: () => _showEmailInfo(context),
                ),
              ],
            ),

            SizedBox(height: AppSpacing.standard),

            _SectionHeading(title: 'ABOUT BLOOM'),

            SizedBox(height: AppSpacing.tight),

            SettingsGroup(
              tiles: [
                SettingsTile(
                  icon: PhosphorIconsRegular.info,
                  color: context.colors.secondary,
                  title: 'About Bloom',
                  subtitle: 'Our purpose and app information',
                  onTap: () => _showAbout(context),
                ),
              ],
            ),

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

            SizedBox(height: AppSpacing.standard),

            Text(
              'Bloom supports you, it doesn’t replace your care team.',
              textAlign: TextAlign.center,
              style: context.text.bodySmall?.copyWith(
                color: context.colors.textSecondary,
              ),
            ),

            SizedBox(height: AppSpacing.standard),
          ],
        ),
      ),
    );
  }

  void _push(BuildContext context, Widget screen) {
    Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => screen));
  }

  void _showEmailInfo(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Your account email'),
        content: Text(
          _email.isEmpty
              ? 'No email address is available.'
              : 'You’re signed in with $_email.\n\n'
                    'Changing your account email isn’t available here yet.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _showAbout(BuildContext context) {
    showAboutDialog(
      context: context,
      applicationName: 'Bloom',
      applicationVersion: 'Pregnancy companion',
      applicationIcon: Icon(
        PhosphorIconsFill.flowerLotus,
        color: context.colors.primary,
        size: 36,
      ),
      children: const [
        Text(
          'Bloom is a pregnancy companion designed to make '
          'the journey feel a little less overwhelming and '
          'a lot more supported.',
        ),
        SizedBox(height: 12),
        Text('Bloom supports you, it doesn’t replace your care team.'),
      ],
    );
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

    if (confirmed != true || !context.mounted) return;

    try {
      if (onLogOut != null) {
        await onLogOut!();
      } else {
        await Supabase.instance.client.auth.signOut();
      }
    } catch (_) {
      if (context.mounted) {
        showPhrSnack(context, 'Couldn’t log out. Please try again.');
      }
    }
  }
}

class _SectionHeading extends StatelessWidget {
  const _SectionHeading({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: AppSpacing.tight,
        bottom: AppSpacing.tight,
      ),
      child: Text(
        title,
        style: context.text.labelMedium?.copyWith(
          color: context.colors.textSecondary,
          letterSpacing: 1.1,
        ),
      ),
    );
  }
}
