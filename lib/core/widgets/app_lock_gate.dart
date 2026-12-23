import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:bloom/l10n/app_localizations.dart';

import 'dart:async';

import 'package:bloom/core/database/providers/database_provider.dart';
import 'package:bloom/core/services/app_lock_service.dart';
import 'package:bloom/core/services/app_security_state.dart';
import 'package:bloom/core/services/biometric_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AppLockGate extends ConsumerStatefulWidget {
  const AppLockGate({super.key, required this.child});

  final Widget child;

  @override
  ConsumerState<AppLockGate> createState() => _AppLockGateState();
}

class _AppLockGateState extends ConsumerState<AppLockGate>
    with WidgetsBindingObserver {
  final _pinController = TextEditingController();
  final _security = AppSecurityState.instance;

  bool _isLoading = true;
  bool _isLocked = false;
  bool _isVerifying = false;
  bool _lockOnResume = false;
  bool _biometricAttemptInProgress = false;
  String? _errorMessage;
  bool _confirmingReset = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _security.appLockEnabled.addListener(_onSecurityChanged);
    _security.biometricEnabled.addListener(_onSecurityChanged);
    unawaited(_loadSecuritySettings());
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _security.appLockEnabled.removeListener(_onSecurityChanged);
    _security.biometricEnabled.removeListener(_onSecurityChanged);
    _pinController.dispose();
    super.dispose();
  }

  void _onSecurityChanged() {
    if (!mounted) return;

    final enabled = _security.appLockEnabled.value;

    setState(() {
      if (!enabled) {
        _isLocked = false;
        _lockOnResume = false;
        _errorMessage = null;
        _pinController.clear();
      }
    });
  }

  Future<void> _loadSecuritySettings() async {
    var lockRequested = false;

    try {
      final settings = await ref
          .read(appDatabaseProvider)
          .settingsDao
          .getSettings();

      final enabled = settings?.appLockEnabled ?? false;
      lockRequested = enabled;
      final biometric = settings?.biometricEnabled ?? false;

      // No lock means no need to read secure storage for a saved PIN.
      if (!enabled) {
        _security.update(appLock: false, biometric: false);

        if (!mounted) return;

        setState(() {
          _isLocked = false;
          _isLoading = false;
        });
        return;
      }

      // Only check secure storage when the user has enabled app lock.
      final hasPin = await AppLockService.instance.hasPin;

      _security.update(appLock: hasPin, biometric: hasPin && biometric);

      if (!mounted) return;

      setState(() {
        _isLocked = hasPin;
        _isLoading = false;
      });

      if (hasPin && biometric) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted && _isLocked) {
            unawaited(_tryBiometric());
          }
        });
      }
    } catch (error, stackTrace) {
      debugPrint('[Bloom][AppLock] $error');
      debugPrintStack(stackTrace: stackTrace);

      if (!mounted) return;

      // Fail closed if the lock state cannot be read. Do not expose
      // potentially protected content after a settings read failure.
      setState(() {
        // Stays locked if the lock is on but the PIN could not be read.
        _isLocked = lockRequested || _security.appLockEnabled.value;
        _isLoading = false;
      });
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.hidden) {
      if (_security.appLockEnabled.value) {
        _lockOnResume = true;

        if (mounted) {
          setState(() {
            _isLocked = true;
            _errorMessage = null;
            _pinController.clear();
          });
        }
      }
      return;
    }

    if (state == AppLifecycleState.resumed) {
      if (_lockOnResume && _security.appLockEnabled.value) {
        setState(() {
          _isLocked = true;
          _errorMessage = null;
          _pinController.clear();
        });

        _lockOnResume = false;

        if (_security.biometricEnabled.value) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted && _isLocked) {
              unawaited(_tryBiometric());
            }
          });
        }
      }
    }
  }

  Future<void> _verifyPin() async {
    if (_isVerifying) return;

    final pin = _pinController.text.trim();

    if (!RegExp(r'^\d{6}$').hasMatch(pin)) {
      setState(
        () => _errorMessage = AppLocalizations.of(context)!.lockEnterPin,
      );
      return;
    }

    setState(() {
      _isVerifying = true;
      _errorMessage = null;
    });

    try {
      final valid = await AppLockService.instance.verifyPin(pin);

      if (!mounted) return;

      if (valid) {
        setState(() {
          _isLocked = false;
          _lockOnResume = false;
          _pinController.clear();
          _errorMessage = null;
        });
      } else {
        setState(() {
          _errorMessage = AppLocalizations.of(context)!.lockWrongPin;
          _pinController.clear();
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          _errorMessage = AppLocalizations.of(context)!.lockVerifyFailed;
          _pinController.clear();
        });
      }
    } finally {
      if (mounted) setState(() => _isVerifying = false);
    }
  }

  /// Signs out and removes the PIN. Signing in again proves who this is, and
  /// the account's data stays on the phone.
  Future<void> _resetPin() async {
    final l10n = AppLocalizations.of(context)!;
    final auth = Supabase.instance.client.auth;
    final userId = auth.currentUser?.id;

    setState(() => _isVerifying = true);

    try {
      try {
        await auth.signOut();
      } catch (_) {
        // The local session is cleared even when the server is unreachable.
      }

      if (auth.currentUser != null) throw StateError('Still signed in.');

      await AppLockService.instance.removePin(userId: userId);
      _security.update(appLock: false, biometric: false);
      if (mounted) setState(() => _confirmingReset = false);
    } catch (_) {
      if (mounted) setState(() => _errorMessage = l10n.lockResetFailed);
    } finally {
      if (mounted) setState(() => _isVerifying = false);
    }
  }

  Future<void> _tryBiometric() async {
    if (_biometricAttemptInProgress ||
        !_isLocked ||
        !_security.biometricEnabled.value) {
      return;
    }

    _biometricAttemptInProgress = true;

    try {
      final available = await BiometricService.instance.isAvailable;
      if (!available || !mounted || !_isLocked) return;

      final authenticated = await BiometricService.instance.authenticate();

      if (authenticated && mounted) {
        setState(() {
          _isLocked = false;
          _lockOnResume = false;
          _pinController.clear();
          _errorMessage = null;
        });
      }
    } finally {
      _biometricAttemptInProgress = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    if (_isLoading) {
      return Center(
        child: SizedBox(
          height: 200,
          width: 200,
          child: Image(
            image: AssetImage('assets/images/bloom_logo.png'),
            fit: BoxFit.contain,
          ),
        ),
      );
    }

    return Stack(
      fit: StackFit.expand,
      children: [
        // Hidden from focus and screen readers while locked.
        ExcludeSemantics(
          excluding: _isLocked,
          child: ExcludeFocus(excluding: _isLocked, child: widget.child),
        ),
        if (_isLocked)
          // This sits above the app's Navigator, so it needs its own to give
          // the PIN field the Overlay it requires.
          HeroControllerScope.none(
            child: Navigator(
              onDidRemovePage: (_) {},
              pages: [
                MaterialPage<void>(
                  child: Material(
                    color: colors.surface,
                    child: SafeArea(
                      child: Center(
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.all(28),
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 380),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  width: 76,
                                  height: 76,
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFF1EAF7),
                                    borderRadius: BorderRadius.circular(24),
                                  ),
                                  child: const Icon(
                                    Icons.lock_outline_rounded,
                                    size: 36,
                                    color: Color(0xFF806B9B),
                                  ),
                                ),
                                const SizedBox(height: 24),
                                Text(
                                  AppLocalizations.of(context)!.lockWelcomeBack,
                                  style: TextStyle(
                                    fontSize: 25,
                                    fontWeight: FontWeight.w700,
                                    color: colors.primary,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  AppLocalizations.of(context)!.lockSubtitle,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontSize: 15,
                                    color: Color(0xFF91858C),
                                  ),
                                ),
                                const SizedBox(height: 28),
                                TextField(
                                  controller: _pinController,
                                  autofocus: true,
                                  obscureText: true,
                                  keyboardType: TextInputType.number,
                                  textAlign: TextAlign.center,
                                  maxLength: 6,
                                  inputFormatters: [
                                    FilteringTextInputFormatter.digitsOnly,
                                    LengthLimitingTextInputFormatter(6),
                                  ],
                                  decoration: InputDecoration(
                                    counterText: '',
                                    hintText: '••••••',
                                    errorText: _errorMessage,
                                    filled: true,
                                    fillColor: colors.primaryContainer,
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(16),
                                      borderSide: const BorderSide(
                                        color: Color(0xFFE8DFE8),
                                      ),
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(16),
                                      borderSide: const BorderSide(
                                        color: Color(0xFFE8DFE8),
                                      ),
                                    ),
                                  ),
                                  onSubmitted: (_) => _verifyPin(),
                                ),
                                const SizedBox(height: 16),
                                SizedBox(
                                  width: double.infinity,
                                  height: 52,
                                  child: FilledButton(
                                    onPressed: _isVerifying ? null : _verifyPin,
                                    style: FilledButton.styleFrom(
                                      backgroundColor: const Color(0xFF806B9B),
                                      foregroundColor: Colors.white,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                    ),
                                    child: _isVerifying
                                        ? const SizedBox(
                                            width: 20,
                                            height: 20,
                                            child: CircularProgressIndicator(
                                              strokeWidth: 2,
                                              color: Colors.white,
                                            ),
                                          )
                                        : Text(
                                            AppLocalizations.of(context)!
                                                .lockUnlock,
                                          ),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                if (_confirmingReset) ...[
                                  Text(
                                    AppLocalizations.of(context)!
                                        .lockResetMessage,
                                    textAlign: TextAlign.center,
                                  ),
                                  TextButton(
                                    onPressed: _isVerifying ? null : _resetPin,
                                    child: Text(
                                      AppLocalizations.of(context)!
                                          .lockResetConfirm,
                                    ),
                                  ),
                                  TextButton(
                                    onPressed: () => setState(
                                      () => _confirmingReset = false,
                                    ),
                                    child: Text(
                                      AppLocalizations.of(context)!
                                          .commonCancel,
                                    ),
                                  ),
                                ] else
                                  TextButton(
                                    onPressed: () =>
                                        setState(() => _confirmingReset = true),
                                    child: Text(
                                      AppLocalizations.of(context)!
                                          .lockForgotPin,
                                    ),
                                  ),
                                if (_security.biometricEnabled.value) ...[
                                  const SizedBox(height: 16),
                                  TextButton.icon(
                                    onPressed: _tryBiometric,
                                    icon: const Icon(Icons.fingerprint_rounded),
                                    label: Text(
                                      AppLocalizations.of(context)!
                                          .lockBiometrics,
                                    ),
                                    style: TextButton.styleFrom(
                                      foregroundColor: const Color(0xFF806B9B),
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
