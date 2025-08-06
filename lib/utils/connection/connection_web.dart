import 'package:drift/drift.dart';
import 'package:drift/wasm.dart';
import 'package:sqlite3/wasm.dart';

LazyDatabase connect() {
  return LazyDatabase(() async {
    final sqlite3 = await WasmSqlite3.loadFromUrl(Uri.parse('sqlite3.wasm'));

    final fileSystem =
        await IndexedDbFileSystem.open(dbName: 'my_app_database');

    sqlite3.registerVirtualFileSystem(fileSystem);

    final database = WasmDatabase(
      sqlite3: sqlite3,
      path: '/sqlite/app.db',
      fileSystem: fileSystem,
    );

    return database;
  });
}
