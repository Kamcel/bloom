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

class CreateNewPasswordScreen extends ConsumerStatefulWidget {
  const CreateNewPasswordScreen({super.key});

  @override
  ConsumerState<CreateNewPasswordScreen> createState() =>
      _CreateNewPasswordScreenState();
}

class _CreateNewPasswordScreenState
    extends ConsumerState<CreateNewPasswordScreen> {
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  final _formKey = GlobalKey<FormState>();

  bool _isPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;

  bool _hasMinLength = false;
  bool _hasUpperCase = false;
  bool _hasLowerCase = false;
  bool _hasNumber = false;
  bool _hasSpecialChar = false;

  bool _isPasswordValid = false;
  bool _isConfirmPasswordValid = false;
  bool _showPasswordRules = false;

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _onPasswordChanged(String value) {
    setState(() {
      _hasMinLength = value.length >= 8;
      _hasUpperCase = RegExp(r'[A-Z]').hasMatch(value);
      _hasLowerCase = RegExp(r'[a-z]').hasMatch(value);
      _hasNumber = RegExp(r'[0-9]').hasMatch(value);
      _hasSpecialChar = RegExp(r'[!@#$%^&*()?]').hasMatch(value);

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
      return l10n.newPasswordRequired;
    }
    if (value.length < 8) {
      return l10n.newPasswordMinLength;
    }
    if (!RegExp(r'[A-Z]').hasMatch(value)) {
      return l10n.newPasswordUppercase;
    }
    if (!RegExp(r'[a-z]').hasMatch(value)) {
      return l10n.newPasswordLowercase;
    }
    if (!RegExp(r'[0-9]').hasMatch(value)) {
      return l10n.newPasswordNumber;
    }
    if (!RegExp(r'[!@#$%^&*()?]').hasMatch(value)) {
      return l10n.newPasswordSpecial;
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
      return l10n.newPasswordConfirmRequired;
    }
    if (value != _passwordController.text) {
      return l10n.newPasswordMismatch;
    }
    return null;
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

  OutlineInputBorder _border(Color color) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppRadius.feature),
      borderSide: BorderSide(color: color, width: 2),
    );
  }

  Future<void> _onUpdatePasswordPressed(AppLocalizations l10n) async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    await ref
        .read(authControllerProvider.notifier)
        .updatePassword(newPassword: _passwordController.text);

    if (!mounted) return;

    final isAuthenticated = ref
        .read(authControllerProvider)
        .maybeWhen(authenticated: (_) => true, orElse: () => false);

    if (isAuthenticated) {
      // The reset link signed the user in. End that session so they log in
      // with the new password instead of arriving at login already signed in.
      await ref.read(authControllerProvider.notifier).signOut();

      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.newPasswordUpdatedMessage)));

      context.go(Routes.loginScreen);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context)!;

    ref.listen<AuthState>(authControllerProvider, (previous, next) {
      next.maybeWhen(
        authError: (message) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(message)));
        },
        orElse: () {},
      );
    });

    final isUpdating = ref
        .watch(authControllerProvider)
        .maybeWhen(authLoading: () => true, orElse: () => false);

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
                  tagline: l10n.authSharedTagline,
                ),
                const SizedBox(height: AppSpacing.breathing),
                Text(
                  l10n.newPasswordTitle,
                  style: textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Gap.vMin,
                Text(
                  l10n.newPasswordDescription,
                  style: textTheme.bodyMedium?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
                Gap.vBreathing,
                AutofillGroup(
                  child: Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        AuthTextfield(
                          controller: _passwordController,
                          validator: (value) => _validatePassword(value, l10n),
                          onChanged: _onPasswordChanged,
                          obscureText: !_isPasswordVisible,
                          textInputAction: TextInputAction.next,
                          autofillHints: const [AutofillHints.newPassword],
                          inputDecoration: InputDecoration(
                            labelText: l10n.newPasswordLabel,
                            hintText: l10n.newPasswordLabel,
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
                            l10n.newPasswordRuleMinLength,
                            _hasMinLength,
                          ),
                          _buildPasswordRule(
                            l10n.newPasswordRuleUppercase,
                            _hasUpperCase,
                          ),
                          _buildPasswordRule(
                            l10n.newPasswordRuleLowercase,
                            _hasLowerCase,
                          ),
                          _buildPasswordRule(
                            l10n.newPasswordRuleNumber,
                            _hasNumber,
                          ),
                          _buildPasswordRule(
                            l10n.newPasswordRuleSpecial,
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
                            labelText: l10n.newPasswordConfirmLabel,
                            hintText: l10n.newPasswordConfirmLabel,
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
                Gap.vBreathing,
                AppButton(
                  label: l10n.newPasswordUpdateButton,
                  isLoading: isUpdating,
                  isEnabled: !isUpdating,
                  onPressed: () => _onUpdatePasswordPressed(l10n),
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
