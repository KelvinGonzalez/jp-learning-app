import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'package:sqlite3_flutter_libs/sqlite3_flutter_libs.dart'; // Import this
import 'package:sqlite3/sqlite3.dart'; // Import this for `sqlite3` setup

/// Provides the database connection for native platforms (Android, iOS, Desktop).
LazyDatabase connect() {
  return LazyDatabase(() async {
    // Ensure that the native SQLite libraries are available on Android and iOS.
    // This is crucial for app startup on these platforms.
    if (Platform.isAndroid || Platform.isIOS) {
      await applyWorkaroundToOpenSqlite3OnOldAndroidVersions();
      // Optionally, you can set a custom sqlite3 factory if needed,
      // but NativeDatabase usually handles this.
      // sqlite3.open.overrideWith(
      //   (file) => NativeDatabase(file),
      // );
    }

    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'db.sqlite'));
    return NativeDatabase(file);
  });
}
