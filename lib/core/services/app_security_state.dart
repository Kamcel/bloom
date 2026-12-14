import 'package:flutter/foundation.dart';

class AppSecurityState {
  AppSecurityState._();

  static final AppSecurityState instance = AppSecurityState._();

  final ValueNotifier<bool> appLockEnabled = ValueNotifier<bool>(false);
  final ValueNotifier<bool> biometricEnabled = ValueNotifier<bool>(false);

  void update({required bool appLock, required bool biometric}) {
    appLockEnabled.value = appLock;
    biometricEnabled.value = biometric;
  }
}
