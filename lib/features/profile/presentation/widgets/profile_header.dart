import 'package:bloom/core/theme/app_colors.dart';
import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/profile/presentation/utils/profile_l10n.dart';
import 'package:bloom/features/profile/presentation/widgets/profile_bubble.dart';
import 'package:bloom/features/profile/presentation/widgets/profile_avatar.dart';
import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

class Header extends StatelessWidget {
  const Header({
    super.key,
    required this.nameListenable,
    required this.avatarUrl,
    required this.onChangeAvatar,
  });

  final TextEditingController nameListenable;
  final String? avatarUrl;
  final VoidCallback? onChangeAvatar;

  static const double _band = 120;
  static const double _avatar = 112;

  @override
  Widget build(BuildContext context) {
    final onPrimary = context.colors.onPrimary;
    final l10n = context.profileL10n;

    return Column(
      children: [
        SizedBox(
          height: _band + _avatar / 2,
          child: Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.topCenter,
            children: [
              Container(
                height: _band,
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppRadius.feature),
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [AppColor.deepLavender, AppColor.primaryDeep],
                  ),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      right: -30,
                      top: -40,
                      child: Bubble(size: 130, color: onPrimary, alpha: 0.10),
                    ),
                    Positioned(
                      left: -20,
                      bottom: -50,
                      child: Bubble(size: 110, color: onPrimary, alpha: 0.07),
                    ),
                  ],
                ),
              ),
              Positioned(
                top: _band - _avatar / 2,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: context.colors.background,
                      ),
                      child: ValueListenableBuilder<TextEditingValue>(
                        valueListenable: nameListenable,
                        builder: (context, value, _) => ProfileAvatar(
                          size: _avatar,
                          name: value.text,
                          imageUrl: avatarUrl,
                        ),
                      ),
                    ),
                    if (onChangeAvatar != null)
                      Positioned(
                        right: 0,
                        bottom: 4,
                        child: Semantics(
                          button: true,
                          label: l10n.profileChangePhoto,
                          child: Material(
                            color: context.colors.primary,
                            shape: CircleBorder(
                              side: BorderSide(
                                color: context.colors.background,
                                width: 3,
                              ),
                            ),
                            clipBehavior: Clip.antiAlias,
                            child: InkWell(
                              onTap: onChangeAvatar,
                              child: SizedBox.square(
                                dimension: 40,
                                child: Center(
                                  child: PhosphorIcon(
                                    PhosphorIconsFill.camera,
                                    color: onPrimary,
                                    size: 20,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: AppSpacing.standard),
        ValueListenableBuilder<TextEditingValue>(
          valueListenable: nameListenable,
          builder: (context, value, _) {
            final name = value.text.trim();

            return Text(
              name.isEmpty ? l10n.profileYourName : name,
              textAlign: TextAlign.center,
              style: context.text.headlineSmall?.copyWith(
                color: name.isEmpty ? context.colors.textSecondary : null,
              ),
            );
          },
        ),
      ],
    );
  }
}
