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
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';
import 'package:sign_in_button/sign_in_button.dart';

class SignUpScreen extends ConsumerStatefulWidget {
  const SignUpScreen({super.key});

  @override
  ConsumerState<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends ConsumerState<SignUpScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  final _formKey = GlobalKey<FormState>();

  bool _isChecked = false;
  bool _isEmailValid = false;
  bool _isPasswordValid = false;
  bool _isConfirmPasswordValid = false;

  bool _hasMinLength = false;
  bool _hasUpperCase = false;
  bool _hasLowerCase = false;
  bool _hasNumber = false;
  bool _hasSpecialChar = false;
  bool _showPasswordRules = false;

  bool _isPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  String? _validateName(String? value, AppLocalizations l10n) {
    if (value == null || value.trim().isEmpty) {
      return l10n.signUpNameRequired;
    }
    return null;
  }

  Future<void> _navigateAfterSignUp() async {
    try {
      final destination = await resolveAuthenticatedDestination(ref);

      if (!mounted) return;

      context.go(destination);
    } catch (error, stackTrace) {
      debugPrint('[Bloom][Sign-up navigation] $error');
      debugPrintStack(stackTrace: stackTrace);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Your account is ready, but we could not load your setup. Please try again.',
          ),
        ),
      );
    }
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
      return l10n.signUpEmailRequired;
    }

    if (!RegExp(r'^[\w.-]+@[\w.-]+\.[A-Za-z]{2,}$').hasMatch(value.trim())) {
      return l10n.signUpEmailInvalid;
    }

    return null;
  }

  void _onPasswordChanged(String value) {
    setState(() {
      _hasMinLength = value.length >= 8;
      _hasUpperCase = RegExp(r'[A-Z]').hasMatch(value);
      _hasLowerCase = RegExp(r'[a-z]').hasMatch(value);
      _hasNumber = RegExp(r'[0-9]').hasMatch(value);
      _hasSpecialChar = RegExp(r'[!@#$`%^&*()?]').hasMatch(value);

      _isPasswordValid =
          _hasMinLength &&
          _hasUpperCase &&
          _hasLowerCase &&
          _hasNumber &&
          _hasSpecialChar;

      _showPasswordRules = value.isNotEmpty;

      _isConfirmPasswordValid =
          _confirmPasswordController.text.isNotEmpty &&
          _confirmPasswordController.text == value;
    });
  }

  String? _validatePassword(String? value, AppLocalizations l10n) {
    if (value == null || value.isEmpty) {
      return l10n.signUpPasswordRequired;
    }
    if (value.length < 8) {
      return l10n.signUpPasswordMinLength;
    }
    if (!RegExp(r'[A-Z]').hasMatch(value)) {
      return l10n.signUpPasswordUppercase;
    }
    if (!RegExp(r'[a-z]').hasMatch(value)) {
      return l10n.signUpPasswordLowercase;
    }
    if (!RegExp(r'[0-9]').hasMatch(value)) {
      return l10n.signUpPasswordNumber;
    }
    if (!RegExp(r'[!@#`$%^&*()?]').hasMatch(value)) {
      return l10n.signUpPasswordSpecial;
    }
    return null;
  }

  void _onConfirmPasswordChanged(String value) {
    setState(() {
      _isConfirmPasswordValid =
          value.isNotEmpty && value == _passwordController.text;
    });
  }

  String? _validateConfirmPassword(String? value, AppLocalizations l10n) {
    if (value == null || value.isEmpty) {
      return l10n.signUpConfirmPasswordRequired;
    }
    if (value != _passwordController.text) {
      return l10n.signUpPasswordsDoNotMatch;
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
    return _isPasswordValid ? Colors.green : colors.error;
  }

  Color _confirmPasswordBorderColor(
    ColorScheme colors, {
    bool focused = false,
  }) {
    if (_confirmPasswordController.text.isEmpty) {
      return focused ? colors.primary : colors.outlineVariant;
    }
    return _isConfirmPasswordValid ? Colors.green : colors.error;
  }

  Future<void> _onSignUpPressed(AppLocalizations l10n) async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    if (!_isChecked) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(l10n.signUpTermsRequired)));
      return;
    }

    await ref
        .read(authControllerProvider.notifier)
        .signUp(
          name: _nameController.text.trim(),
          email: _emailController.text.trim(),
          password: _passwordController.text,
        );
  }

  Future<void> _onGoogleSignInPressed() async {
    await ref.read(authControllerProvider.notifier).signInWithGoogle();
  }

  void _onLoginNavigationPressed() {
    context.go(Routes.loginScreen);
  }

  OutlineInputBorder _border(Color color) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppRadius.feature),
      borderSide: BorderSide(color: color, width: 2),
    );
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
          _navigateAfterSignUp();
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
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                LogoAndTagline(
                  logoUrl: 'assets/images/bloom_logo.svg',
                  tagline: l10n.signUpTagline,
                ),
                const SizedBox(height: AppSpacing.breathing),
                AutofillGroup(
                  child: Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        AuthTextfield(
                          controller: _nameController,
                          validator: (value) => _validateName(value, l10n),
                          keyboardType: TextInputType.name,
                          textInputAction: TextInputAction.next,
                          autofillHints: const [AutofillHints.name],
                          inputDecoration: InputDecoration(
                            labelText: l10n.signUpFirstName,
                            hintText: l10n.signUpFirstNameHint,
                            prefixIcon: PhosphorIcon(
                              PhosphorIcons.user,
                              color: colors.primary,
                            ),
                            filled: true,
                            fillColor: colors.surface,
                            enabledBorder: _border(colors.outlineVariant),
                            focusedBorder: _border(colors.primary),
                            errorBorder: _border(colors.error),
                            focusedErrorBorder: _border(colors.error),
                          ),
                        ),
                        Gap.vMin,
                        AuthTextfield(
                          controller: _emailController,
                          validator: (value) => _validateEmail(value, l10n),
                          onChanged: _onEmailChanged,
                          keyboardType: TextInputType.emailAddress,
                          textInputAction: TextInputAction.next,
                          autofillHints: const [
                            AutofillHints.email,
                            AutofillHints.username,
                          ],
                          inputDecoration: InputDecoration(
                            labelText: l10n.signUpEmailLabel,
                            hintText: l10n.signUpEmailHint,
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
                          onChanged: _onPasswordChanged,
                          obscureText: !_isPasswordVisible,
                          textInputAction: TextInputAction.next,
                          autofillHints: const [AutofillHints.newPassword],
                          inputDecoration: InputDecoration(
                            labelText: l10n.signUpPasswordLabel,
                            hintText: l10n.signUpPasswordHint,
                            prefixIcon: PhosphorIcon(
                              PhosphorIcons.lock,
                              color: colors.primary,
                            ),
                            filled: true,
                            fillColor: colors.surface,
                            suffixIcon: GestureDetector(
                              onTap: () => setState(() {
                                _isPasswordVisible = !_isPasswordVisible;
                              }),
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
                        if (_showPasswordRules) ...[
                          const SizedBox(height: AppSpacing.standard),
                          _buildPasswordRule(
                            l10n.signUpRuleMinLength,
                            _hasMinLength,
                          ),
                          _buildPasswordRule(
                            l10n.signUpRuleUppercase,
                            _hasUpperCase,
                          ),
                          _buildPasswordRule(
                            l10n.signUpRuleLowercase,
                            _hasLowerCase,
                          ),
                          _buildPasswordRule(l10n.signUpRuleNumber, _hasNumber),
                          _buildPasswordRule(
                            l10n.signUpRuleSpecial,
                            _hasSpecialChar,
                          ),
                        ],
                        Gap.vMin,
                        AuthTextfield(
                          controller: _confirmPasswordController,
                          validator: (value) =>
                              _validateConfirmPassword(value, l10n),
                          onChanged: _onConfirmPasswordChanged,
                          obscureText: !_isConfirmPasswordVisible,
                          textInputAction: TextInputAction.done,
                          autofillHints: const [AutofillHints.newPassword],
                          inputDecoration: InputDecoration(
                            labelText: l10n.signUpConfirmPassword,
                            hintText: l10n.signUpConfirmPassword,
                            prefixIcon: PhosphorIcon(
                              PhosphorIcons.lock,
                              color: colors.primary,
                            ),
                            filled: true,
                            fillColor: colors.surface,
                            suffixIcon: GestureDetector(
                              onTap: () => setState(() {
                                _isConfirmPasswordVisible =
                                    !_isConfirmPasswordVisible;
                              }),
                              child: PhosphorIcon(
                                _isConfirmPasswordVisible
                                    ? PhosphorIcons.eyeSlash
                                    : PhosphorIcons.eye,
                              ),
                            ),
                            enabledBorder: _border(
                              _confirmPasswordBorderColor(colors),
                            ),
                            focusedBorder: _border(
                              _confirmPasswordBorderColor(
                                colors,
                                focused: true,
                              ),
                            ),
                            errorBorder: _border(colors.error),
                            focusedErrorBorder: _border(colors.error),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                CheckboxListTile(
                  controlAffinity: ListTileControlAffinity.leading,
                  title: Text(l10n.signUpTermsAgreement),
                  value: _isChecked,
                  onChanged: (value) {
                    setState(() {
                      _isChecked = value ?? false;
                    });
                  },
                ),
                Gap.vBreathing,
                AppButton(
                  label: l10n.signUpButton,
                  isLoading: isLoading,
                  isEnabled: !isLoading,
                  onPressed: () => _onSignUpPressed(l10n),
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
                    onPressed: _onGoogleSignInPressed,
                  ),
                ),
                const SizedBox(height: AppSpacing.standard),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      l10n.signUpAlreadyHaveAccount,
                      style: textTheme.bodyMedium,
                    ),
                    GestureDetector(
                      onTap: isLoading ? null : _onLoginNavigationPressed,
                      child: Text(
                        l10n.signUpLogin,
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

Widget _buildPasswordRule(String label, bool isSatisfied) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 4),
    child: Row(
      children: [
        Icon(
          isSatisfied ? Icons.check_circle : Icons.circle_outlined,
          color: isSatisfied ? Colors.green : Colors.grey,
          size: 16,
        ),
        const SizedBox(width: 8),
        Text(
          label,
          style: TextStyle(
            color: isSatisfied ? Colors.green : Colors.grey,
            fontSize: 12,
          ),
        ),
      ],
    ),
  );
}
