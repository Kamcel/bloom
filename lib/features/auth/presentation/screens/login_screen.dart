import 'package:bloom/core/router/auth_destination.dart';
import 'package:bloom/core/router/routes.dart';
import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/core/widgets/app_button.dart';
import 'package:bloom/features/auth/data/models/auth_state.dart';
import 'package:bloom/features/auth/presentation/providers/auth_controller.dart';
import 'package:bloom/features/auth/presentation/widgets/auth_textfield.dart';
import 'package:bloom/features/auth/presentation/widgets/logo_and_tagline.dart';
import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';
import 'package:sign_in_button/sign_in_button.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  bool _isEmailValid = false;
  bool _isPasswordVisible = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _onEmailChanged(String value) {
    setState(() {
      _isEmailValid =
          value.trim().isNotEmpty &&
          RegExp(r'^[\w.-]+@[\w.-]+\.[A-Za-z]{2,}$').hasMatch(value.trim());
    });
  }

  String? _validateEmail(String? value, AppLocalizations l10n) {
    if (value == null || value.trim().isEmpty) {
      return l10n.loginEmailRequired;
    }

    if (!RegExp(r'^[\w.-]+@[\w.-]+\.[A-Za-z]{2,}$').hasMatch(value.trim())) {
      return l10n.loginEmailInvalid;
    }

    return null;
  }

  String? _validatePassword(String? value, AppLocalizations l10n) {
    if (value == null || value.isEmpty) {
      return l10n.loginPasswordRequired;
    }

    return null;
  }

  Color _emailBorderColor(ColorScheme colors, {bool focused = false}) {
    if (_emailController.text.isEmpty) {
      return focused ? colors.primary : colors.outlineVariant;
    }

    return _isEmailValid ? Colors.green : colors.error;
  }

  Color _passwordBorderColor(ColorScheme colors, {bool focused = false}) {
    if (_passwordController.text.isEmpty) {
      return focused ? colors.primary : colors.outlineVariant;
    }

    return colors.primary;
  }

  OutlineInputBorder _border(Color color) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppRadius.feature),
      borderSide: BorderSide(color: color, width: 2),
    );
  }

  Future<void> _navigateAfterLogin() async {
    try {
      final destination = await resolveAuthenticatedDestination(ref);

      if (!mounted) return;

      TextInput.finishAutofillContext(shouldSave: true);
      context.go(destination);
    } catch (error, stackTrace) {
      debugPrint('[Bloom][Login navigation] $error');
      debugPrintStack(stackTrace: stackTrace);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'We could not load your saved setup. Please check your connection and try again.',
          ),
        ),
      );
    }
  }

  Future<void> _onLoginPressed() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    await ref
        .read(authControllerProvider.notifier)
        .signIn(
          email: _emailController.text.trim(),
          password: _passwordController.text,
        );
  }

  Future<void> _onGoogleLoginPressed() async {
    await ref.read(authControllerProvider.notifier).signInWithGoogle();
  }

  void _onForgotPasswordPressed() {
    context.push(Routes.forgotPasswordScreen);
  }

  void _onSignUpNavigationPressed() {
    context.go(Routes.signUpScreen);
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context)!;

    ref.listen<AuthState>(authControllerProvider, (previous, next) {
      next.maybeWhen(
        authenticated: (user) {
          if (!mounted) return;
          _navigateAfterLogin();
        },
        emailVerificationPending: (message) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(message)));
        },
        authError: (message) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(message), backgroundColor: colors.error),
          );
        },
        orElse: () {},
      );
    });

    final authState = ref.watch(authControllerProvider);

    final isLoading = authState.maybeWhen(
      authLoading: () => true,
      orElse: () => false,
    );

    return Scaffold(
      backgroundColor: colors.surface,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              vertical: AppSpacing.breathing * 2,
              horizontal: AppSpacing.standard,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                LogoAndTagline(
                  logoUrl: 'assets/images/bloom_logo.svg',
                  tagline: l10n.loginWelcomeTagline,
                ),
                const SizedBox(height: AppSpacing.breathing),
                AutofillGroup(
                  child: Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        AuthTextfield(
                          controller: _emailController,
                          validator: (value) => _validateEmail(value, l10n),
                          onChanged: _onEmailChanged,
                          keyboardType: TextInputType.emailAddress,
                          textInputAction: TextInputAction.next,
                          autofillHints: const [
                            AutofillHints.username,
                            AutofillHints.email,
                          ],
                          inputDecoration: InputDecoration(
                            labelText: l10n.loginEmailLabel,
                            hintText: l10n.loginEmailHint,
                            prefixIcon: PhosphorIcon(
                              PhosphorIcons.envelope,
                              color: colors.primary,
                            ),
                            filled: true,
                            fillColor: colors.surface,
                            enabledBorder: _border(_emailBorderColor(colors)),
                            focusedBorder: _border(
                              _emailBorderColor(colors, focused: true),
                            ),
                            errorBorder: _border(colors.error),
                            focusedErrorBorder: _border(colors.error),
                          ),
                        ),
                        Gap.vMin,
                        AuthTextfield(
                          controller: _passwordController,
                          validator: (value) => _validatePassword(value, l10n),
                          obscureText: !_isPasswordVisible,
                          textInputAction: TextInputAction.done,
                          autofillHints: const [AutofillHints.password],
                          inputDecoration: InputDecoration(
                            labelText: l10n.loginPasswordLabel,
                            hintText: l10n.loginPasswordHint,
                            prefixIcon: PhosphorIcon(
                              PhosphorIcons.lock,
                              color: colors.primary,
                            ),
                            filled: true,
                            fillColor: colors.surface,
                            suffixIcon: GestureDetector(
                              onTap: () {
                                setState(() {
                                  _isPasswordVisible = !_isPasswordVisible;
                                });
                              },
                              child: PhosphorIcon(
                                _isPasswordVisible
                                    ? PhosphorIcons.eyeSlash
                                    : PhosphorIcons.eye,
                              ),
                            ),
                            enabledBorder: _border(
                              _passwordBorderColor(colors),
                            ),
                            focusedBorder: _border(
                              _passwordBorderColor(colors, focused: true),
                            ),
                            errorBorder: _border(colors.error),
                            focusedErrorBorder: _border(colors.error),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: isLoading ? null : _onForgotPasswordPressed,
                    child: Text(
                      l10n.loginForgotPassword,
                      style: textTheme.bodyMedium?.copyWith(
                        color: colors.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                Gap.vMin,
                AppButton(
                  label: l10n.loginButton,
                  isLoading: isLoading,
                  isEnabled: !isLoading,
                  onPressed: _onLoginPressed,
                ),
                Gap.vMin,
                SizedBox(
                  width: double.infinity,
                  height: AppSize.buttonLarge,
                  child: SignInButton(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(999),
                    ),
                    Buttons.google,
                    onPressed: _onGoogleLoginPressed,
                  ),
                ),
                Gap.vGroup,
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(l10n.loginNoAccount, style: textTheme.bodyMedium),
                    GestureDetector(
                      onTap: isLoading ? null : _onSignUpNavigationPressed,
                      child: Text(
                        l10n.loginSignUp,
                        style: textTheme.bodyMedium?.copyWith(
                          color: colors.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
