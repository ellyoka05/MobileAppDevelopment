import 'package:flutter/cupertino.dart';
import 'note_editor.dart';
import 'notes_home.dart';

void main() {
  runApp(const NotesApp());
}

class NotesApp extends StatelessWidget {
  const NotesApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const CupertinoApp(
      title: 'Notes',
      home: NotesHomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}
