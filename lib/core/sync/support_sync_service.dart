import 'dart:collection';
import 'dart:convert';
import 'dart:io';

import 'package:bloom/core/database/app_database.dart';
import 'package:drift/drift.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

typedef _Json = Map<String, dynamic>;

/// How one local table is read and written during sync.
class _Kind {
  const _Kind({
    required this.name,
    required this.readAll,
    required this.write,
    required this.delete,
  });

  final String name;
  final Future<List<_Json>> Function() readAll;

  /// Returns false when the local copy should win.
  final Future<bool> Function(_Json json) write;
  final Future<void> Function(String id) delete;
}

/// Two-way sync of the Support data with `user_sync_records`.
///
/// A small file remembers what each record looked like at the last sync. That
/// is how a local edit, a remote edit and a deletion are told apart.
class SupportSyncService {
  SupportSyncService(this._client, this._db, this._userId);

  static const String _table = 'user_sync_records';
  static const int _page = 500;

  final SupabaseClient _client;
  final AppDatabase _db;
  final String _userId;

  static Future<File> stateFile(String userId) async {
    final folder = await getApplicationDocumentsDirectory();
    return File(p.join(folder.path, 'sync_$userId.json'));
  }

  Future<void> sync() async {
    if (_client.auth.currentUser?.id != _userId) return;

    final file = await stateFile(_userId);
    final state = await _readState(file);

    try {
      for (final kind in _kinds()) {
        await _syncKind(kind, state);
      }
    } finally {
      await file.writeAsString(jsonEncode(state), flush: true);
    }
  }

  Future<void> _syncKind(_Kind kind, Map<String, String> state) async {
    // Make sure the database is open (and known to be new or not) first.
    final local = {
      for (final row in await kind.readAll()) row['id'] as String: row,
    };
    final remote = await _fetch(kind.name);
    final uploads = <_Json>[];
    final uploaded = <String, String?>{};

    void push(String id, _Json? payload) {
      uploads.add({
        'user_id': _userId,
        'kind': kind.name,
        'id': id,
        'payload': payload ?? <String, dynamic>{},
        'deleted': payload == null,
        'updated_at': DateTime.now().toUtc().toIso8601String(),
      });
      uploaded['${kind.name}/$id'] = payload == null ? null : _print(payload);
    }

    for (final id in {...local.keys, ...remote.keys}) {
      final key = '${kind.name}/$id';
      final mine = local[id];
      final theirs = remote[id];
      final last = state[key];

      if (theirs == null) {
        push(id, mine);
        continue;
      }

      final deletedRemotely = theirs['deleted'] == true;
      final payload = Map<String, dynamic>.from(theirs['payload'] as Map);

      if (mine == null) {
        if (deletedRemotely) {
          state.remove(key);
        } else if (last != null) {
          push(id, null); // Deleted on this phone.
        } else if (await kind.write(payload)) {
          state[key] = _print(payload);
        }
        continue;
      }

      final myPrint = _print(mine);

      if (deletedRemotely) {
        if (myPrint == last) {
          await kind.delete(id);
          state.remove(key);
        } else {
          push(id, mine);
        }
        continue;
      }

      final theirPrint = _print(payload);

      if (myPrint == theirPrint) {
        state[key] = myPrint;
      } else if (theirPrint == last) {
        push(id, mine);
      } else if (myPrint == last || _stamp(payload) > _stamp(mine)) {
        if (await kind.write(payload)) state[key] = theirPrint;
      } else {
        push(id, mine);
      }
    }

    if (uploads.isEmpty) return;

    await _client.from(_table).upsert(uploads, onConflict: 'user_id,kind,id');

    uploaded.forEach((key, value) {
      if (value == null) {
        state.remove(key);
      } else {
        state[key] = value;
      }
    });
  }

  Future<Map<String, _Json>> _fetch(String kind) async {
    final result = <String, _Json>{};

    for (var from = 0; ; from += _page) {
      final rows = await _client
          .from(_table)
          .select('id, payload, deleted')
          .eq('user_id', _userId)
          .eq('kind', kind)
          .order('id')
          .range(from, from + _page - 1);

      for (final row in rows) {
        result[row['id'] as String] = row;
      }

      if (rows.length < _page) return result;
    }
  }

  Future<Map<String, String>> _readState(File file) async {
    // Opening the database clears the state file when the database is new.
    await _db.customSelect('SELECT 1').get();

    try {
      if (!await file.exists()) return {};
      return Map<String, String>.from(
        jsonDecode(await file.readAsString()) as Map,
      );
    } on FormatException {
      return {};
    }
  }

  /// Key order does not matter: Postgres does not preserve it.
  String _print(_Json json) =>
      jsonEncode(SplayTreeMap<String, dynamic>.of(json));

  num _stamp(_Json json) =>
      (json['updatedAt'] ?? json['createdAt'] ?? json['completedAt'] ?? 0)
          as num;

  List<_Kind> _kinds() => [
    _Kind(
      name: 'journal',
      readAll: () async => [
        for (final row in await _db.select(_db.journalEntriesTable).get())
          row.toJson(),
      ],
      write: (json) async {
        await _db
            .into(_db.journalEntriesTable)
            .insertOnConflictUpdate(JournalEntriesTableData.fromJson(json));
        return true;
      },
      delete: (id) async {
        await (_db.delete(
          _db.journalEntriesTable,
        )..where((row) => row.id.equals(id))).go();
      },
    ),
    _Kind(
      name: 'mood',
      readAll: () async => [
        for (final row in await _db.select(_db.moodEntriesTable).get())
          row.toJson(),
      ],
      write: (json) async {
        final entry = MoodEntriesTableData.fromJson(json);

        // Only one mood per day: the newer one stays.
        final sameDay = await (_db.select(
          _db.moodEntriesTable,
        )..where((row) => row.date.equals(entry.date))).getSingleOrNull();

        if (sameDay != null && sameDay.id != entry.id) {
          if (sameDay.createdAt.isAfter(entry.createdAt)) return false;

          await (_db.delete(
            _db.moodEntriesTable,
          )..where((row) => row.id.equals(sameDay.id))).go();
        }

        await _db.into(_db.moodEntriesTable).insertOnConflictUpdate(entry);
        return true;
      },
      delete: (id) async {
        await (_db.delete(
          _db.moodEntriesTable,
        )..where((row) => row.id.equals(id))).go();
      },
    ),
    _Kind(
      name: 'calm_session',
      readAll: () async => [
        for (final row in await _db.select(_db.calmSessionsTable).get())
          row.toJson(),
      ],
      write: (json) async {
        await _db
            .into(_db.calmSessionsTable)
            .insertOnConflictUpdate(CalmSessionsTableData.fromJson(json));
        return true;
      },
      delete: (id) async {
        await (_db.delete(
          _db.calmSessionsTable,
        )..where((row) => row.id.equals(id))).go();
      },
    ),
    _Kind(
      name: 'experience_draft',
      readAll: () async => [
        for (final row
            in await _db.select(_db.experienceSubmissionsTable).get())
          row.toJson(),
      ],
      write: (json) async {
        await _db
            .into(_db.experienceSubmissionsTable)
            .insertOnConflictUpdate(
              ExperienceSubmissionsTableData.fromJson(json),
            );
        return true;
      },
      delete: (id) async {
        await (_db.delete(
          _db.experienceSubmissionsTable,
        )..where((row) => row.id.equals(id))).go();
      },
    ),
  ];
}
