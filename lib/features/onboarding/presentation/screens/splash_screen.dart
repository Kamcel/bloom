import 'dart:async';

import 'package:bloom/core/router/auth_destination.dart';
import 'package:bloom/core/router/routes.dart';
import 'package:bloom/features/auth/data/models/auth_state.dart';
import 'package:bloom/features/auth/presentation/providers/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Resolves the initial destination while the native splash remains visible.
class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  bool _isInitializing = false;
  bool _didNavigate = false;
  bool _nativeSplashRemoved = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        unawaited(_initializeApp());
      }
    });
  }

  Future<void> _initializeApp() async {
    if (_isInitializing || _didNavigate || !mounted) return;

    setState(() {
      _isInitializing = true;
      _errorMessage = null;
    });

    try {
      final authState = ref.read(authControllerProvider);

      final isRecovering = authState.maybeWhen(
        passwordRecovery: (_) => true,
        orElse: () => false,
      );

      if (isRecovering) {
        await _navigate(Routes.createNewPasswordScreen);
        return;
      }

      final user = Supabase.instance.client.auth.currentUser;

      if (user == null || user.emailConfirmedAt == null) {
        await _navigate(Routes.welcome1);
        return;
      }

      // Preserve existing returning-user and pregnancy restoration logic.
      final destination = await resolveAuthenticatedDestination(ref);

      if (!mounted || _didNavigate) return;

      await _navigate(destination);
    } catch (error, stackTrace) {
      debugPrint('[Bloom][Startup] $error');
      debugPrintStack(stackTrace: stackTrace);

      if (!mounted || _didNavigate) return;

      setState(() {
        _errorMessage = 'We couldn’t verify your saved information. Please check your connection and try again.';
      });

      await _removeNativeSplashAfterFrame();
    } finally {
      if (mounted) {
        setState(() => _isInitializing = false);
      }
    }
  }

  Future<void> _navigate(String route) async {
    if (!mounted || _didNavigate) return;

    _didNavigate = true;
    context.go(route);

    await _removeNativeSplashAfterFrame();
  }

  Future<void> _removeNativeSplashAfterFrame() async {
    if (_nativeSplashRemoved) return;

    // Allow the destination or error UI to render first.
    await WidgetsBinding.instance.endOfFrame;
    await WidgetsBinding.instance.endOfFrame;

    if (_nativeSplashRemoved) return;

    _nativeSplashRemoved = true;
    FlutterNativeSplash.remove();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colors.surface,
      body: _errorMessage == null
          ? const SizedBox.expand()
          : Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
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
                      onPressed: _isInitializing ? null : _initializeApp,
                      child: const Text(
                        'Try again',
                        style: TextStyle(color: Color(0xFF806B9B)),
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
