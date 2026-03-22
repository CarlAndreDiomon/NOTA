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

  // Helper method to convert a database Map back into a Dart Note object
  factory Note.fromMap(Map<String, dynamic> map) {
    return Note(
      id: map['id'] as int?,
      title: map['title'] as String,
      contents: map['contents'] as String,
      favorite: (map['favorite'] as int) == 1,
      dateCreated: DateTime.parse(map['date_created'] as String),
      dateUpdated: DateTime.parse(map['date_updated'] as String),
    );
  }

  // Convert Note object to a Map for database storage
  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'title': title,
      'contents': contents,
      'favorite': favorite ? 1 : 0,
      'date_created': dateCreated.toIso8601String(),
      'date_updated': dateUpdated.toIso8601String(),
    };
  }
}
