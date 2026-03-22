import 'package:flutter/material.dart';
import 'package:nota/pages/about_page.dart';
import 'package:top_snackbar_flutter/custom_snack_bar.dart';
import 'package:top_snackbar_flutter/top_snack_bar.dart';
import 'package:nota/theme_helper.dart';
import 'package:nota/pages/notes.dart';
import 'package:nota/database/models/note.dart';
import 'package:nota/database/services/note_database.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  List<Note> _notes = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _refreshNotes();
  }

  Future<void> _refreshNotes() async {
    setState(() => _isLoading = true);
    try {
      final notes = await NoteDatabase.instance.getAllNotes();
      
      // Sort notes: favorites first, then by dateUpdated descending
      notes.sort((a, b) {
        if (a.favorite && !b.favorite) return -1;
        if (!a.favorite && b.favorite) return 1;
        return b.dateUpdated.compareTo(a.dateUpdated);
      });

      if (mounted) {
        setState(() {
          _notes = notes;
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isLoading = false);
        showTopSnackBar(
          Overlay.of(context),
          CustomSnackBar.error(
            message: 'Error loading data: $e',
          ),
        );
      }
    }
  }

  void _navigateAndRefresh(BuildContext context, [Note? note]) async {
    final result = await Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) => Notes(note: note),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          const begin = Offset(0.0, 1.0);
          const end = Offset.zero;
          const curve = Curves.ease;
          
          var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
          var offsetAnimation = animation.drive(tween);
          
          return SlideTransition(
            position: offsetAnimation,
            child: child,
          );
        },
        transitionDuration: const Duration(milliseconds: 300),
      ),
    );
    // Refresh if any changes were successfully saved during the note session
    if (result == true) {
      _refreshNotes();
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark = context.isDarkMode;

    return Scaffold(
      backgroundColor: isDark ? Colors.black : Colors.white,
      appBar: AppBar(
        backgroundColor: isDark ? Color(0xff030712) : Colors.grey[300],
        scrolledUnderElevation: 0,
        titleTextStyle: TextStyle(
          color: isDark ? const Color(0xFF64748b) : const Color(0xff60a5fa),
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
        title: const Text('Notes'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            splashColor: Colors.transparent,
            highlightColor: Colors.transparent,
            onPressed: () => _navigateAndRefresh(context),
            color: isDark ? const Color(0xFF64748b) : const Color(0xff60a5fa),
          ),
          IconButton(
            icon: const Icon(Icons.info),
            splashColor: Colors.transparent,
            highlightColor: Colors.transparent,
            onPressed: () {
              Navigator.push(
                context,
                PageRouteBuilder(
                  pageBuilder: (context, animation, secondaryAnimation) => const AboutPage(),
                  transitionsBuilder: (context, animation, secondaryAnimation, child) {
                    return FadeTransition(opacity: animation, child: child);
                  },
                  transitionDuration: const Duration(milliseconds: 250),
                ),
              );
            },
            color: isDark ? const Color(0xFF64748b) : const Color(0xff60a5fa),
          ),
        ],
      ),
      body: SafeArea(
        child: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : _notes.isEmpty
                ? const Center(
                    child: Text(
                      'Create notes',
                      style: TextStyle(fontSize: 18, color: Color(0xFF64748b)),
                    ),
                  )
                : ListView.builder(
                    itemCount: _notes.length,
                    itemBuilder: (context, index) {
                      final note = _notes[index];
                      // Wrap ListTile in a Card to give it a background color and some shape
                      return Card(
                        color: isDark ? Colors.grey[900] : Colors.grey[200], // Grey shaded background for both modes
                        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        elevation: 1, // Slight shadow
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: ListTile(
                          splashColor: Colors.transparent,
                          title: Text(
                            note.title, 
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: isDark ? const Color(0xFF64748b) : Colors.black,
                            )
                          ),
                          subtitle: Padding(
                            padding: const EdgeInsets.only(top: 4.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  note.contents,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    color: isDark ? const Color(0xFF64748b) : Colors.grey[700],
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Modified: ${note.dateUpdated.month}/${note.dateUpdated.day}/${note.dateUpdated.year} ${note.dateUpdated.hour.toString().padLeft(2, '0')}:${note.dateUpdated.minute.toString().padLeft(2, '0')}',
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: isDark ? Colors.grey[600] : Colors.grey[500],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          onTap: () => _navigateAndRefresh(context, note),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: Icon(
                                note.favorite ? Icons.favorite : Icons.favorite_border,
                                color: note.favorite ? Colors.red : Colors.grey,
                              ),
                              splashColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onPressed: () async {
                                // Toggle favorite directly using the model and database
                                note.favorite = !note.favorite;
                                await NoteDatabase.instance.updateNote(note);
                                _refreshNotes(); // refresh UI
                              },
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete, color: Colors.grey),
                              splashColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onPressed: () async {
                                await NoteDatabase.instance.deleteNote(note.id!);
                                _refreshNotes();
                              },
                            ),
                          ],
                        ),
                      ));
                    },
                  ),
      ),
    );
  }
}
