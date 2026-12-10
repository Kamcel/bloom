import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';

import 'package:bloom/features/tools/phr/presentation/widgets/phr_ui.dart';
import 'package:flutter/material.dart';

import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

/// Slim top bar for Learn pages: a round back button and nothing else, so the
/// big title in the page can do the talking.
class LearnTopBar extends StatelessWidget implements PreferredSizeWidget {
  const LearnTopBar({super.key, this.showBack = true});

  /// Pass false on the landing page when Learn is a top-level tab.
  final bool showBack;

  @override
  Size get preferredSize => const Size.fromHeight(64);

  @override
  Widget build(BuildContext context) {
    return Material(
      color: context.colors.background,
      child: SafeArea(
        bottom: false,
        child: SizedBox(
          height: preferredSize.height,
          child: Padding(
            padding: phrScreenInsets,
            child: Align(
              alignment: Alignment.centerLeft,
              child: showBack ? const _BackCircle() : const SizedBox.shrink(),
            ),
          ),
        ),
      ),
    );
  }
}

class _BackCircle extends StatelessWidget {
  const _BackCircle();

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: 'Back',
      child: Material(
        color: context.colors.primarySoft,
        shape: const CircleBorder(),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => Navigator.of(context).maybePop(),
          child: SizedBox.square(
            dimension: 44,
            child: Center(
              child: PhosphorIcon(
                PhosphorIconsRegular.caretLeft,
                color: context.colors.textPrimary,
                size: 22,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Soft squircle holding an icon in a tint of [color].
class LearnIconTile extends StatelessWidget {
  const LearnIconTile({
    super.key,
    required this.icon,
    required this.color,
    this.size = 48,
  });

  final IconData icon;
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(size * 0.32),
      ),
      child: Center(
        child: PhosphorIcon(icon, color: color, size: size * 0.5),
      ),
    );
  }
}

/// Big centred page header: icon, title, small count line. The pattern from
/// the Tips screens, in Bloom's colours.
class LearnPageHeader extends StatelessWidget {
  const LearnPageHeader({
    super.key,
    required this.icon,
    required this.color,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final Color color;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        LearnIconTile(icon: icon, color: color, size: 84),
        SizedBox(height: AppSpacing.standard),
        Text(
          title,
          textAlign: TextAlign.center,
          style: context.text.headlineSmall,
        ),
        SizedBox(height: AppSpacing.tight),
        Text(
          subtitle,
          textAlign: TextAlign.center,
          style: context.text.bodyMedium?.copyWith(
            color: context.colors.textSecondary,
          ),
        ),
      ],
    );
  }
}

/// Pill-shaped search field with a clear button.
class LearnSearchField extends StatelessWidget {
  const LearnSearchField({
    super.key,
    required this.controller,
    required this.hint,
    required this.onChanged,
  });

  final TextEditingController controller;
  final String hint;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(28),
      borderSide: BorderSide(
        color: context.colors.textSecondary.withValues(alpha: 0.15),
      ),
    );

    return TextField(
      controller: controller,
      onChanged: onChanged,
      textInputAction: TextInputAction.search,
      decoration: InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: context.colors.card,
        border: border,
        enabledBorder: border,
        focusedBorder: border.copyWith(
          borderSide: BorderSide(color: context.colors.primary, width: 1.5),
        ),
        prefixIcon: PhosphorIcon(
          PhosphorIconsRegular.magnifyingGlass,
          color: context.colors.icon,
        ),
        suffixIcon: ValueListenableBuilder<TextEditingValue>(
          valueListenable: controller,
          builder: (context, value, _) {
            if (value.text.isEmpty) return const SizedBox.shrink();
            return IconButton(
              tooltip: 'Clear',
              icon: PhosphorIcon(
                PhosphorIconsFill.xCircle,
                color: context.colors.icon,
              ),
              onPressed: () {
                controller.clear();
                onChanged('');
              },
            );
          },
        ),
      ),
    );
  }
}

/// A rounded card that holds rows separated by inset dividers, like the
/// grouped lists in the Tips app.
class LearnGroupedCard extends StatelessWidget {
  const LearnGroupedCard({super.key, required this.rows});

  final List<Widget> rows;

  /// Divider starts where the text starts: padding + tile + gap.
  static const double _dividerIndent = 16 + 48 + 14;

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
          for (var i = 0; i < rows.length; i++) ...[
            if (i > 0)
              Divider(
                height: 1,
                indent: _dividerIndent,
                endIndent: AppSpacing.standard,
                color: context.colors.textSecondary.withValues(alpha: 0.15),
              ),
            rows[i],
          ],
        ],
      ),
    );
  }
}

/// One tappable row: icon tile, title, up to two lines of description.
class LearnRow extends StatelessWidget {
  const LearnRow({
    super.key,
    required this.icon,
    required this.color,
    required this.title,
    required this.onTap,
    this.subtitle,
    this.tag,
  });

  final IconData icon;
  final Color color;
  final String title;
  final String? subtitle;

  /// Small label above the title, e.g. "Guide" or "Glossary" in search.
  final String? tag;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final secondary = context.text.bodyMedium?.copyWith(
      color: context.colors.textSecondary,
    );

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.all(AppSpacing.standard),
        child: Row(
          children: [
            LearnIconTile(icon: icon, color: color),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (tag != null)
                    Text(
                      tag!.toUpperCase(),
                      style: context.text.labelSmall?.copyWith(
                        color: color,
                        letterSpacing: 0.8,
                      ),
                    ),
                  Text(title, style: context.text.titleMedium),
                  if (subtitle != null && subtitle!.isNotEmpty) ...[
                    const SizedBox(height: 2),
                    Text(
                      subtitle!,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: secondary,
                    ),
                  ],
                ],
              ),
            ),
            SizedBox(width: AppSpacing.tight),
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

/// Section label above a card, optionally with a "See all" action.
class LearnSectionTitle extends StatelessWidget {
  const LearnSectionTitle({
    super.key,
    required this.title,
    this.actionLabel,
    this.onAction,
  });

  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Text(title, style: context.text.titleMedium)),
        if (actionLabel != null && onAction != null)
          TextButton(onPressed: onAction, child: Text(actionLabel!)),
      ],
    );
  }
}

/// A soft card with an icon and a short message.
class LearnCallout extends StatelessWidget {
  const LearnCallout({
    super.key,
    required this.icon,
    required this.title,
    required this.body,
    required this.color,
  });

  final IconData icon;
  final String title;
  final String body;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppSpacing.standard),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.09),
        borderRadius: AppRadius.cardAll,
        border: Border.all(color: color.withValues(alpha: 0.25)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          PhosphorIcon(icon, color: color, size: 24),
          SizedBox(width: AppSpacing.standard),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: context.text.titleSmall),
                SizedBox(height: AppSpacing.tight),
                Text(
                  body,
                  style: context.text.bodyMedium?.copyWith(
                    color: context.colors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// "Educational, not medical advice" line used at the foot of Learn pages.
class LearnFootnote extends StatelessWidget {
  const LearnFootnote({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      'Learn is here to help you understand Bloom and your pregnancy. It '
      'isn’t medical advice. Talk to your healthcare professional about '
      'anything that worries you.',
      textAlign: TextAlign.center,
      style: context.text.bodySmall?.copyWith(
        color: context.colors.textSecondary,
      ),
    );
  }
}
