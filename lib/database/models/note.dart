import 'package:sqlite3/sqlite3.dart';

class Note {
  int? id;
  String title;
  String contents;
  bool favorite;
  DateTime dateCreated;
  DateTime dateUpdated;

  Note({
    this.id,
    required this.title,
    required this.contents,
    this.favorite = false,
    required this.dateCreated,
    required this.dateUpdated,
  });

  // Helper method to convert a database row back into a Dart Note object
  factory Note.fromRow(Row row) {
    return Note(
      id: row['id'] as int,
      title: row['title'] as String,
      contents: row['contents'] as String,
      favorite: (row['favorite'] as int) == 1,
      dateCreated: DateTime.parse(row['date_created'] as String),
      dateUpdated: DateTime.parse(row['date_updated'] as String),
    );
  }
}
