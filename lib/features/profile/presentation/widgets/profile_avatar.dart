import 'package:bloom/core/theme/app_colors.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/profile/presentation/widgets/profile_display.dart';

import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

/// Round avatar. Shows the saved photo if there is one and it loads; otherwise
/// her initials on a soft gradient, or a person icon if she has no name yet.
///
/// The photo is a network image, so offline (or before it loads) she sees the
/// initials instead of a blank circle.
class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({
    super.key,
    required this.size,
    this.name,
    this.imageUrl,
  });

  final double size;
  final String? name;
  final String? imageUrl;

  @override
  Widget build(BuildContext context) {
    final url = imageUrl?.trim();
    final fallback = _Fallback(size: size, name: name);

    return SizedBox.square(
      dimension: size,
      child: ClipOval(
        child: (url == null || url.isEmpty)
            ? fallback
            : Image.network(
                url,
                fit: BoxFit.cover,
                width: size,
                height: size,
                // cacheWidth keeps big photos from using lots of memory.
                cacheWidth: (size * 3).round(),
                loadingBuilder: (context, child, progress) =>
                    progress == null ? child : fallback,
                errorBuilder: (context, error, stackTrace) => fallback,
              ),
      ),
    );
  }
}

class _Fallback extends StatelessWidget {
  const _Fallback({required this.size, required this.name});

  final double size;
  final String? name;

  @override
  Widget build(BuildContext context) {
    final initials = initialsFor(name);
    final onPrimary = context.colors.onPrimary;

    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColor.mutedRose, AppColor.deepLavender],
        ),
      ),
      child: Center(
        child: initials.isEmpty
            ? PhosphorIcon(
                PhosphorIconsFill.user,
                color: onPrimary,
                size: size * 0.5,
              )
            : Text(
                initials,
                style: context.text.headlineSmall?.copyWith(
                  color: onPrimary,
                  fontSize: size * 0.36,
                ),
              ),
      ),
    );
  }
}
