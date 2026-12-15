import 'package:bloom/core/errors/bloom_error_message.dart';
import 'package:bloom/features/auth/data/models/auth_state.dart';
import 'package:bloom/features/auth/data/repository/auth_repository.dart';
import 'package:bloom/features/auth/presentation/providers/auth_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart' as supabase;

part 'auth_controller.g.dart';

@riverpod
class AuthController extends _$AuthController {
  AuthRepository get _repo => ref.read(authRepositoryProvider);

  @override
  AuthState build() {
    ref.listen(authStateChangesProvider, (previous, next) {
      next.when(
        data: (authEvent) {
          final user = authEvent.user;

          if (authEvent.event == supabase.AuthChangeEvent.passwordRecovery) {
            if (user != null) {
              state = AuthState.passwordRecovery(user: user);
            } else {
              state = const AuthState.authError(
                'Your password recovery session is unavailable. Please request a new reset link.',
              );
            }
            return;
          }

          if (user == null) {
            state = const AuthState.unauthenticated();
          } else if (user.emailVerifiedAt == null) {
            state = const AuthState.emailVerificationPending(
              message: 'Please verify your email address.',
            );
          } else {
            state = AuthState.authenticated(user: user);
          }
        },
        loading: () {
          state = const AuthState.authLoading();
        },
        error: (error, stackTrace) {
          BloomErrorMessage.log(
            error,
            stackTrace,
            context: 'Auth state stream',
          );
          state = AuthState.authError(BloomErrorMessage.from(error));
        },
      );
    });

    return const AuthState.authInitial();
  }

  Future<void> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    state = const AuthState.authLoading();

    try {
      await _repo.signUp(name: name, email: email, password: password);

      state = const AuthState.emailVerificationPending(
        message: 'Please check your email to verify your account.',
      );
    } catch (error, stackTrace) {
      BloomErrorMessage.log(error, stackTrace, context: 'Sign up');
      state = AuthState.authError(BloomErrorMessage.from(error));
    }
  }

  Future<void> signIn({required String email, required String password}) async {
    state = const AuthState.authLoading();

    try {
      final user = await _repo.signIn(email: email, password: password);

      if (user.emailVerifiedAt == null) {
        await _repo.signOut();

        state = const AuthState.emailVerificationPending(
          message: 'Please verify your email before accessing Bloom.',
        );
      } else {
        state = AuthState.authenticated(user: user);
      }
    } catch (error, stackTrace) {
      BloomErrorMessage.log(error, stackTrace, context: 'Sign in');
      state = AuthState.authError(BloomErrorMessage.from(error));
    }
  }

  Future<void> signOut() async {
    state = const AuthState.authLoading();

    try {
      await _repo.signOut();
      state = const AuthState.unauthenticated();
    } catch (error, stackTrace) {
      BloomErrorMessage.log(error, stackTrace, context: 'Sign out');
      state = AuthState.authError(BloomErrorMessage.from(error));
    }
  }

  Future<void> sendPasswordResetEmail({required String email}) async {
    state = const AuthState.authLoading();

    try {
      await _repo.sendPasswordResetEmail(email: email);
      state = AuthState.passwordResetEmailSent(email: email);
    } catch (error, stackTrace) {
      BloomErrorMessage.log(error, stackTrace, context: 'Password reset email');
      state = AuthState.authError(BloomErrorMessage.from(error));
    }
  }

  Future<void> resendConfirmationEmail({required String email}) async {
    state = const AuthState.authLoading();

    try {
      await _repo.sendEmailConfirmation(email: email);

      state = const AuthState.emailVerificationPending(
        message: 'A new confirmation email has been sent.',
      );
    } catch (error, stackTrace) {
      BloomErrorMessage.log(
        error,
        stackTrace,
        context: 'Resend confirmation email',
      );
      state = AuthState.authError(BloomErrorMessage.from(error));
    }
  }

  Future<void> updatePassword({required String newPassword}) async {
    state = const AuthState.authLoading();

    try {
      final user = await _repo.updatePassword(newPassword: newPassword);

      state = AuthState.authenticated(user: user);
    } catch (error, stackTrace) {
      BloomErrorMessage.log(error, stackTrace, context: 'Update password');
      state = AuthState.authError(BloomErrorMessage.from(error));
    }
  }

  Future<void> signInWithGoogle() async {
    state = const AuthState.authLoading();

    try {
      await _repo.signInWithGoogle();
    } catch (error, stackTrace) {
      BloomErrorMessage.log(error, stackTrace, context: 'Google sign in');
      state = AuthState.authError(BloomErrorMessage.from(error));
    }
  }
}
