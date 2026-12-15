import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/profile/data/models/user_profile.dart';
import 'package:bloom/features/profile/presentation/widgets/profile_avatar.dart';
import 'package:bloom/features/profile/presentation/widgets/profile_display.dart';
import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

/// The big card at the top: avatar, name, where she is, and a chevron.
class SettingsProfileCard extends StatelessWidget {
  const SettingsProfileCard({
    super.key,
    required this.profile,
    required this.onTap,
  });

  /// Null until she has saved her details.
  final UserProfile? profile;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    final name = profile?.name.trim();
    final hasName = name != null && name.isNotEmpty;

    final subtitle =
        locationLine(profile) ??
        (hasName ? l10n.settingsProfileView : l10n.settingsProfileAdd);

    return Material(
      color: context.colors.card,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.feature),
        side: BorderSide(
          color: context.colors.textSecondary.withValues(alpha: 0.12),
        ),
      ),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.all(AppSpacing.standard),
          child: Row(
            children: [
              ProfileAvatar(size: 64, name: name, imageUrl: profile?.avatarUrl),
              SizedBox(width: AppSpacing.standard),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      hasName ? name : l10n.settingsWelcome,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.text.titleLarge,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.text.bodyMedium?.copyWith(
                        color: context.colors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              PhosphorIcon(
                PhosphorIconsRegular.caretRight,
                color: context.colors.icon,
                size: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A rounded card holding tiles separated by inset dividers.
class SettingsGroup extends StatelessWidget {
  const SettingsGroup({super.key, required this.tiles});

  final List<Widget> tiles;

  /// Divider starts under the text: padding + icon tile + gap.
  static const double _dividerIndent = 16 + 40 + 14;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: context.colors.card,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.feature),
        side: BorderSide(
          color: context.colors.textSecondary.withValues(alpha: 0.12),
        ),
      ),
      child: Column(
        children: [
          for (var i = 0; i < tiles.length; i++) ...[
            if (i > 0)
              Divider(
                height: 1,
                indent: _dividerIndent,
                endIndent: AppSpacing.standard,
                color: context.colors.textSecondary.withValues(alpha: 0.15),
              ),
            tiles[i],
          ],
        ],
      ),
    );
  }
}

/// One settings row: icon tile, title, optional value, chevron.
class SettingsTile extends StatelessWidget {
  const SettingsTile({
    super.key,
    required this.icon,
    required this.color,
    required this.title,
    required this.onTap,
    this.subtitle,
    this.value,
  });

  final IconData icon;
  final Color color;
  final String title;
  final String? subtitle;

  /// Current setting shown on the right, e.g. "English".
  final String? value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final secondary = context.colors.textSecondary;

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.all(AppSpacing.standard),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(13),
              ),
              child: Center(child: PhosphorIcon(icon, color: color, size: 22)),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: context.text.titleSmall),
                  if (subtitle != null)
                    Text(
                      subtitle!,
                      style: context.text.bodySmall?.copyWith(color: secondary),
                    ),
                ],
              ),
            ),
            if (value != null) ...[
              Text(
                value!,
                style: context.text.bodyMedium?.copyWith(color: secondary),
              ),
              SizedBox(width: AppSpacing.tight),
            ],
            PhosphorIcon(
              PhosphorIconsRegular.caretRight,
              color: context.colors.icon,
              size: 18,
            ),
          ],
        ),
      ),
    );
  }
}
