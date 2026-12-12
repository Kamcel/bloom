import 'dart:ui' show lerpDouble;

import 'package:bloom/core/theme/app_colors.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/home/presentation/widgets/home_text.dart';

import 'package:bloom/features/profile/presentation/widgets/profile_avatar.dart';
import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

/// The Home header as a pinned sliver.
///
/// Expanded: a big two-line greeting on the left, with a large avatar and
/// notification bell on the right.
/// Scrolling: the avatar and bell shrink and glide up into the app bar, the
/// greeting fades up and away, and "My home" fades in on the left.
///
/// Everything is driven by one number, `t`, from 0 (expanded) to 1
/// (collapsed), taken from how far the list has scrolled.
class HomeHeaderDelegate extends SliverPersistentHeaderDelegate {
  HomeHeaderDelegate({
    required this.topInset,
    required this.horizontalPadding,
    required this.greeting,
    required this.dayPart,
    required this.firstName,
    required this.avatarName,
    required this.avatarUrl,
    required this.hasUnread,
    this.onAvatarTap,
    this.onBellTap,
  });

  /// Status bar height. The header draws behind it.
  final double topInset;
  final double horizontalPadding;

  /// "Good morning"
  final String greeting;
  final DayPart dayPart;

  /// Null shows just the greeting, with no name.
  final String? firstName;

  final String? avatarName;
  final String? avatarUrl;
  final bool hasUnread;
  final VoidCallback? onAvatarTap;
  final VoidCallback? onBellTap;

  /// Height of the bar once collapsed (below the status bar).
  static const double toolbarHeight = 64;

  /// Height of the header when fully open (below the status bar).
  static const double expandedHeight = 148;

  /// How far she has to scroll for the header to finish collapsing.
  static const double collapseRange = expandedHeight - toolbarHeight;

  static const double _avatarOpen = 60;
  static const double _avatarClosed = 40;

  @override
  double get minExtent => topInset + toolbarHeight;

  @override
  double get maxExtent => topInset + expandedHeight;

  @override
  bool shouldRebuild(HomeHeaderDelegate old) {
    return old.topInset != topInset ||
        old.horizontalPadding != horizontalPadding ||
        old.greeting != greeting ||
        old.dayPart != dayPart ||
        old.firstName != firstName ||
        old.avatarName != avatarName ||
        old.avatarUrl != avatarUrl ||
        old.hasUnread != hasUnread ||
        old.onAvatarTap != onAvatarTap ||
        old.onBellTap != onBellTap;
  }

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    final t = (shrinkOffset / collapseRange).clamp(0.0, 1.0);

    final size = lerpDouble(_avatarOpen, _avatarClosed, t)!;
    final gap = lerpDouble(12, 8, t)!;
    final centerY = lerpDouble(topInset + 68, topInset + toolbarHeight / 2, t)!;
    final actionsWidth = size * 2 + gap;

    final greetingOpacity = (1 - t * 2).clamp(0.0, 1.0);
    final titleOpacity = ((t - 0.5) * 2).clamp(0.0, 1.0);

    final colors = context.colors;

