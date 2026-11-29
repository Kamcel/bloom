import 'package:bloom/core/router/routes.dart';
import 'package:bloom/features/auth/data/models/auth_state.dart';
import 'package:bloom/features/auth/presentation/providers/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// Sits above every screen (see the ShellRoute in app_router.dart).
///
/// 1. Keeps [authControllerProvider] alive for the whole session. It is an
///    auto-dispose provider, so without a listener it would be thrown away
///    when the last screen using it closes, and later auth events would be
///    lost.
/// 2. Opens the "create new password" screen whenever a password-recovery
///    link signs the user in, whichever screen they are on.
class AuthEventListener extends ConsumerWidget {
  const AuthEventListener({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen<AuthState>(authControllerProvider, (previous, next) {
      next.maybeWhen(
        passwordRecovery: (_) =>
            GoRouter.of(context).go(Routes.createNewPasswordScreen),
        orElse: () {},
      );
    });

    return child;
  }
}
