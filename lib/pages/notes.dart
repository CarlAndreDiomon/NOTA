import 'package:flutter/material.dart';
import 'package:myflutter/theme_helper.dart';

bool isError = false;

class Notes extends StatelessWidget {
  const Notes({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isDark = context.isDarkMode;

    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        iconTheme: IconThemeData(
          color: isDark ? Color(0xFF64748b) : Color(0xff60a5fa),
        ),
        backgroundColor: isDark ? Colors.grey[900] : Colors.grey[300],
        titleTextStyle: TextStyle(
          color: isDark ? Color(0xFF64748b) : Color(0xff60a5fa),
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
        title: const Text('Nota'),
        actions: [
          IconButton(
            icon: const Icon(Icons.check),
            onPressed: () {
              // Save logic here
            },
            color: isDark ? const Color(0xff64748b) : const Color(0xff60a5fa),
          ),
        ],
      ),
      backgroundColor: Colors.white,
      body: const SafeArea(
        child: Column(children: [TitleInput(), NoteInput()]),
      ),
    );
  }
}

class TitleInput extends StatefulWidget {
  const TitleInput({super.key});

  @override
  State<TitleInput> createState() => _TitleInputState();
}

class _TitleInputState extends State<TitleInput> {
  late TextEditingController _titleController;

  @override
  void initState() {
    super.initState();
    // 1. FETCH LOGIC: When the screen loads, if you are editing an existing note,
    // fetch the title from the database here and put it in the controller.
    // Example: _titleController = TextEditingController(text: myDatabaseTitleText);
    _titleController = TextEditingController();
  }

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark = context.isDarkMode;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        color: isDark ? Colors.black : Colors.white,
        border: Border(
          bottom: BorderSide(
            color: isDark ? Color(0xff1e293b) : Colors.grey[300]!, //slate 800
            width: 1.0,
          ),
        ),
      ),
      child: TextField(
        controller: _titleController,
        style: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: isDark ? Color(0xff64748b) : Colors.black, //slate 500
        ),
        decoration: const InputDecoration(
          hintText: "Enter Title",
          hintStyle: TextStyle(color: Color(0xff64748b)), //slate 500
          border: InputBorder.none,
        ),
      ),
    );
  }
}

class NoteInput extends StatefulWidget {
  const NoteInput({super.key});

  @override
  State<NoteInput> createState() => _NoteInputState();
}

class _NoteInputState extends State<NoteInput> {
  late TextEditingController _noteController;

  @override
  void initState() {
    super.initState();
    // 1. FETCH LOGIC: Fetch the main note body from the database here when
    // the screen first loads.
    // Example: _noteController = TextEditingController(text: myDatabaseNoteBody);
    _noteController = TextEditingController();
  }

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark = context.isDarkMode;

    return Expanded(
      child: Container(
        color: isDark ? Colors.black : Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 5),
        child: TextField(
          controller: _noteController,
          style: const TextStyle(color: Color(0xff64748b)),
          expands: true,
          maxLines: null,
          decoration: InputDecoration(
            border: InputBorder.none,
            hintText: 'Enter Notes',
            hintStyle: TextStyle(color: Color(0xff64748b)), //slate 500
            errorText: isError ? 'Error Text' : null,
          ),
        ),
      ),
    );
  }
}
