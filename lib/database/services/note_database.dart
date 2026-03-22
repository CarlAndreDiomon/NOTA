import 'dart:io';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sqlite3/sqlite3.dart';

import '../models/note.dart';

class NoteDatabase {
  // Singleton pattern so we only open the database once
  static final NoteDatabase instance = NoteDatabase._init();
  Database? _db;

  NoteDatabase._init();

  // Get the database instance. Initialize if not ready.
  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _initDB('notes_database.db');
    return _db!;
  }

  // Find the right directory and create the tables
  Future<Database> _initDB(String fileName) async {
    // 1. Get the app's document directory to store the database file safely
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, fileName));

    // 2. Open the database using sqlite3 (synchronous!)
    final db = sqlite3.open(file.path);

    // 3. Create the table
    db.execute('''
      CREATE TABLE IF NOT EXISTS notes (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        contents TEXT NOT NULL,
        favorite INTEGER NOT NULL DEFAULT 0,
        date_created TEXT NOT NULL,
        date_updated TEXT NOT NULL
      )
    ''');

    return db;
  }

  /// CREATE a new note
  Future<void> addNote(Note note) async {
    final db = await instance.database;
    
    final stmt = db.prepare('''
      INSERT INTO notes (title, contents, favorite, date_created, date_updated)
      VALUES (?, ?, ?, ?, ?)
    ''');

    stmt.execute([
      note.title,
      note.contents,
      note.favorite ? 1 : 0, 
      note.dateCreated.toIso8601String(), 
      note.dateUpdated.toIso8601String(),
    ]);
    
    stmt.close();
  }

  /// READ all notes
  Future<List<Note>> getAllNotes() async {
    final db = await instance.database;
    
    final ResultSet resultSet = db.select('SELECT * FROM notes ORDER BY date_updated DESC');
    
    return resultSet.map((row) => Note.fromRow(row)).toList();
  }

  /// UPDATE an existing note
  Future<void> updateNote(Note note) async {
    final db = await instance.database;
    
    final stmt = db.prepare('''
      UPDATE notes 
      SET title = ?, contents = ?, favorite = ?, date_updated = ?
      WHERE id = ?
    ''');

    stmt.execute([
      note.title,
      note.contents,
      note.favorite ? 1 : 0,
      DateTime.now().toIso8601String(),
      note.id,
    ]);

    stmt.close();
  }

  /// DELETE a note
  Future<void> deleteNote(int id) async {
    final db = await instance.database;
    db.execute('DELETE FROM notes WHERE id = ?', [id]);
  }
}
