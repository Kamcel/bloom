import 'package:bloom/core/router/routes.dart';
import 'package:bloom/core/theme/app_colors.dart';
import 'package:bloom/core/theme/app_dimension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class WelcomeScreen1 extends StatefulWidget {
  const WelcomeScreen1({super.key});

  @override
  State<WelcomeScreen1> createState() => _WelcomeScreen1State();
}

class _WelcomeScreen1State extends State<WelcomeScreen1> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<_WelcomePageData> _pages = const [
    _WelcomePageData(
      image: 'assets/images/welcome_hero_1.webp',
      title: 'Welcome to Bloom',
      description:
          'Your pregnancy companion for a calmer, more supported journey.',
    ),
    _WelcomePageData(
      image: 'assets/images/welcome_hero_2.webp',
      title: 'A little more supported, every step of the way.',
      description: 'Track your journey, find helpful guidance, and prepare with confidence.',
    ),
    _WelcomePageData(
      image: 'assets/images/welcome_hero_3.webp',
      title: 'You’re not alone.',
      description:
          'From emotional support to birth preparation, Bloom is here for you.',
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _nextPage() {
    if (_currentPage == _pages.length - 1) {
      context.go(Routes.loginScreen);
      return;
    }

    _pageController.nextPage(
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeInOut,
    );
  }

  void _previousPage() {
    if (_currentPage == 0) return;

    _pageController.previousPage(
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeInOut,
    );
  }

  void _goToPage(int index) {
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          PageView.builder(
            controller: _pageController,
            itemCount: _pages.length,
            onPageChanged: (index) {
              setState(() => _currentPage = index);
            },
            itemBuilder: (context, index) {
              final page = _pages[index];

              return Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(
                    page.image,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return const ColoredBox(color: AppColor.deepPlum);
                    },
                  ),

                  const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        stops: [0.0, 0.35, 0.65, 1.0],
                        colors: [
                          Color(0x22000000),
                          Color(0x00000000),
                          Color(0x99000000),
                          Color(0xF0000000),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    left: AppSpacing.group,
                    right: AppSpacing.group,
                    bottom: 145,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          page.title,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.headlineLarge
                              ?.copyWith(
                                color: AppColor.softWhite,
                                fontWeight: FontWeight.bold,
                                height: 1.15,
                              ),
                        ),
                        const SizedBox(height: AppSpacing.standard),
                        Text(
                          page.description,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodyLarge
                              ?.copyWith(
                                color: AppColor.softWhite,
                                height: 1.45,
                              ),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),

          // Fixed Bloom branding.
          Positioned(
            top: 0,
            left: AppSpacing.group,
            right: AppSpacing.group,
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.only(top: AppSpacing.standard),
                child: Row(
                  children: [
                    SvgPicture.asset(
                      'assets/images/bloom_logo.svg',
                      width: 42,
                      height: 42,
                      colorFilter: const ColorFilter.mode(
                        AppColor.softWhite,
                        BlendMode.srcIn,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.tight),
                    Text(
                      'Bloom',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: AppColor.softWhite,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      '${_currentPage + 1} / ${_pages.length}',
                      style: Theme.of(context).textTheme.bodyMedium
                          ?.copyWith(color: AppColor.softWhite),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Persistent navigation.
          Positioned(
            left: AppSpacing.group,
            right: AppSpacing.group,
            bottom: 0,
            child: SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.only(
                  bottom: AppSpacing.standard,
                  top: AppSpacing.standard,
                ),
                child: Row(
                  children: [
                    SizedBox(
                      width: 92,
                      child: TextButton(
                        onPressed: _currentPage == 0 ? null : _previousPage,
                        style: TextButton.styleFrom(
                          foregroundColor: AppColor.softWhite,
                          disabledForegroundColor: AppColor.softWhite
                              .withValues(alpha: 0.35),
                        ),
                        child: const Text('Previous'),
                      ),
                    ),

                    Expanded(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(_pages.length, (index) {
                          final isActive = index == _currentPage;

                          return Semantics(
                            button: true,
                            label: 'Go to page ${index + 1}',
                            selected: isActive,
                            child: GestureDetector(
                              onTap: () => _goToPage(index),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 250),
                                margin: const EdgeInsets.symmetric(
                                  horizontal: 5,
                                ),
                                width: isActive ? 22 : 9,
                                height: 9,
                                decoration: BoxDecoration(
                                  color: isActive
                                      ? AppColor.dustyPink
                                      : AppColor.softWhite.withValues(
                                          alpha: 0.45,
                                        ),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                              ),
                            ),
                          );
                        }),
                      ),
                    ),

                    SizedBox(
                      width: 120,
                      child: FilledButton(
                        onPressed: _nextPage,
                        style: FilledButton.styleFrom(
                          backgroundColor: colors.primary,
                          foregroundColor: AppColor.softWhite,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 14,
                          ),
                          shape: const StadiumBorder(),
                        ),
                        child: Text(
                          _currentPage == _pages.length - 1
                              ? 'Get Started'
                              : 'Next →',
                          maxLines: 1,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _WelcomePageData {
  final String image;
  final String title;
  final String description;

  const _WelcomePageData({
    required this.image,
    required this.title,
    required this.description,
  });
}
