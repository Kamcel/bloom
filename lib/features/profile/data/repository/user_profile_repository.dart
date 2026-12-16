
import 'package:bloom/core/database/app_database.dart';
import 'package:bloom/core/database/data/daos/user_profile_dao.dart';
import 'package:bloom/features/profile/data/models/user_profile.dart';
import 'package:drift/drift.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class UserProfileRepository {
  UserProfileRepository(this._dao, this._client);

  final UserProfileDao _dao;
  final SupabaseClient _client;

  Future<UserProfile?> getRemoteProfile(String userId) async {
    final row = await _client
        .from('user_profiles')
        .select()
        .eq('user_id', userId)
        .maybeSingle();

    if (row == null) return null;

    return UserProfile(
      userId: row['user_id'] as String,
      name: row['name'] as String,
      dateOfBirth: _parseDate(row['date_of_birth']),
      country: row['country'] as String?,
      state: row['state'] as String?,
      city: row['city'] as String?,
      avatarUrl: row['avatar_url'] as String?,
      createdAt: _parseDate(row['created_at']),
      updatedAt: _parseDate(row['updated_at']),
    );
  }

  Future<UserProfile?> getLocalProfile(String userId) async {
    final profile = await _dao.getProfile(userId);

    if (profile == null) return null;

    return _mapToModel(profile);
  }

  Future<UserProfile?> getProfile(String userId) async {
    final remote = await getRemoteProfile(userId);

    if (remote != null) {
      await cacheProfile(remote);
      return remote;
    }

    return getLocalProfile(userId);
  }

  Stream<UserProfile?> watchProfile(String userId) {
    return _dao
        .watchProfile(userId)
        .map((profile) => profile == null ? null : _mapToModel(profile));
  }

  Future<void> saveProfile(UserProfile profile) async {
    final currentUserId = _client.auth.currentUser?.id;

    if (currentUserId == null || currentUserId != profile.userId) {
      throw StateError(
        'A matching signed-in account is required to save this profile.',
      );
    }

    await _client.from('user_profiles').upsert({
      'user_id': profile.userId,
      'name': profile.name.trim(),
      'date_of_birth': _dateOnly(profile.dateOfBirth),
      'country': _clean(profile.country),
      'state': _clean(profile.state),
      'city': _clean(profile.city),
      'avatar_url': _clean(profile.avatarUrl),
      'updated_at': DateTime.now().toUtc().toIso8601String(),
    });

    await cacheProfile(profile);
  }

  Future<void> cacheProfile(UserProfile profile) {
    return _dao.saveProfile(
      UserProfilesTableCompanion(
        userId: Value(profile.userId),
        name: Value(profile.name.trim()),
        dateOfBirth: Value(profile.dateOfBirth),
        country: Value(_clean(profile.country)),
        state: Value(_clean(profile.state)),
        city: Value(_clean(profile.city)),
        avatarUrl: Value(_clean(profile.avatarUrl)),
      ),
    );
  }

  Future<void> deleteProfile(String userId) async {
    final currentUserId = _client.auth.currentUser?.id;

    if (currentUserId == userId) {
      await _client
          .from('user_profiles')
          .delete()
          .eq('user_id', userId);
    }

    await _dao.deleteProfile(userId);
  }

  UserProfile _mapToModel(UserProfilesTableData data) {
    return UserProfile(
      userId: data.userId,
      name: data.name,
      dateOfBirth: data.dateOfBirth,
      country: data.country,
      state: data.state,
      city: data.city,
      avatarUrl: data.avatarUrl,
      createdAt: data.createdAt,
      updatedAt: data.updatedAt,
    );
  }

  DateTime? _parseDate(dynamic value) {
    if (value is! String || value.isEmpty) return null;
    return DateTime.tryParse(value);
  }

  String? _dateOnly(DateTime? value) {
    if (value == null) return null;

    return '${value.year.toString().padLeft(4, '0')}-'
        '${value.month.toString().padLeft(2, '0')}-'
        '${value.day.toString().padLeft(2, '0')}';
  }

  String? _clean(String? value) {
    final cleaned = value?.trim();

    if (cleaned == null || cleaned.isEmpty) return null;

    return cleaned;
  }
}
