import 'package:supabase_flutter/supabase_flutter.dart';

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
    await _claimLegacyPin();
    final hash = await _storage.read(key: _key(_hashKey));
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

    await _storage.write(key: _key(_saltKey), value: saltString);
    await _storage.write(key: _key(_hashKey), value: hash);
  }

  Future<bool> verifyPin(String pin) async {
    final salt = await _storage.read(key: _key(_saltKey));
    final savedHash = await _storage.read(key: _hashKey);

    if (salt == null || savedHash == null) return false;

    return _hash(pin, salt) == savedHash;
  }

  /// Pass [userId] to remove the PIN of an account that has just signed out.
  Future<void> removePin({String? userId}) async {
    await _storage.delete(key: _key(_saltKey, userId));
    await _storage.delete(key: _key(_hashKey, userId));
  }

  String? get _currentUserId => Supabase.instance.client.auth.currentUser?.id;

  String _key(String base, [String? userId]) {
    final id = userId ?? _currentUserId;
    return id == null ? base : '${base}_$id';
  }

  /// Moves a PIN saved before accounts were separated to the current account.
  Future<void> _claimLegacyPin() async {
    if (_currentUserId == null) return;

    final salt = await _storage.read(key: _saltKey);
    final hash = await _storage.read(key: _hashKey);
    if (salt == null || hash == null) return;

    await _storage.write(key: _key(_saltKey), value: salt);
    await _storage.write(key: _key(_hashKey), value: hash);
    await _storage.delete(key: _saltKey);
    await _storage.delete(key: _hashKey);
  }

  String _hash(String pin, String salt) {
    return sha256.convert(utf8.encode('$salt:$pin')).toString();
  }
}
