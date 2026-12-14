import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class AppLockService {
  AppLockService._();

  static final AppLockService instance = AppLockService._();

  static const _storage = FlutterSecureStorage();

  static const _saltKey = 'bloom_lock_salt';
  static const _hashKey = 'bloom_lock_hash';

  Future<bool> get hasPin async {
    final hash = await _storage.read(key: _hashKey);
    return hash != null;
  }

  Future<void> setPin(String pin) async {
    if (!RegExp(r'^\d{6}$').hasMatch(pin)) {
      throw ArgumentError('PIN must contain exactly six digits.');
    }

    final random = Random.secure();
    final salt = List<int>.generate(32, (_) => random.nextInt(256));

    final saltString = base64Encode(salt);
    final hash = _hash(pin, saltString);

    await _storage.write(key: _saltKey, value: saltString);
    await _storage.write(key: _hashKey, value: hash);
  }

  Future<bool> verifyPin(String pin) async {
    final salt = await _storage.read(key: _saltKey);
    final savedHash = await _storage.read(key: _hashKey);

    if (salt == null || savedHash == null) return false;

    return _hash(pin, salt) == savedHash;
  }

  Future<void> removePin() async {
    await _storage.delete(key: _saltKey);
    await _storage.delete(key: _hashKey);
  }

  String _hash(String pin, String salt) {
    return sha256.convert(utf8.encode('$salt:$pin')).toString();
  }
}
