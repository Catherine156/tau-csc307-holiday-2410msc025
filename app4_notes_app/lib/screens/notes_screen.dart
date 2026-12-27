import 'package:material_ui/material_ui.dart';
import '../models/note.dart';
import '../services/note_storage.dart';
import 'edit_note_screen.dart';

class NotesScreen extends StatefulWidget {
  const NotesScreen({super.key});

  @override
  State<NotesScreen> createState() => _NotesScreenState();
}

class _NotesScreenState extends State<NotesScreen> {
  final storage = NoteStorage();
  List<Note> notes = [];
  String search = '';
  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadNotes();
  }

  Future<void> loadNotes() async {
    final saved = await storage.load();
    setState(() {
      notes = saved;
      loading = false;
    });
  }

  // Makes a change, redraws the screen, then saves
  void change(VoidCallback action) {
    setState(action);
    storage.save(notes);
  }

  List<Note> get shown {
    final query = search.toLowerCase();
    final found = notes
        .where((n) =>
    n.title.toLowerCase().contains(query) ||
        n.body.toLowerCase().contains(query))
        .toList();
    return [
      ...found.where((n) => n.isPinned),
      ...found.where((n) => !n.isPinned),
    ];
  }

  Future<void> openNote([Note? note]) async {
    final result = await Navigator.push<Note>(
      context,
      MaterialPageRoute(builder: (context) => EditNoteScreen(note: note)),
    );
    if (result == null) return;
    change(() {
      if (note == null) {
        notes.insert(0, result);
      } else {
        notes[notes.indexOf(note)] = result;
      }
    });
  }

  String dateText(DateTime t) =>
      '${t.day}/${t.month}/${t.year}  ${t.hour}:${t.minute.toString().padLeft(2, '0')}';

  Widget noteCard(Note note) {
    return Card(
      color: note.isPinned ? Colors.orange.shade100 : Colors.white,
      child: ListTile(
        onTap: () => openNote(note),
        leading: Checkbox(
          value: note.isDone,
          onChanged: (value) => change(() => note.isDone = value!),
        ),
        title: Text(
          note.title,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            decoration: note.isDone ? TextDecoration.lineThrough : null,
          ),
        ),
        subtitle: Text(
          '${note.body}\n${dateText(note.time)}',
          maxLines: 3,
          overflow: TextOverflow.ellipsis,
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: Icon(
                note.isPinned ? Icons.push_pin : Icons.push_pin_outlined,
              ),
              onPressed: () => change(() => note.isPinned = !note.isPinned),
            ),
            IconButton(
              icon: const Icon(Icons.delete_outline),
              onPressed: () => change(() => notes.remove(note)),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final list = shown;

    return Scaffold(
      appBar: AppBar(title: const Text('My Notes')),
      floatingActionButton: loading
          ? null
          : FloatingActionButton.extended(
        onPressed: () => openNote(),
        icon: const Icon(Icons.add),
        label: const Text('New note'),
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: TextField(
                  onChanged: (value) => setState(() => search = value),
                  decoration: InputDecoration(
                    hintText: 'Search notes',
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: list.isEmpty
                    ? const Center(child: Text('No notes to show'))
                    : ListView.builder(
                  padding:
                  const EdgeInsets.fromLTRB(16, 0, 16, 90),
                  itemCount: list.length,
                  itemBuilder: (context, index) =>
                      noteCard(list[index]),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}