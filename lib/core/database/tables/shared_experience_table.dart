
import 'package:drift/drift.dart';

import 'package:bloom/features/support/features/shared_experiences/data/models/experience_category.dart';
import 'package:bloom/features/support/features/shared_experiences/data/models/experience_status.dart';

class SharedExperiencesTable extends Table {
  TextColumn get id => text()();

  TextColumn get title => text()();

  TextColumn get story => text()();

  TextColumn get category => textEnum<ExperienceCategory>()();

  TextColumn get attribution =>
      textEnum<ExperienceAttribution>()
          .withDefault(
            Constant(ExperienceAttribution.anonymous.name),
          )();

  TextColumn get displayName => text().nullable()();

  // Stored as JSON text locally.
  TextColumn get tagsJson =>
      text().withDefault(const Constant('[]'))();

  DateTimeColumn get publishedAt => dateTime()();

  DateTimeColumn get updatedAt => dateTime()();

  // Useful for tracking when this cached record was refreshed.
  DateTimeColumn get cachedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}
