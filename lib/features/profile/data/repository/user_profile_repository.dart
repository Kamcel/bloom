import 'package:bloom/core/database/app_database.dart';
import 'package:bloom/core/database/data/daos/user_profile_dao.dart';
import 'package:bloom/features/profile/data/models/user_profile.dart';
import 'package:drift/drift.dart';

class UserProfileRepository {
  UserProfileRepository(this._dao);

  final UserProfileDao _dao;

  Future<UserProfile?> getProfile(String userId) async {
    final profile = await _dao.getProfile(userId);

    if (profile == null) return null;

    return _mapToModel(profile);
  }

  Stream<UserProfile?> watchProfile(String userId) {
    return _dao
        .watchProfile(userId)
        .map((profile) => profile == null ? null : _mapToModel(profile));
  }

  Future<void> saveProfile(UserProfile profile) {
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

  Future<void> deleteProfile(String userId) {
    return _dao.deleteProfile(userId);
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

  String? _clean(String? value) {
    final cleaned = value?.trim();

    if (cleaned == null || cleaned.isEmpty) return null;

    return cleaned;
  }
}
