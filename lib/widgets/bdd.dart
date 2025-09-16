import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

Future<Database> initDatabase() async {
final pathDB = await getDatabasesPath();
final path = join(pathDB, 'ma_base.db');


return openDatabase(
  path,
  version: 1,
  onCreate: (db, version) {
    return db.execute(
    '''
     CREATE TABLE movie(
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          titre TEXT,
          description TEXT,
          image TEXT
        );
        '''
      );
    },
  );
}