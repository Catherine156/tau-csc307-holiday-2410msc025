import 'package:material_ui/material_ui.dart';
import '../models/note.dart';

class EditNoteScreen extends StatefulWidget {
  const EditNoteScreen({super.key, this.note});

  final Note? note; // empty when adding a new note

  @override
  State<EditNoteScreen> createState() => _EditNoteScreenState();
}

class _EditNoteScreenState extends State<EditNoteScreen> {
  late final titleController = TextEditingController(text: widget.note?.title);
  late final bodyController = TextEditingController(text: widget.note?.body);
  String message = '';

  void save() {
    final title = titleController.text.trim();
    if (title.isEmpty) {
      setState(() => message = 'Please enter a title');
      return;
    }
    Navigator.pop(
      context,
      Note(
        title: title,
        body: bodyController.text.trim(),
        time: DateTime.now(),
        isPinned: widget.note?.isPinned ?? false,
        isDone: widget.note?.isDone ?? false,
      ),
    );
  }

  @override
  void dispose() {
    titleController.dispose();
    bodyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.note == null ? 'New Note' : 'Edit Note'),
      ),
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              TextField(
                controller: titleController,
                decoration: const InputDecoration(
                  labelText: 'Title',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: bodyController,
                maxLines: 8,
                decoration: const InputDecoration(
                  labelText: 'Write your note',
                  alignLabelWithHint: true,
                  border: OutlineInputBorder(),
                ),
              ),
              Text(message, style: const TextStyle(color: Colors.red)),
              const SizedBox(height: 8),
              FilledButton(onPressed: save, child: const Text('Save note')),
            ],
          ),
        ),
      ),
    );
  }
}
