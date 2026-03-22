import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';

import '../models/note.dart';

class NoteDatabase {
  // Singleton pattern so we only open the database once
  static final NoteDatabase instance = NoteDatabase._init();
  Database? _db;

  NoteDatabase._init();

  // Get the database instance. Initialize if not ready.
  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _initDB('notes_database_v3.db');
    return _db!;
  }

  // Find the right directory and create the tables
  Future<Database> _initDB(String fileName) async {
    // 1. Get the standard databases path for sqflite
    final dbPath = await getDatabasesPath();
    final path = p.join(dbPath, fileName);

    // 2. Open the database using sqflite
    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future<void> _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE notes (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        contents TEXT NOT NULL,
        favorite INTEGER NOT NULL DEFAULT 0,
        date_created TEXT NOT NULL,
        date_updated TEXT NOT NULL
      )
    ''');
  }

  /// CREATE a new note
  Future<void> addNote(Note note) async {
    final db = await instance.database;
    await db.insert('notes', note.toMap());
  }

  /// READ all notes
  Future<List<Note>> getAllNotes() async {
    final db = await instance.database;
    
    final result = await db.query('notes', orderBy: 'date_updated DESC');
    
    return result.map((map) => Note.fromMap(map)).toList();
  }

  /// UPDATE an existing note
  Future<void> updateNote(Note note) async {
    final db = await instance.database;
    
    note.dateUpdated = DateTime.now();
    await db.update(
      'notes',
      note.toMap(),
      where: 'id = ?',
      whereArgs: [note.id],
    );
  }

  /// DELETE a note
  Future<void> deleteNote(int id) async {
    final db = await instance.database;
    await db.delete(
      'notes',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
