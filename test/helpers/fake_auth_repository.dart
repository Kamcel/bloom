import 'dart:async';

import 'package:bloom/features/auth/data/models/auth_event.dart';
import 'package:bloom/features/auth/data/models/user_auth.dart';
import 'package:bloom/features/auth/data/repository/auth_repository.dart';

/// Stand-in for the Supabase-backed repository. Tests push auth events into
/// [events]; nothing here talks to Supabase.
class FakeAuthRepository implements AuthRepository {
  final StreamController<AuthEvent> events =
      StreamController<AuthEvent>.broadcast();

  Future<void> dispose() => events.close();

  @override
  Stream<AuthEvent> get authStateChanges => events.stream;

  @override
  Future<UserAuth?> getCurrentUser() async => null;

  @override
  Future<void> signOut() async {}

  @override
  Future<UserAuth> signUp({
    required String name,
    required String email,
    required String password,
  }) => throw UnimplementedError();

  @override
  Future<UserAuth> signIn({required String email, required String password}) =>
      throw UnimplementedError();

  @override
  Future<void> sendPasswordResetEmail({required String email}) =>
      throw UnimplementedError();

  @override
  Future<void> sendEmailConfirmation({required String email}) =>
      throw UnimplementedError();

  @override
  Future<void> signInWithGoogle() => throw UnimplementedError();

  @override
  Future<UserAuth> updatePassword({required String newPassword}) =>
      throw UnimplementedError();
}
