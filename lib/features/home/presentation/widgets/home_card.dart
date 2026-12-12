import 'package:bloom/core/theme/app_colors.dart';
import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:flutter/material.dart';

/// Text colours for the pastel Home cards.
///
/// Every Home card sits on a pastel from `AppColor` (pastelPink, paleLilac,
/// softPurple, mintGreen), and those stay the same in light and dark mode. So
/// the text on them is black in both modes: it never turns light on a light
/// card.
abstract final class HomeInk {
  static const Color text = Color(0xFF000000);

  /// Secondary text, 70% black.
  static const Color soft = Color(0xB3000000);

  /// Icons and hints, 50% black.
  static const Color faint = Color(0x80000000);

  /// Frosted white used for pills and badges on a pastel card.
  static const Color frost = Color(0x8CFFFFFF);
}

/// The surface every Home card sits on: a soft rounded face and a gentle
/// floating shadow, with no outline. Tappable with a proper ripple.
class HomeCard extends StatelessWidget {
  const HomeCard({
    super.key,
    required this.child,
    this.onTap,
    this.gradient,
    this.color,
    this.padding,
    this.semanticLabel,
  });

  final Widget child;
  final VoidCallback? onTap;

  /// Use one of [gradient] or [color]. Neither gives the plain card colour.
  final Gradient? gradient;
  final Color? color;
  final EdgeInsetsGeometry? padding;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppRadius.feature);

    return Semantics(
      container: true,
      button: onTap != null,
      label: semanticLabel,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: radius,
          boxShadow: [
            BoxShadow(
              color: AppColor.deepPlum.withValues(alpha: 0.09),
              blurRadius: 22,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: radius,
          child: Material(
            type: MaterialType.transparency,
            child: Ink(
              decoration: BoxDecoration(
                color: gradient == null ? (color ?? context.colors.card) : null,
                gradient: gradient,
                borderRadius: radius,
              ),
              child: InkWell(
                onTap: onTap,
                child: Padding(
                  padding: padding ?? EdgeInsets.all(AppSpacing.group),
                  child: child,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Soft pill used for small labels on cards.
class HomePill extends StatelessWidget {
  const HomePill({
    super.key,
    required this.label,
    this.icon,
    this.background,
    this.foreground,
  });

  final String label;
  final IconData? icon;
  final Color? background;
  final Color? foreground;

  @override
  Widget build(BuildContext context) {
    final fg = foreground ?? HomeInk.text;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
      decoration: ShapeDecoration(
        shape: const StadiumBorder(),
        color: background ?? HomeInk.frost,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 16, color: fg),
            const SizedBox(width: 6),
          ],
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: context.text.labelMedium?.copyWith(
                color: fg,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Loading and message states, in the same card style.
class HomeInfoCard extends StatelessWidget {
  const HomeInfoCard.loading({super.key})
    : title = null,
      message = null,
      onRetry = null;

  const HomeInfoCard.message({
    super.key,
    required String this.title,
    required String this.message,
    this.onRetry,
  });

  final String? title;
  final String? message;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    if (title == null) {
      return const HomeCard(
        child: SizedBox(
          height: 96,
          child: Center(child: CircularProgressIndicator()),
        ),
      );
    }

    return HomeCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title!, style: context.text.titleMedium),
          SizedBox(height: AppSpacing.tight),
          Text(
            message!,
            style: context.text.bodyMedium?.copyWith(
              color: context.colors.textSecondary,
            ),
          ),
          if (onRetry != null) ...[
            SizedBox(height: AppSpacing.tight),
            TextButton(onPressed: onRetry, child: const Text('Try again')),
          ],
        ],
      ),
    );
  }
}
