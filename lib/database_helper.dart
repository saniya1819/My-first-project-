import "package: sqflite/sqflite.dart";
import "package: path/path.dart";

class DatabaseHelper{
    static Database? _database;
    Future<Database> get database async{
        if(_database != null){
            return _database!;
        }
        _database = await openDatabase(
            join(await getDatabasePath(), "task_manager.db"),
            version:1,
            onCreate: (db, version) async{
                await db.execute('''
                    CREATE TABLE tasks(
                    id INTEGER PRIMARY KEY AUTOINCREMENT,
                    title TEXT NOT NULL,
                    description TEXT,
                    due_date TEXT,
                    due_time TEXT,
                    priority TEXT,
                    category TEXT,
                    is_Completed INTEGER DEFAULT 0,
                    created_at TEXT)
                ''');
            },
        );
        return _database!;
    }
}
 