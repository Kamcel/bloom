import 'package:flutter/foundation.dart';

/// Converts technical failures into clear messages suitable for Bloom users.
///
/// Keep raw exceptions in debug logs only. Never display backend or framework
/// exception details directly to users.
abstract final class BloomErrorMessage {
  static const String unexpected =
      'Something went wrong. Please try again. If the problem continues, contact Bloom support.';

  static const String connection =
      'We couldn’t connect. Check your internet connection and try again.';

  static const String timedOut =
      'This is taking longer than expected. Please try again.';

  static const String loadFailed =
      'We couldn’t load your information right now. Please try again.';

  static const String saveFailed =
      'We couldn’t save your changes. Please try again.';

  static String from(Object? error, {String? fallback}) {
    if (error == null) return fallback ?? unexpected;

    return _map(
      error.toString(),
      error.runtimeType.toString(),
      fallback: fallback ?? unexpected,
    );
  }

  /// Use when an error has already been converted to a String and stored
  /// in a state object.
  ///
  /// Ordinary human-written messages are preserved. Technical messages are
  /// replaced with safe, user-facing language.
  static String fromMessage(String message, {String fallback = unexpected}) {
    final value = message.trim();
    if (value.isEmpty) return fallback;

    final mapped = _map(value, 'String', fallback: fallback);

    if (mapped != fallback) return mapped;

    if (_looksTechnical(value)) return fallback;

    return value;
  }

  static String _map(String raw, String type, {required String fallback}) {
    final value = raw.toLowerCase();
    final runtimeType = type.toLowerCase();
    final combined = '$runtimeType $value';

    // Authentication
    if (combined.contains('invalid login credentials') ||
        combined.contains('invalid credentials')) {
      return 'That email address or password doesn’t look right. Check your details and try again.';
    }

    if (combined.contains('email not confirmed') ||
        combined.contains('email_not_confirmed')) {
      return 'Please verify your email address before signing in.';
    }

    if (combined.contains('user already registered') ||
        combined.contains('user_already_exists') ||
        combined.contains('already registered')) {
      return 'An account with this email address already exists. Try signing in instead.';
    }

    if (combined.contains('password should be at least') ||
        combined.contains('weak_password') ||
        combined.contains('password is too weak')) {
      return 'Please choose a stronger password and try again.';
    }

    if (combined.contains('email rate limit') ||
        combined.contains('too many requests') ||
        combined.contains('over_email_send_rate_limit')) {
      return 'Too many attempts were made. Please wait a little before trying again.';
    }

    if (combined.contains('refresh token') ||
        combined.contains('jwt expired') ||
        combined.contains('session_not_found')) {
      return 'Your session has expired. Please sign in again.';
    }

    if (combined.contains('user not found') ||
        combined.contains('user_not_found')) {
      return 'We couldn’t find an account with those details. Check the email address and try again.';
    }

    // Connectivity and timeouts
    if (combined.contains('socketexception') ||
        combined.contains('clientexception') ||
        combined.contains('failed host lookup') ||
        combined.contains('network is unreachable') ||
        combined.contains('connection refused') ||
        combined.contains('connection reset') ||
        combined.contains('no address associated') ||
        combined.contains('network request failed') ||
        combined.contains('no internet')) {
      return connection;
    }

    if (combined.contains('timeoutexception') ||
        combined.contains('timed out') ||
        combined.contains('timeout')) {
      return timedOut;
    }

    // Permissions and access
    if (combined.contains('row-level security') ||
        combined.contains('rls') ||
        combined.contains('42501') ||
        combined.contains('permission denied') ||
        combined.contains('not authorized') ||
        combined.contains('unauthorized')) {
      return 'You don’t have permission to complete that action. Please sign in again or contact Bloom support.';
    }

    if (combined.contains('permissiondeniedexception') ||
        combined.contains('permission denied')) {
      return 'Bloom needs permission to complete this action. Check your device settings and try again.';
    }

    // Storage and uploads
    if (combined.contains('storageexception') ||
        combined.contains('upload failed') ||
        combined.contains('storage')) {
      return 'We couldn’t upload your file. Check your connection and try again.';
    }

    // Local files
    if (combined.contains('filesystemexception') ||
        combined.contains('filenotfoundexception') ||
        combined.contains('pathnotfound')) {
      return 'We couldn’t access that file. Please choose it again and retry.';
    }

    // Data and database
    if (combined.contains('postgresexception') ||
        combined.contains('postgrest') ||
        combined.contains('sqlexception') ||
        combined.contains('database') ||
        combined.contains('sqlstate')) {
      return loadFailed;
    }

    if (combined.contains('formatexception') ||
        combined.contains('json') ||
        combined.contains('typeerror') ||
        combined.contains('cast')) {
      return 'We couldn’t process that information. Please try again.';
    }

    // Device or platform failures
    if (combined.contains('platformexception') ||
        combined.contains('missingpluginexception')) {
      return 'This feature isn’t available right now. Please try again later.';
    }

    if (_looksTechnical(raw)) return fallback;

    return fallback;
  }

  static bool _looksTechnical(String value) {
    final text = value.toLowerCase();

    const indicators = [
      'exception',
      'stacktrace',
      'stack trace',
      'package:',
      'dart:',
      'sqlstate',
      'postgrest',
      'supabase',
      'socketexception',
      'timeoutexception',
      'platformexception',
      'filesystemexception',
      'flutter error',
      'failed assertion',
      'row-level security',
      'http status',
      'statuscode',
      'typeerror',
      'formatexception',
    ];

    return indicators.any(text.contains) ||
        RegExp(r'#\d+\s+.+\s+\(').hasMatch(value);
  }

  static void log(
    Object error,
    StackTrace stackTrace, {
    required String context,
  }) {
    if (!kDebugMode) return;

    debugPrint('[Bloom][$context] $error');
    debugPrintStack(stackTrace: stackTrace);
  }
}
