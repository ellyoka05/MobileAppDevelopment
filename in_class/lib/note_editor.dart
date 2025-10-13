import 'package:flutter/cupertino.dart';
import 'note_editor.dart';
import 'notes_home.dart';

class NotesHomePage extends StatefulWidget {
   const NotesHomePage({Key? key}) : super(key: key);

  @override
   State<NotesHomePage> createState() => _NotesHomePageState();
 }

 class _NotesHomePageState extends State<NotesHomePage> {
   List<String> notes = [];

  void _addNote() async {
     final result = await Navigator.push(
     context,
      CupertinoPageRoute(
         builder: (context) => const NoteEditorPage(),
       ),
    );

    if (result != null && result.toString().trim().isNotEmpty) {
      setState(() {
       notes.insert(0, result);
      });
    }
   }

  void _editNote(int index) async {
    final result = await Navigator.push(
      context,
       CupertinoPageRoute(
        builder: (context) => NoteEditorPage(note: notes[index]),
      ),
    );

     if (result != null) {
     setState(() {
         notes[index] = result;
      });
    }
  }

   void _deleteNote(int index) {
     showCupertinoDialog(
      context: context,
       builder: (context) => CupertinoAlertDialog(
        title: const Text('Delete Note'),
         content: const Text('Are you sure?'),
        actions: [
           CupertinoDialogAction(
             child: const Text('Cancel'),
             onPressed: () => Navigator.pop(context),
          ),
           CupertinoDialogAction(
             isDestructiveAction: true,
            onPressed: () {
               Navigator.pop(context);
              setState(() {
                 notes.removeAt(index);
              });
             },
            child: const Text('Delete'),
           ),
        ],
       ),
    );
   }

   @override
   Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        middle: const Text('Notes'),
         trailing: CupertinoButton(
           padding: EdgeInsets.zero,
          child: const Icon(CupertinoIcons.add),
           onPressed: _addNote,
        ),
      ),
      child: notes.isEmpty
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                 children: [
                   Icon(
                    CupertinoIcons.doc_text,
                     size: 80,
                   color: CupertinoColors.systemGrey,
                   ),
                  SizedBox(height: 16),
                   Text(
                     'No notes yet',
                     style: TextStyle(
                      fontSize: 20,
                      color: CupertinoColors.systemGrey,
                    ),
                  ),
                   SizedBox(height: 8),
                  Text(
                    'Tap + to create one',
                    style: TextStyle(
                       fontSize: 14,
                       color: CupertinoColors.systemGrey2,
                    ),
                  ),
                ],
               ),
            )
           : ListView.builder(
              itemCount: notes.length,
              itemBuilder: (context, index) {
                final note = notes[index];
                 final lines = note.split('\n');
                 final title = lines.first;
                 final preview = lines.length > 1 ? lines.skip(1).join(' ') : '';

               return CupertinoContextMenu(
                   actions: [
                     CupertinoContextMenuAction(
                      child: const Text('Edit'),
                       onPressed: () {
                       Navigator.pop(context);
                        _editNote(index);
                      },
                    ),
                    CupertinoContextMenuAction(
                       isDestructiveAction: true,
                      child: const Text('Delete'),
                      onPressed: () {
                        Navigator.pop(context);
                         _deleteNote(index);
                      },
                    ),
                  ],
                 child: Container(
                    decoration: BoxDecoration(
                      color: CupertinoColors.systemBackground,
                       border: Border(
                        bottom: BorderSide(
                           color: CupertinoColors.separator.resolveFrom(context),
                           width: 0.5,
                         ),
                      ),
                     ),
                    child: CupertinoListTile(
                      padding: const EdgeInsets.all(16),
                      title: Text(
                        title.isEmpty ? 'Untitled' : title,
                         style: const TextStyle(
                          fontWeight: FontWeight.w600,
                         fontSize: 17,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                       ),
                       subtitle: preview.isNotEmpty
                           ? Padding(
                              padding: const EdgeInsets.only(top: 4),
                                 child: Text(
                                 preview,
                                 maxLines: 2,
                                 overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                 color: CupertinoColors.systemGrey,
                                  fontSize: 15,
                                ),
                               ),
                            )
                          : null,
                     onTap: () => _editNote(index),
                      trailing: const CupertinoListTileChevron(),
                     ),
                   ),
                );
              },
             ),
     );
   }
 }