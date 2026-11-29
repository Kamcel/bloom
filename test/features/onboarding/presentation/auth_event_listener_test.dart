import 'package:bloom/core/router/routes.dart';
import 'package:bloom/features/auth/data/models/auth_event.dart';
import 'package:bloom/features/auth/data/models/auth_state.dart';
import 'package:bloom/features/auth/data/models/user_auth.dart';
import 'package:bloom/features/auth/presentation/providers/auth_controller.dart';
import 'package:bloom/features/auth/presentation/providers/auth_providers.dart';
import 'package:bloom/features/auth/presentation/widgets/auth_event_listener.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart' show AuthChangeEvent;

import '../../../helpers/fake_auth_repository.dart';

final _verifiedUser = UserAuth(
  id: 'u1',
  name: 'Amina',
  email: 'amina@example.com',
  emailVerifiedAt: DateTime(2026, 1, 1),
);

void main() {
  late FakeAuthRepository auth;
  late ProviderContainer container;

  Future<void> pumpApp(WidgetTester tester) async {
    auth = FakeAuthRepository();
    addTearDown(auth.dispose);

    container = ProviderContainer(
      overrides: [authRepositoryProvider.overrideWithValue(auth)],
    );
    addTearDown(container.dispose);

    // Same shape as app_router.dart: every screen inside the shell.
    final router = GoRouter(
      initialLocation: Routes.loginScreen,
      routes: [
        ShellRoute(
          builder: (context, state, child) => AuthEventListener(child: child),
          routes: [
            GoRoute(
              path: Routes.loginScreen,
              builder: (_, __) => const Text('LOGIN'),
            ),
            GoRoute(
              path: Routes.createNewPasswordScreen,
              builder: (_, __) => const Text('CREATE NEW PASSWORD'),
            ),
          ],
        ),
      ],
    );
    addTearDown(router.dispose);

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp.router(routerConfig: router),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('a password-recovery event opens the new-password screen', (
    tester,
  ) async {
    await pumpApp(tester);
    expect(find.text('LOGIN'), findsOneWidget);

    auth.events.add(
      AuthEvent(event: AuthChangeEvent.passwordRecovery, user: _verifiedUser),
    );
    await tester.pumpAndSettle();

    expect(find.text('CREATE NEW PASSWORD'), findsOneWidget);
    expect(find.text('LOGIN'), findsNothing);
  });

  testWidgets('a normal sign-in event does not move the user', (tester) async {
    await pumpApp(tester);

    auth.events.add(
      AuthEvent(event: AuthChangeEvent.signedIn, user: _verifiedUser),
    );
    await tester.pumpAndSettle();

    expect(find.text('LOGIN'), findsOneWidget);
    expect(find.text('CREATE NEW PASSWORD'), findsNothing);
  });

  testWidgets('a recovery event with no session is an error, not a redirect', (
    tester,
  ) async {
    await pumpApp(tester);

    auth.events.add(
      const AuthEvent(event: AuthChangeEvent.passwordRecovery, user: null),
    );
    await tester.pumpAndSettle();

    expect(find.text('LOGIN'), findsOneWidget);
    expect(
      container
          .read(authControllerProvider)
          .maybeWhen(authError: (_) => true, orElse: () => false),
      isTrue,
    );
  });

  testWidgets('the auth controller stays alive while the app is running', (
    tester,
  ) async {
    await pumpApp(tester);

    auth.events.add(
      AuthEvent(event: AuthChangeEvent.passwordRecovery, user: _verifiedUser),
    );
    await tester.pumpAndSettle();

    // Read later with nobody else watching: the state is still there.
    expect(
      container
          .read(authControllerProvider)
          .maybeWhen(passwordRecovery: (_) => true, orElse: () => false),
      isTrue,
    );
  });
}
