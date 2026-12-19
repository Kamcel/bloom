import 'dart:async';

import 'package:bloom/core/router/auth_destination.dart';
import 'package:bloom/core/router/routes.dart';
import 'package:bloom/features/auth/data/models/auth_state.dart';
import 'package:bloom/features/auth/presentation/providers/auth_controller.dart';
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

  bool _isInitializing = false;
  bool _didNavigate = false;
  String? _errorMessage;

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

      _controller.forward();
      unawaited(_initializeApp());
    });
  }

  Future<void> _initializeApp() async {
    if (_isInitializing || _didNavigate || !mounted) return;

    setState(() {
      _isInitializing = true;
      _errorMessage = null;
    });

    try {
      await Future<void>.delayed(const Duration(milliseconds: 700));

      if (!mounted || _didNavigate) return;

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

      if (user == null || user.emailConfirmedAt == null) {
        _navigate(Routes.welcome1);
        return;
      }

      final destination = await resolveAuthenticatedDestination(ref);

      if (!mounted || _didNavigate) return;

      _navigate(destination);
    } catch (error, stackTrace) {
      debugPrint('[Bloom][Startup] $error');
      debugPrintStack(stackTrace: stackTrace);

      if (!mounted || _didNavigate) return;

      setState(() {
        _errorMessage = 'We couldn’t verify your saved information. Please check your connection and try again.';
      });
    } finally {
      if (mounted) {
        setState(() => _isInitializing = false);
      }
    }
  }

  void _navigate(String route) {
    if (!mounted || _didNavigate) return;

    _didNavigate = true;
    context.go(route);
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      backgroundColor: colors.surface,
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
                    height: 150,
                    width: 150,
                  ),
                ),
              ),
              if (_errorMessage != null) ...[
                const SizedBox(height: 24),
                Text(
                  _errorMessage!,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Color(0xFF493C4B),
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 12),
                TextButton(
                  onPressed: _initializeApp,
                  child: const Text(
                    'Try again',
                    style: TextStyle(color: Color(0xFF806B9B)),
                  ),
                ),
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
