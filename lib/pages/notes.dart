import 'package:flutter/material.dart';
import 'package:top_snackbar_flutter/top_snack_bar.dart';
import 'package:nota/theme_helper.dart';
import 'package:nota/database/models/note.dart';
import 'package:nota/database/services/note_database.dart';

class Notes extends StatefulWidget {
  final Note? note;

  const Notes({super.key, this.note});

  @override
  State<Notes> createState() => _NotesState();
}

class _NotesState extends State<Notes> {
  late TextEditingController _titleController;
  late TextEditingController _noteController;
  bool _isError = false;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.note?.title ?? '');
    _noteController = TextEditingController(text: widget.note?.contents ?? '');
  }

  @override
  void dispose() {
    _titleController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _saveNote() async {
    final title = _titleController.text.trim();
    final contents = _noteController.text.trim();

    if (title.isEmpty || contents.isEmpty) {
      showTopSnackBar(
        Overlay.of(context),
        Material(
          color: Colors.transparent,
          child: Align(
            alignment: Alignment.topCenter,
            child: Container(
              margin: const EdgeInsets.only(top: 10),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.redAccent,
                borderRadius: BorderRadius.circular(20),
                boxShadow: const [
                  BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2))
                ],
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.error_outline, color: Colors.white, size: 18),
                  SizedBox(width: 8),
                  Text(
                    'Title and contents cannot be empty.',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
      setState(() => _isError = true);
      return;
    }

    setState(() => _isError = false);
    final now = DateTime.now();

    try {
      if (widget.note == null) {
        // Create new note
        final newNote = Note(
          title: title,
          contents: contents,
          dateCreated: now,
          dateUpdated: now,
        );
        await NoteDatabase.instance.addNote(newNote);
      } else {
        // Update existing note
        widget.note!.title = title;
        widget.note!.contents = contents;
        widget.note!.dateUpdated = now;
        await NoteDatabase.instance.updateNote(widget.note!);
      }

      if (mounted) {
        showTopSnackBar(
          Overlay.of(context),
          Material(
            color: Colors.transparent,
            child: Align(
              alignment: Alignment.topCenter,
              child: Container(
                margin: const EdgeInsets.only(top: 10),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: BoxDecoration(
                  color: const Color(0xff4ade80),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: const [
                    BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2))
                  ],
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.check_circle, color: Colors.white, size: 18),
                    SizedBox(width: 8),
                    Text(
                      'Note saved successfully!',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          displayDuration: const Duration(milliseconds: 1000),
          animationDuration: const Duration(milliseconds: 250),
          reverseAnimationDuration: const Duration(milliseconds: 250),
          curve: Curves.easeOutCirc,
        );
        // Return true to signal that a change was made and list needs to refresh.
        Navigator.pop(context, true);
      }
    } catch (e) {
      if (mounted) {
        showTopSnackBar(
          Overlay.of(context),
          Material(
            color: Colors.transparent,
            child: Align(
              alignment: Alignment.topCenter,
              child: Container(
                margin: const EdgeInsets.only(top: 10),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: BoxDecoration(
                  color: Colors.redAccent,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: const [
                    BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2))
                  ],
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.error_outline, color: Colors.white, size: 18),
                    const SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        'Error saving data: $e',
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark = context.isDarkMode;

    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        iconTheme: IconThemeData(
          color: isDark ? const Color(0xFF64748b) : const Color(0xff60a5fa),
        ),
        backgroundColor: isDark ? Color(0xff030712) : Colors.grey[300],
        scrolledUnderElevation: 0,
        titleTextStyle: TextStyle(
          color: isDark ? const Color(0xFF64748b) : const Color(0xff60a5fa),
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
        title: const Text('Nota'),
        actions: [
          IconButton(
            icon: const Icon(Icons.check),
            splashColor: Colors.transparent,
            highlightColor: Colors.transparent,
            onPressed: _saveNote,
            color: isDark ? const Color(0xff64748b) : const Color(0xff60a5fa),
          ),
        ],
      ),
      backgroundColor: isDark ? Colors.black : Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            TitleInput(
              controller: _titleController,
              dateUpdated: widget.note?.dateUpdated,
            ),
            NoteInput(controller: _noteController, isError: _isError),
          ],
        ),
      ),
    );
  }
}

class TitleInput extends StatelessWidget {
  final TextEditingController controller;
  final DateTime? dateUpdated;

  const TitleInput({
    super.key,
    required this.controller,
    this.dateUpdated,
  });

  @override
  Widget build(BuildContext context) {
    final bool isDark = context.isDarkMode;

    return Container(
      padding: const EdgeInsets.only(left: 10, right: 10, top: 10, bottom: 4),
      decoration: BoxDecoration(
        color: isDark ? Colors.black : Colors.white,
        border: Border(
          bottom: BorderSide(
            color: isDark ? const Color(0xff1e293b) : Colors.grey[300]!,
            width: 1.0,
          ),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            controller: controller,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: isDark ? const Color(0xff64748b) : Colors.black,
            ),
            decoration: const InputDecoration(
              isDense: true,
              contentPadding: EdgeInsets.only(top: 8, bottom: 0),
              hintText: "Enter Title",
              hintStyle: TextStyle(color: Color(0xff64748b)),
              border: InputBorder.none,
            ),
          ),
          if (dateUpdated != null)
            Align(
              alignment: Alignment.centerRight,
              child: Text(
                'Modified: ${dateUpdated!.month}/${dateUpdated!.day}/${dateUpdated!.year} ${dateUpdated!.hour.toString().padLeft(2, '0')}:${dateUpdated!.minute.toString().padLeft(2, '0')}',
                style: TextStyle(
                  fontSize: 11,
                  color: isDark ? Colors.grey[600] : Colors.grey[500],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class NoteInput extends StatelessWidget {
  final TextEditingController controller;
  final bool isError;
  const NoteInput({super.key, required this.controller, required this.isError});

  @override
  Widget build(BuildContext context) {
    final bool isDark = context.isDarkMode;

    return Expanded(
      child: Container(
        color: isDark ? Colors.black : Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 5),
        child: TextField(
          controller: controller,
          style: const TextStyle(color: Color(0xff64748b)),
          expands: true,
          maxLines: null,
          decoration: const InputDecoration(
            border: InputBorder.none,
            hintText: 'Enter Notes',
            hintStyle: TextStyle(color: Color(0xff64748b)),
          ),
        ),
      ),
    );
  }
}
