import 'package:bloom/core/database/providers/database_provider.dart';
import 'package:bloom/core/services/app_lock_service.dart';
import 'package:bloom/core/services/app_security_state.dart';
import 'package:bloom/core/services/biometric_service.dart';
import 'package:bloom/core/services/local_reminder_service.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/core/widgets/custom_app_bar.dart';
import 'package:bloom/features/tools/phr/presentation/widgets/phr_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

class RemindersSecurityScreen extends ConsumerStatefulWidget {
  const RemindersSecurityScreen({super.key});

  @override
  ConsumerState<RemindersSecurityScreen> createState() =>
      _RemindersSecurityScreenState();
}

class _RemindersSecurityScreenState
    extends ConsumerState<RemindersSecurityScreen> {
  bool _isLoading = true;
  bool _isSaving = false;

  bool _moodEnabled = false;
  int _moodHour = 20;
  int _moodMinute = 0;

  bool _weeklyEnabled = false;
  int _weeklyWeekday = DateTime.monday;
  int _weeklyHour = 10;
  int _weeklyMinute = 0;

  bool _hideNotificationDetails = true;
  bool _appLockEnabled = false;
  bool _biometricEnabled = false;
  bool _biometricAvailable = false;

  static const List<String> _weekdays = [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday',
  ];

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    try {
      final settings = await ref
          .read(appDatabaseProvider)
          .settingsDao
          .getSettings();
      final hasPin = await AppLockService.instance.hasPin;
      final biometricAvailable = await BiometricService.instance.isAvailable;

      if (!mounted) return;

      final appLock = (settings?.appLockEnabled ?? false) && hasPin;
      final biometric =
          appLock &&
          biometricAvailable &&
          (settings?.biometricEnabled ?? false);

      setState(() {
        _moodEnabled = settings?.moodReminderEnabled ?? false;
        _moodHour = settings?.moodReminderHour ?? 20;
        _moodMinute = settings?.moodReminderMinute ?? 0;

        _weeklyEnabled = settings?.weeklyReminderEnabled ?? false;
        _weeklyWeekday = settings?.weeklyReminderWeekday ?? DateTime.monday;
        _weeklyHour = settings?.weeklyReminderHour ?? 10;
        _weeklyMinute = settings?.weeklyReminderMinute ?? 0;

        _hideNotificationDetails = settings?.hideNotificationDetails ?? true;
        _appLockEnabled = appLock;
        _biometricEnabled = biometric;
        _biometricAvailable = biometricAvailable;
        _isLoading = false;
      });

      AppSecurityState.instance.update(appLock: appLock, biometric: biometric);

      // Repair an inconsistent saved state if the PIN is missing.
      if ((settings?.appLockEnabled ?? false) && !hasPin) {
        await ref
            .read(appDatabaseProvider)
            .settingsDao
            .saveSecuritySettings(
              appLockEnabled: false,
              biometricEnabled: false,
            );
      }
    } catch (_) {
      if (!mounted) return;

      setState(() => _isLoading = false);
      showPhrSnack(context, 'Couldn’t load your settings.');
    }
  }

  Future<void> _saveSecuritySettings({
    required bool appLockEnabled,
    required bool biometricEnabled,
  }) async {
    await ref
        .read(appDatabaseProvider)
        .settingsDao
        .saveSecuritySettings(
          appLockEnabled: appLockEnabled,
          biometricEnabled: biometricEnabled,
        );

    if (!mounted) return;

    setState(() {
      _appLockEnabled = appLockEnabled;
      _biometricEnabled = biometricEnabled;
    });

    AppSecurityState.instance.update(
      appLock: appLockEnabled,
      biometric: biometricEnabled,
    );
  }

  Future<void> _enableAppLock() async {
    if (_isSaving) return;

    final pin = await _showPinDialog(
      title: 'Create your Bloom PIN',
      description: 'Choose a six-digit PIN to protect your information.',
    );

    if (pin == null || !mounted) return;

    setState(() => _isSaving = true);

    try {
      await AppLockService.instance.setPin(pin);
      await _saveSecuritySettings(
        appLockEnabled: true,
        biometricEnabled: false,
      );

      if (mounted) {
        showPhrSnack(context, 'App Lock is now enabled.');
      }
    } catch (_) {
      if (mounted) {
        showPhrSnack(context, 'Couldn’t enable App Lock. Please try again.');
      }
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  Future<void> _disableAppLock() async {
    if (_isSaving) return;

    final pin = await _showVerifyPinDialog(
      title: 'Turn off App Lock',
      description: 'Enter your current PIN to disable App Lock.',
    );

    if (pin == null || !mounted) return;

    final valid = await AppLockService.instance.verifyPin(pin);

    if (!valid) {
      if (mounted) showPhrSnack(context, 'That PIN is incorrect.');
      return;
    }

    setState(() => _isSaving = true);

    try {
      await AppLockService.instance.removePin();
      await _saveSecuritySettings(
        appLockEnabled: false,
        biometricEnabled: false,
      );

      if (mounted) showPhrSnack(context, 'App Lock has been turned off.');
    } catch (_) {
      if (mounted) {
        showPhrSnack(context, 'Couldn’t disable App Lock. Please try again.');
      }
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  Future<void> _changePin() async {
    if (_isSaving) return;

    final currentPin = await _showVerifyPinDialog(
      title: 'Confirm your current PIN',
      description: 'Enter your current PIN before choosing a new one.',
    );

    if (currentPin == null || !mounted) return;

    final valid = await AppLockService.instance.verifyPin(currentPin);

    if (!valid) {
      if (mounted) showPhrSnack(context, 'That PIN is incorrect.');
      return;
    }

    final newPin = await _showPinDialog(
      title: 'Change your PIN',
      description: 'Choose and confirm your new six-digit PIN.',
    );

    if (newPin == null || !mounted) return;

    setState(() => _isSaving = true);

    try {
      await AppLockService.instance.setPin(newPin);
      if (mounted) showPhrSnack(context, 'Your PIN has been changed.');
    } catch (_) {
      if (mounted) {
        showPhrSnack(context, 'Couldn’t change your PIN. Please try again.');
      }
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  Future<void> _toggleBiometrics(bool enabled) async {
    if (_isSaving || !_appLockEnabled) return;

    if (enabled) {
      final available = await BiometricService.instance.isAvailable;

      if (!available) {
        if (mounted) {
          showPhrSnack(context, 'Biometrics are not available on this device.');
        }
        return;
      }

      final authenticated = await BiometricService.instance.authenticate();

      if (!authenticated) {
        if (mounted) {
          showPhrSnack(context, 'Biometric verification was not completed.');
        }
        return;
      }
    }

    setState(() => _isSaving = true);

    try {
      await _saveSecuritySettings(
        appLockEnabled: true,
        biometricEnabled: enabled,
      );

      if (mounted) {
        showPhrSnack(
          context,
          enabled ? 'Biometric unlock is enabled.' : 'Biometric unlock is off.',
        );
      }
    } catch (_) {
      if (mounted) {
        showPhrSnack(context, 'Couldn’t update biometric settings.');
      }
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  Future<String?> _showVerifyPinDialog({
    required String title,
    required String description,
  }) async {
    final controller = TextEditingController();

    final result = await showDialog<String>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        String? error;

        return StatefulBuilder(
          builder: (context, setDialogState) => AlertDialog(
            title: Text(title),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(description),
                const SizedBox(height: 18),
                TextField(
                  controller: controller,
                  autofocus: true,
                  obscureText: true,
                  keyboardType: TextInputType.number,
                  maxLength: 6,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(6),
                  ],
                  decoration: InputDecoration(
                    labelText: 'Current six-digit PIN',
                    counterText: '',
                    errorText: error,
                  ),
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(dialogContext).pop(),
                child: const Text('Cancel'),
              ),
              FilledButton(
                onPressed: () {
                  if (!RegExp(r'^\d{6}$').hasMatch(controller.text)) {
                    setDialogState(() => error = 'Enter all six digits.');
                    return;
                  }
                  Navigator.of(dialogContext).pop(controller.text);
                },
                child: const Text('Continue'),
              ),
            ],
          ),
        );
      },
    );

    controller.dispose();
    return result;
  }

  Future<String?> _showPinDialog({
    required String title,
    required String description,
  }) async {
    final pinController = TextEditingController();
    final confirmController = TextEditingController();

    final result = await showDialog<String>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        String? error;

        return StatefulBuilder(
          builder: (context, setDialogState) => AlertDialog(
            title: Text(title),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(description),
                const SizedBox(height: 18),
                TextField(
                  controller: pinController,
                  autofocus: true,
                  obscureText: true,
                  keyboardType: TextInputType.number,
                  maxLength: 6,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(6),
                  ],
                  decoration: const InputDecoration(
                    labelText: 'New six-digit PIN',
                    counterText: '',
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: confirmController,
                  obscureText: true,
                  keyboardType: TextInputType.number,
                  maxLength: 6,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(6),
                  ],
                  decoration: const InputDecoration(
                    labelText: 'Confirm PIN',
                    counterText: '',
                  ),
                ),
                if (error != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    error!,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                      fontSize: 12,
                    ),
                  ),
                ],
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(dialogContext).pop(),
                child: const Text('Cancel'),
              ),
              FilledButton(
                onPressed: () {
                  final pin = pinController.text;
                  final confirmation = confirmController.text;

                  if (!RegExp(r'^\d{6}$').hasMatch(pin)) {
                    setDialogState(
                      () => error = 'Your PIN must contain six digits.',
                    );
                    return;
                  }

                  if (pin != confirmation) {
                    setDialogState(() => error = 'The PINs do not match.');
                    return;
                  }

                  Navigator.of(dialogContext).pop(pin);
                },
                child: const Text('Save PIN'),
              ),
            ],
          ),
        );
      },
    );

    pinController.dispose();
    confirmController.dispose();
    return result;
  }

  Future<void> _saveAndApply({
    bool? moodEnabled,
    int? moodHour,
    int? moodMinute,
    bool? weeklyEnabled,
    int? weeklyWeekday,
    int? weeklyHour,
    int? weeklyMinute,
    bool? hideNotificationDetails,
  }) async {
    if (_isSaving) return;

    var nextMoodEnabled = moodEnabled ?? _moodEnabled;
    final nextMoodHour = moodHour ?? _moodHour;
    final nextMoodMinute = moodMinute ?? _moodMinute;

    var nextWeeklyEnabled = weeklyEnabled ?? _weeklyEnabled;
    final nextWeeklyWeekday = weeklyWeekday ?? _weeklyWeekday;
    final nextWeeklyHour = weeklyHour ?? _weeklyHour;
    final nextWeeklyMinute = weeklyMinute ?? _weeklyMinute;

    final nextHideDetails = hideNotificationDetails ?? _hideNotificationDetails;

    setState(() => _isSaving = true);

    try {
      final reminders = LocalReminderService.instance;

      if (nextMoodEnabled || nextWeeklyEnabled) {
        final granted = await reminders.requestPermission();

        if (!granted) {
          if (moodEnabled == true) nextMoodEnabled = false;
          if (weeklyEnabled == true) nextWeeklyEnabled = false;

          if (mounted) {
            showPhrSnack(
              context,
              'Notification permission is required to enable reminders.',
            );
          }
        }
      }

      final settingsDao = ref.read(appDatabaseProvider).settingsDao;

      await settingsDao.saveReminderSettings(
        moodEnabled: nextMoodEnabled,
        moodHour: nextMoodHour,
        moodMinute: nextMoodMinute,
        weeklyEnabled: nextWeeklyEnabled,
        weeklyWeekday: nextWeeklyWeekday,
        weeklyHour: nextWeeklyHour,
        weeklyMinute: nextWeeklyMinute,
        hideNotificationDetails: nextHideDetails,
      );

      await reminders.scheduleMoodReminder(
        enabled: nextMoodEnabled,
        hour: nextMoodHour,
        minute: nextMoodMinute,
        privateNotification: nextHideDetails,
      );

      await reminders.scheduleWeeklyReminder(
        enabled: nextWeeklyEnabled,
        weekday: nextWeeklyWeekday,
        hour: nextWeeklyHour,
        minute: nextWeeklyMinute,
        privateNotification: nextHideDetails,
      );

      if (!mounted) return;

      setState(() {
        _moodEnabled = nextMoodEnabled;
        _moodHour = nextMoodHour;
        _moodMinute = nextMoodMinute;
        _weeklyEnabled = nextWeeklyEnabled;
        _weeklyWeekday = nextWeeklyWeekday;
        _weeklyHour = nextWeeklyHour;
        _weeklyMinute = nextWeeklyMinute;
        _hideNotificationDetails = nextHideDetails;
      });
    } catch (_) {
      if (mounted) {
        showPhrSnack(
          context,
          'Couldn’t update your settings. Please try again.',
        );
      }
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  Future<void> _selectMoodTime() async {
    final selected = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: _moodHour, minute: _moodMinute),
    );

    if (selected == null || !mounted) return;

    await _saveAndApply(moodHour: selected.hour, moodMinute: selected.minute);
  }

  Future<void> _selectWeeklyTime() async {
    final selected = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: _weeklyHour, minute: _weeklyMinute),
    );

    if (selected == null || !mounted) return;

    await _saveAndApply(
      weeklyHour: selected.hour,
      weeklyMinute: selected.minute,
    );
  }

  Future<void> _selectWeekday() async {
    final selected = await showModalBottomSheet<int>(
      context: context,
      builder: (sheetContext) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Padding(
              padding: EdgeInsets.all(20),
              child: Text(
                'Choose a day',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
            ),
            ...List.generate(7, (index) {
              final day = index + 1;
              return ListTile(
                title: Text(_weekdays[index]),
                trailing: _weeklyWeekday == day
                    ? const Icon(Icons.check)
                    : null,
                onTap: () => Navigator.of(sheetContext).pop(day),
              );
            }),
          ],
        ),
      ),
    );

    if (selected == null || !mounted) return;

    await _saveAndApply(weeklyWeekday: selected);
  }

  String _formatTime(int hour, int minute) {
    return TimeOfDay(hour: hour, minute: minute).format(context);
  }

  String _weekdayName(int weekday) {
    if (weekday < DateTime.monday || weekday > DateTime.sunday) {
      return 'Monday';
    }
    return _weekdays[weekday - 1];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.background,
      appBar: const CustomAppBar(
        title: 'Reminders & Security',
        showBack: true,
        showSkip: false,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Stack(
              children: [
                ListView(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 36),
                  children: [
                    _intro(),
                    const SizedBox(height: 24),

                    _sectionTitle('REMINDERS'),
                    const SizedBox(height: 10),
                    _settingsCard(
                      children: [
                        SwitchListTile.adaptive(
                          value: _moodEnabled,
                          onChanged: _isSaving
                              ? null
                              : (value) => _saveAndApply(moodEnabled: value),
                          title: const Text('Daily mood reminder'),
                          subtitle: const Text(
                            'A gentle reminder to check in with yourself.',
                          ),
                          secondary: const Icon(PhosphorIconsRegular.heart),
                        ),
                        if (_moodEnabled) ...[
                          const Divider(height: 1),
                          ListTile(
                            leading: const Icon(PhosphorIconsRegular.clock),
                            title: const Text('Reminder time'),
                            subtitle: Text(_formatTime(_moodHour, _moodMinute)),
                            trailing: const Icon(
                              PhosphorIconsRegular.caretRight,
                            ),
                            onTap: _isSaving ? null : _selectMoodTime,
                          ),
                        ],
                        const Divider(height: 1),
                        SwitchListTile.adaptive(
                          value: _weeklyEnabled,
                          onChanged: _isSaving
                              ? null
                              : (value) => _saveAndApply(weeklyEnabled: value),
                          title: const Text('Weekly check-in'),
                          subtitle: const Text(
                            'A weekly reminder to reflect on your journey.',
                          ),
                          secondary: const Icon(
                            PhosphorIconsRegular.calendarCheck,
                          ),
                        ),
                        if (_weeklyEnabled) ...[
                          const Divider(height: 1),
                          ListTile(
                            leading: const Icon(PhosphorIconsRegular.calendar),
                            title: const Text('Day'),
                            subtitle: Text(_weekdayName(_weeklyWeekday)),
                            trailing: const Icon(
                              PhosphorIconsRegular.caretDown,
                            ),
                            onTap: _isSaving ? null : _selectWeekday,
                          ),
                          const Divider(height: 1),
                          ListTile(
                            leading: const Icon(PhosphorIconsRegular.clock),
                            title: const Text('Reminder time'),
                            subtitle: Text(
                              _formatTime(_weeklyHour, _weeklyMinute),
                            ),
                            trailing: const Icon(
                              PhosphorIconsRegular.caretRight,
                            ),
                            onTap: _isSaving ? null : _selectWeeklyTime,
                          ),
                        ],
                      ],
                    ),

                    const SizedBox(height: 24),
                    _sectionTitle('APP SECURITY'),
                    const SizedBox(height: 10),
                    _settingsCard(
                      children: [
                        SwitchListTile.adaptive(
                          value: _appLockEnabled,
                          onChanged: _isSaving
                              ? null
                              : (enabled) {
                                  if (enabled) {
                                    _enableAppLock();
                                  } else {
                                    _disableAppLock();
                                  }
                                },
                          title: const Text('App Lock'),
                          subtitle: const Text(
                            'Require a six-digit PIN when reopening Bloom.',
                          ),
                          secondary: const Icon(PhosphorIconsRegular.lockKey),
                        ),
                        if (_appLockEnabled) ...[
                          const Divider(height: 1),
                          ListTile(
                            leading: const Icon(PhosphorIconsRegular.key),
                            title: const Text('Change PIN'),
                            subtitle: const Text(
                              'Update your six-digit security PIN.',
                            ),
                            trailing: const Icon(
                              PhosphorIconsRegular.caretRight,
                            ),
                            onTap: _isSaving ? null : _changePin,
                          ),
                          const Divider(height: 1),
                          SwitchListTile.adaptive(
                            value: _biometricEnabled,
                            onChanged: _isSaving || !_biometricAvailable
                                ? null
                                : _toggleBiometrics,
                            title: const Text('Biometric unlock'),
                            subtitle: Text(
                              _biometricAvailable
                                  ? 'Use your device biometrics to unlock Bloom.'
                                  : 'Biometrics are not available on this device.',
                            ),
                            secondary: const Icon(
                              PhosphorIconsRegular.fingerprint,
                            ),
                          ),
                        ],
                      ],
                    ),

                    const SizedBox(height: 24),
                    _sectionTitle('PRIVACY'),
                    const SizedBox(height: 10),
                    _settingsCard(
                      children: [
                        SwitchListTile.adaptive(
                          value: _hideNotificationDetails,
                          onChanged: _isSaving
                              ? null
                              : (value) => _saveAndApply(
                                  hideNotificationDetails: value,
                                ),
                          title: const Text('Hide notification details'),
                          subtitle: const Text(
                            'Keep reminder content private on your lock screen.',
                          ),
                          secondary: const Icon(
                            PhosphorIconsRegular.shieldCheck,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),
                    Text(
                      'You can change these preferences at any time. '
                      'Bloom reminders are supportive prompts, not '
                      'medical alerts or a substitute for care.',
                      style: context.text.bodySmall?.copyWith(
                        color: context.colors.textSecondary,
                      ),
                    ),
                  ],
                ),
                if (_isSaving)
                  Positioned.fill(
                    child: ColoredBox(
                      color: Colors.black.withValues(alpha: 0.04),
                      child: const Center(child: CircularProgressIndicator()),
                    ),
                  ),
              ],
            ),
    );
  }

  Widget _intro() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'A little support, at the right time.',
          style: context.text.titleLarge?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 6),
        Text(
          'Choose when Bloom should gently remind you to check in, '
          'and how you want to protect your information.',
          style: context.text.bodyMedium?.copyWith(
            color: context.colors.textSecondary,
          ),
        ),
      ],
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 4),
      child: Text(
        title,
        style: context.text.labelMedium?.copyWith(
          color: context.colors.textSecondary,
          letterSpacing: 1.1,
        ),
      ),
    );
  }

  Widget _settingsCard({required List<Widget> children}) {
    return Card(
      margin: EdgeInsets.zero,
      elevation: 0,
      color: Theme.of(context).colorScheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(
          color: Theme.of(context).dividerColor.withValues(alpha: 0.35),
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(children: children),
    );
  }
}
