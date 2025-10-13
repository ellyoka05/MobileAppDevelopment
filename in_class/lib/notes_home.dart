import 'package:flutter/cupertino.dart';

class NoteEditorPage extends StatefulWidget {
  final String? note;

  const NoteEditorPage({Key? key, this.note}) : super(key: key);

  @override
  State<NoteEditorPage> createState() => _NoteEditorPageState();
  }

  class _NoteEditorPageState extends State<NoteEditorPage> {
    late TextEditingController _controller;

  @override
     void initState() {
       super.initState();
      _controller = TextEditingController(text: widget.note ?? '');
  }

   @override
    void dispose() {
    _controller.dispose();
    super.dispose();
   }

  @override
   Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
       leading: CupertinoButton(
         padding: EdgeInsets.zero,
         child: const Text('Cancel'),
         onPressed: () => Navigator.pop(context),
         ),
         trailing: CupertinoButton(
           padding: EdgeInsets.zero,
           child: const Text(
            'Done',
             style: TextStyle(fontWeight: FontWeight.w600),
          ),
          onPressed: () => Navigator.pop(context, _controller.text),),),
       child: SafeArea(
         child: Padding(
           padding: const EdgeInsets.all(16.0),
           child: CupertinoTextField(
            controller: _controller,
             placeholder: 'Start writing...',
             style: const TextStyle(fontSize: 17),
             maxLines: null,
             expands: true,
             textAlignVertical: TextAlignVertical.top,
            decoration: const BoxDecoration(),
            autofocus: true,
          ),
        ),
      ),
    );
   }
 }