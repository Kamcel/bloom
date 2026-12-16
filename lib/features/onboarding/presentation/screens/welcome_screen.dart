import 'package:bloom/core/router/routes.dart';
import 'package:bloom/core/theme/app_colors.dart';
import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/core/widgets/app_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class _WelcomeSlideData {
  const _WelcomeSlideData({required this.headline});
  final String headline;
}

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  static const List<_WelcomeSlideData> _slides = [
    _WelcomeSlideData(headline: 'Welcome to \nBloom'),
    _WelcomeSlideData(
      headline: 'A little more\nsupported, every\nstep of the way',
    ),
    _WelcomeSlideData(
      headline:
          'Pregnancy comes with many emotions, you don\'t have to navigate them alone',
    ),
  ];

  final PageController _pageController = PageController();
  int _currentIndex = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onPrimaryAction() {
    if (_currentIndex < _slides.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 280),
        curve: Curves.easeOutCubic,
      );
    } else {
      context.go(Routes.signUpScreen);
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final isLastSlide = _currentIndex == _slides.length - 1;

    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          final heroSize = (constraints.maxHeight * 0.28).clamp(150.0, 250.0);

          return Stack(
            fit: StackFit.expand,
            children: [
              // Preserved background image
              Image.asset('assets/images/bloom_bg.webp', fit: BoxFit.cover),

              // Subtle dark scrim for text readability over bloom_bg.webp
              const DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black26,
                      Colors.black45,
                      Colors.black87,
                    ],
                    stops: [0.0, 0.55, 1.0],
                  ),
                ),
              ),

              SafeArea(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Top brand logo
                    Padding(
                      padding: const EdgeInsets.fromLTRB(
                        AppSpacing.group,
                        AppSpacing.standard,
                        AppSpacing.group,
                        AppSpacing.tight,
                      ),
                      child: SvgPicture.asset(
                        'assets/images/bloom_logo.svg',
                        width: 60,
                        height: 60,
                        colorFilter: const ColorFilter.mode(
                          AppColor.softWhite,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),

                    // Center hero picture stays stationary while text swipes
                    Center(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.standard,
                          vertical: AppSpacing.tight,
                        ),
                        child: Image.asset(
                          'assets/images/bloom_illustration_no_mask.webp',
                          height: heroSize,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),

                    // PageView containing only the changing texts
                    Expanded(
                      child: PageView.builder(
                        controller: _pageController,
                        itemCount: _slides.length,
                        onPageChanged: (index) {
                          setState(() {
                            _currentIndex = index;
                          });
                        },
                        itemBuilder: (context, index) {
                          final slide = _slides[index];
                          final useCompactDisplay =
                              index == 2 || constraints.maxHeight < 700;
                          final baseStyle = useCompactDisplay
                              ? textTheme.displayMedium
                              : textTheme.displayLarge;

                          return Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppSpacing.standard,
                            ),
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: SingleChildScrollView(
                                physics: const NeverScrollableScrollPhysics(),
                                child: Text(
                                  slide.headline,
                                  style: baseStyle?.copyWith(
                                    color: AppColor.softWhite,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),

                    // Page indicators + single stationary primary CTA
                    Padding(
                      padding: const EdgeInsets.fromLTRB(
                        AppSpacing.standard,
                        AppSpacing.tight,
                        AppSpacing.standard,
                        AppSpacing.standard,
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: List.generate(_slides.length, (index) {
                              final active = index == _currentIndex;
                              return GestureDetector(
                                onTap: () => _pageController.animateToPage(
                                  index,
                                  duration: const Duration(milliseconds: 250),
                                  curve: Curves.easeOutCubic,
                                ),
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 200),
                                  margin: const EdgeInsets.symmetric(
                                    horizontal: 4,
                                  ),
                                  width: active ? 20 : 8,
                                  height: 8,
                                  decoration: BoxDecoration(
                                    color: active
                                        ? AppColor.softWhite
                                        : AppColor.softWhite.withValues(
                                            alpha: 0.4,
                                          ),
                                    borderRadius: BorderRadius.circular(999),
                                  ),
                                ),
                              );
                            }),
                          ),
                          Gap.vStandard,
                          AppButton(
                            label: isLastSlide ? 'Get Started' : 'Continue',
                            onPressed: _onPrimaryAction,
                          ),
                          TextButton(
                            onPressed: () => context.go(Routes.loginScreen),
                            child: Text(
                              'I already have an account',
                              style: textTheme.bodyMedium?.copyWith(
                                color: AppColor.softWhite,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
