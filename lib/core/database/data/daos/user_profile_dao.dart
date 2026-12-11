import 'package:bloom/core/database/app_database.dart';
import 'package:bloom/core/database/tables/user_profiles_table.dart';
import 'package:drift/drift.dart';

part 'user_profile_dao.g.dart';

@DriftAccessor(tables: [UserProfilesTable])
class UserProfileDao extends DatabaseAccessor<AppDatabase>
    with _$UserProfileDaoMixin {
  UserProfileDao(super.db);

  Future<UserProfilesTableData?> getProfile(String userId) {
    return (select(
      userProfilesTable,
    )..where((tbl) => tbl.userId.equals(userId))).getSingleOrNull();
  }

  Stream<UserProfilesTableData?> watchProfile(String userId) {
    return (select(
      userProfilesTable,
    )..where((tbl) => tbl.userId.equals(userId))).watchSingleOrNull();
  }

  Future<void> saveProfile(UserProfilesTableCompanion profile) async {
    final userId = profile.userId.value;
    final existing = await getProfile(userId);

    if (existing == null) {
      await into(userProfilesTable).insert(profile);
      return;
    }

    await (update(
      userProfilesTable,
    )..where((tbl) => tbl.userId.equals(userId))).write(
      profile.copyWith(
        createdAt: Value(existing.createdAt),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<void> deleteProfile(String userId) {
    return (delete(
      userProfilesTable,
    )..where((tbl) => tbl.userId.equals(userId))).go();
  }
}