    return Material(
      color: colors.background,
      child: Stack(
        clipBehavior: Clip.hardEdge,
        children: [
          // A faint blush at the top that fades as the header closes.
          Positioned.fill(
            child: Opacity(
              opacity: 1 - t,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: const Alignment(-0.9, -1.1),
                    radius: 1.3,
                    colors: [
                      AppColor.mutedRose.withValues(alpha: 0.16),
                      AppColor.mutedRose.withValues(alpha: 0),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // A hairline appears along the bottom once it's the app bar. A
          // shadow would be painted over by the content scrolling under the
          // pinned header, so a line inside the header is used instead.
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            height: 1,
            child: ColoredBox(
              color: AppColor.deepPlum.withValues(alpha: 0.09 * t),
            ),
          ),

          // Big greeting, fading up and away.
          Positioned(
            left: horizontalPadding,
            right: horizontalPadding + actionsWidth + 12,
            top: centerY - 40,
            height: 80,
            child: IgnorePointer(
              child: Opacity(
                opacity: greetingOpacity,
                child: Transform.translate(
                  offset: Offset(0, -18 * t),
                  child: _Greeting(
                    greeting: greeting,
                    dayPart: dayPart,
                    firstName: firstName,
                  ),
                ),
              ),
            ),
          ),

          // "My home", fading in on the left of the app bar.
          Positioned(
            left: horizontalPadding,
            top: topInset,
            height: toolbarHeight,
            right: horizontalPadding + actionsWidth + 12,
            child: IgnorePointer(
              child: Opacity(
                opacity: titleOpacity,
                child: Transform.translate(
                  offset: Offset(0, 12 * (1 - titleOpacity)),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'My home',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.text.titleLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.3,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),

          // Avatar and bell: shrink and glide up as she scrolls.
          Positioned(
            right: horizontalPadding,
            top: centerY - size / 2,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _AvatarButton(
                  size: size,
                  t: t,
                  name: avatarName,
                  imageUrl: avatarUrl,
                  onTap: onAvatarTap,
                ),
                SizedBox(width: gap),
                _BellButton(
                  size: size,
                  t: t,
                  hasUnread: hasUnread,
                  onTap: onBellTap,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Greeting extends StatelessWidget {
  const _Greeting({
    required this.greeting,
    required this.dayPart,
    required this.firstName,
  });

  final String greeting;
  final DayPart dayPart;
  final String? firstName;

  IconData get _icon {
    return switch (dayPart) {
      DayPart.morning => PhosphorIconsRegular.sunHorizon,
      DayPart.afternoon => PhosphorIconsRegular.sun,
      DayPart.evening => PhosphorIconsRegular.moonStars,
    };
  }

  @override
  Widget build(BuildContext context) {
    final style = context.text.headlineMedium?.copyWith(
      fontWeight: FontWeight.w800,
      height: 1.15,
      letterSpacing: -0.5,
    );

    final name = firstName;
    final icon = PhosphorIcon(_icon, color: context.colors.highlight, size: 26);

    // No name yet: just "Good Morning" and the sun. Never a placeholder name.
    if (name == null) {
      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Flexible(
                child: Text(
                  greeting,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: style,
                ),
              ),
              const SizedBox(width: 8),
              icon,
            ],
          ),
        ],
      );
    }

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('$greeting,', maxLines: 1, style: style),
        Row(
          children: [
            Flexible(
              child: Text(
                name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: style?.copyWith(color: context.colors.accent),
              ),
            ),
            const SizedBox(width: 8),
            icon,
          ],
        ),
      ],
    );
  }
}

class _AvatarButton extends StatelessWidget {
  const _AvatarButton({
    required this.size,
    required this.t,
    required this.name,
    required this.imageUrl,
    required this.onTap,
  });

  final double size;
  final double t;
  final String? name;
  final String? imageUrl;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final ring = lerpDouble(3, 2, t)!;

    return Semantics(
      button: true,
      label: 'Open your profile',
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: size,
          height: size,
          padding: EdgeInsets.all(ring),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: context.colors.card,
            boxShadow: [
              BoxShadow(
                color: AppColor.deepPlum.withValues(alpha: 0.14 * (1 - t)),
                blurRadius: 14,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: ProfileAvatar(
            size: size - ring * 2,
            name: name,
            imageUrl: imageUrl,
          ),
        ),
      ),
    );
  }
}

class _BellButton extends StatelessWidget {
  const _BellButton({
    required this.size,
    required this.t,
    required this.hasUnread,
    required this.onTap,
  });

  final double size;
  final double t;
  final bool hasUnread;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final deepPlum = AppColor.deepPlum;

    return Semantics(
      button: true,
      label: hasUnread ? 'Notifications, new' : 'Notifications',
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: context.colors.card,
            boxShadow: [
              BoxShadow(
                color: deepPlum.withValues(alpha: 0.14 * (1 - t)),
                blurRadius: 14,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              PhosphorIcon(
                PhosphorIconsRegular.bell,
                color: context.colors.textPrimary,
                size: size * 0.46,
              ),
              if (hasUnread)
                Positioned(
                  top: size * 0.22,
                  right: size * 0.24,
                  child: Container(
                    width: size * 0.2,
                    height: size * 0.2,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColor.mutedRose,
                      border: Border.all(
                        color: context.colors.card,
                        width: 1.5,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
