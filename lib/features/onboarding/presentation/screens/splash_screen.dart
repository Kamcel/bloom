import 'package:bloom/core/router/routes.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/auth/data/models/auth_state.dart';
import 'package:bloom/features/auth/presentation/providers/auth_controller.dart';
import 'package:bloom/features/my_pregnancy/presentation/provider/pregnancy_provider.dart';
import 'package:bloom/features/onboarding/presentation/providers/onboarding_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fadeAnimation;
  late final Animation<double> _scaleAnimation;

  bool _didNavigate = false;
  bool _isInitializing = false;
  String? _startupError;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );

    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    );

    _scaleAnimation = Tween<double>(
      begin: 0.94,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      if (context.reduceMotion) {
        _controller.value = 1.0;
      } else {
        _controller.forward();
      }

      _initializeApp();
    });
  }

  Future<void> _initializeApp() async {
    if (_didNavigate || _isInitializing || !mounted) return;

    setState(() {
      _isInitializing = true;
      _startupError = null;
    });

    try {
      final authState = ref.read(authControllerProvider);

      final isRecovering = authState.maybeWhen(
        passwordRecovery: (_) => true,
        orElse: () => false,
      );

      if (isRecovering) {
        _navigate(Routes.createNewPasswordScreen);
        return;
      }

      final user = Supabase.instance.client.auth.currentUser;

      // New or unverified users must authenticate first.
      if (user == null || user.emailConfirmedAt == null) {
        _navigate(Routes.welcome1);
        return;
      }

      // Supabase is the source of truth for onboarding completion.
      final onboardingCompleted = await ref
          .read(onboardingRepositoryProvider)
          .isOnboardingCompleted();

      if (!mounted || _didNavigate) return;

      if (!onboardingCompleted) {
        _navigate(Routes.onboardingScreen);
        return;
      }

      // Restore the local pregnancy record from remote onboarding data
      // when the app has been reinstalled or its data was cleared.
      final pregnancy = await ref
          .read(pregnancyRepositoryProvider)
          .initializeFromOnboarding();

      if (!mounted || _didNavigate) return;

      if (pregnancy == null) {
        throw StateError(
          'Onboarding is complete, but pregnancy data could not be restored.',
        );
      }

      _navigate(Routes.homeScreen);
    } catch (error, stackTrace) {
      debugPrint('[Bloom][Startup] $error');
      debugPrintStack(stackTrace: stackTrace);

      if (!mounted || _didNavigate) return;

      setState(() {
        _isInitializing = false;
        _startupError = 'We could not load your information. Please check your connection and try again.';
      });
    }
  }

  void _navigate(String route) {
    if (!mounted || _didNavigate) return;

    _didNavigate = true;
    context.go(route);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Scaffold(
      backgroundColor: colors.background,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              FadeTransition(
                opacity: _fadeAnimation,
                child: ScaleTransition(
                  scale: _scaleAnimation,
                  child: SvgPicture.asset(
                    'assets/images/bloom_logo.svg',
                    height: 100,
                    width: 100,
                  ),
                ),
              ),
              if (_startupError != null) ...[
                const SizedBox(height: 24),
                Text(_startupError!, textAlign: TextAlign.center),
                const SizedBox(height: 12),
                TextButton(
                  onPressed: _initializeApp,
                  child: const Text('Try again'),
                ),
              ] else if (_isInitializing) ...[
                const SizedBox(height: 24),
                const CircularProgressIndicator(),
              ],
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
