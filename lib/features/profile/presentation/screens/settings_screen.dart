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
import 'package:bloom/l10n/app_localizations.dart';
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
    final l10n = AppLocalizations.of(context)!;
    final profile = ref.watch(userProfileProvider(userId)).value;

    final language =
        ref.watch(appLanguageControllerProvider).value ?? AppLanguage.english;

    final legalTiles = [
      if (onOpenTerms != null)
        SettingsTile(
          icon: PhosphorIconsRegular.fileText,
          color: context.colors.secondary,
          title: l10n.settingsTerms,
          onTap: onOpenTerms!,
        ),
      if (onOpenPrivacy != null)
        SettingsTile(
          icon: PhosphorIconsRegular.lockKey,
          color: AppColor.primaryDeep,
          title: l10n.settingsPrivacyPolicy,
          onTap: onOpenPrivacy!,
        ),
    ];

    return Scaffold(
      backgroundColor: context.colors.background,
      appBar: CustomAppBar(
        title: l10n.settingsTitle,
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
                  title: l10n.settingsSafetyCircle,
                  subtitle: l10n.settingsSafetyCircleDescription,
                  onTap: () => _push(context, const SafetyCircleScreen()),
                ),
                SettingsTile(
                  icon: PhosphorIconsRegular.bell,
                  color: AppColor.deepLavender,
                  title: l10n.settingsRemindersSecurity,
                  subtitle: l10n.settingsRemindersSecurityDescription,
                  onTap: () => _push(context, const RemindersSecurityScreen()),
                ),
                SettingsTile(
                  icon: PhosphorIconsRegular.translate,
                  color: AppColor.deepLavender,
                  title: l10n.settingsLanguage,
                  value: language.label,
                  onTap: () => showLanguageSheet(context),
                ),
              ],
            ),

            SizedBox(height: AppSpacing.standard),

            _SectionHeading(title: l10n.settingsSupportInformation),

            SizedBox(height: AppSpacing.tight),

            SettingsGroup(
              tiles: [
                SettingsTile(
                  icon: PhosphorIconsRegular.bookOpenText,
                  color: context.colors.success,
                  title: l10n.settingsLearn,
                  subtitle: l10n.settingsLearnDescription,
                  onTap: () => _push(context, const LearnScreen()),
                ),
                ...legalTiles,
              ],
            ),

            SizedBox(height: AppSpacing.standard),

            _SectionHeading(title: l10n.settingsAccount),

            SizedBox(height: AppSpacing.tight),

            SettingsGroup(
              tiles: [
                SettingsTile(
                  icon: PhosphorIconsRegular.envelopeSimple,
                  color: AppColor.deepLavender,
                  title: l10n.settingsEmailAddress,
                  subtitle: _email.isEmpty ? l10n.settingsNoEmail : _email,
                  onTap: () => _showEmailInfo(context),
                ),
              ],
            ),

            SizedBox(height: AppSpacing.standard),

            _SectionHeading(title: l10n.settingsAboutBloom),

            SizedBox(height: AppSpacing.tight),

            SettingsGroup(
              tiles: [
                SettingsTile(
                  icon: PhosphorIconsRegular.info,
                  color: context.colors.secondary,
                  title: l10n.settingsAbout,
                  subtitle: l10n.settingsAboutDescription,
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
                label: Text(l10n.settingsLogOut),
              ),
            ),

            SizedBox(height: AppSpacing.standard),

            Text(
              l10n.settingsFooter,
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
    final l10n = AppLocalizations.of(context)!;

    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.settingsAccountEmailTitle),
        content: Text(
          _email.isEmpty
              ? l10n.settingsNoEmailAddress
              : '$_email\n\n${l10n.settingsChangingEmail}',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(l10n.commonClose),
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
    final l10n = AppLocalizations.of(context)!;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.settingsLogOutConfirmTitle),
        content: Text(l10n.settingsLogOutConfirmMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.commonCancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            style: TextButton.styleFrom(
              foregroundColor: Theme.of(dialogContext).colorScheme.error,
            ),
            child: Text(l10n.settingsLogOut),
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
        showPhrSnack(context, l10n.settingsLogOutError);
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
