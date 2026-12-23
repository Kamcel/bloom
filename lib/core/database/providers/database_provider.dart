import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:bloom/core/database/app_database.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'database_provider.g.dart';

@Riverpod(keepAlive: true)
AppDatabase appDatabase(Ref ref) {
  final auth = Supabase.instance.client.auth;
  final userId = auth.currentUser?.id;
  final db = AppDatabase(null, userId);

  // Rebuilds everything that watches the database when the account changes.
  final subscription = auth.onAuthStateChange.listen((data) {
    if (data.session?.user.id != userId) ref.invalidateSelf();
  }, onError: (Object _) {});

  ref.onDispose(() {
    subscription.cancel();
    db.close();
  });
  return db;
}
