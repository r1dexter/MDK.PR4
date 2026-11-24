import 'package:flutter/material.dart';

class Note {
  const Note({
    required this.id,
    required this.content,
    required this.createdAt,
    this.isImportant = false,
  });

  final String id;
  final String content;
  final DateTime createdAt;
  final bool isImportant;

  Note copyWith({
    String? content,
    bool? isImportant,
  }) {
    return Note(
      id: id,
      content: content ?? this.content,
      createdAt: createdAt,
      isImportant: isImportant ?? this.isImportant,
    );
  }
}

class NotesScreen extends StatefulWidget {
  const NotesScreen({super.key});

  @override
  State<NotesScreen> createState() => _NotesScreenState();
}

class _NotesScreenState extends State<NotesScreen> {
  final _inputController = TextEditingController();
  final List<Note> _notes = [];
  int _nextNoteId = 0;

  @override
  void dispose() {
    _inputController.dispose();
    super.dispose();
  }

  void _saveNote() {
    final content = _inputController.text.trim();
    if (content.isEmpty) return;

    final createdAt = DateTime.now();
    final id = '${createdAt.microsecondsSinceEpoch}-${_nextNoteId++}';
    setState(() {
      _notes.insert(
        0,
        Note(
          id: id,
          content: content,
          createdAt: createdAt,
        ),
      );
    });
    _inputController.clear();
    FocusScope.of(context).unfocus();
  }

  void _showNote(Note note) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Заметка'),
        content: SingleChildScrollView(
          child: SelectableText(note.content),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Закрыть'),
          ),
        ],
      ),
    );
  }

  Future<void> _editNote(Note note) async {
    final updatedContent = await showDialog<String>(
      context: context,
      builder: (_) => _EditNoteDialog(initialContent: note.content),
    );
    if (!mounted || updatedContent == null || updatedContent.isEmpty) return;

    final index = _notes.indexWhere((item) => item.id == note.id);
    if (index == -1) return;
    setState(() {
      _notes[index] = _notes[index].copyWith(content: updatedContent);
    });
    _showSnackBar('Заметка обновлена');
  }

  void _toggleImportant(Note note) {
    final index = _notes.indexWhere((item) => item.id == note.id);
    if (index == -1 || _notes[index].isImportant) return;
    setState(() {
      _notes[index] = _notes[index].copyWith(isImportant: true);
    });
  }

  Future<bool> _confirmDismiss(Note note, DismissDirection direction) async {
    if (direction == DismissDirection.startToEnd && note.isImportant) {
      final index = _notes.indexWhere((item) => item.id == note.id);
      if (index != -1) {
        setState(() {
          _notes[index] = _notes[index].copyWith(isImportant: false);
        });
        _showSnackBar('Восстановлен обычный статус заметки');
      }
    }

    return direction == DismissDirection.endToStart;
  }

  void _deleteNote(Note note) {
    final index = _notes.indexWhere((item) => item.id == note.id);
    if (index == -1) return;

    setState(() => _notes.removeAt(index));
    _showSnackBar('Заметка удалена');
  }

  String _formatDate(DateTime date) {
    final localDate = date.toLocal();
    final day = localDate.day.toString().padLeft(2, '0');
    final month = localDate.month.toString().padLeft(2, '0');
    final year = localDate.year;
    final hour = localDate.hour.toString().padLeft(2, '0');
    final minute = localDate.minute.toString().padLeft(2, '0');
    return '$day.$month.$year, $hour:$minute';
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Заметки'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              TextField(
                controller: _inputController,
                minLines: 2,
                maxLines: 4,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(
                  hintText: 'Введите текст заметки...',
                  alignLabelWithHint: true,
                ),
                onSubmitted: (_) => _saveNote(),
              ),
              const SizedBox(height: 12),
              FilledButton.icon(
                onPressed: _saveNote,
                icon: const Icon(Icons.save_outlined),
                label: const Text('Сохранить'),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: _notes.isEmpty
                    ? Center(
                        child: Text(
                          'Заметок пока нет',
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                      )
                    : ListView.builder(
                        keyboardDismissBehavior:
                            ScrollViewKeyboardDismissBehavior.onDrag,
                        itemCount: _notes.length,
                        itemBuilder: (context, index) {
                          final note = _notes[index];
                          final cardBorderColor = note.isImportant
                              ? Colors.amber.shade700
                              : colorScheme.outlineVariant.withValues(
                                  alpha: 0.45,
                                );

                          return Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: Dismissible(
                              key: ValueKey(note.id),
                              direction: DismissDirection.horizontal,
                              confirmDismiss: (direction) =>
                                  _confirmDismiss(note, direction),
                              background: Container(
                                alignment: Alignment.centerLeft,
                                padding: const EdgeInsets.only(left: 24),
                                decoration: BoxDecoration(
                                  color: Colors.blueGrey.shade100,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Icon(
                                  Icons.star_border,
                                  color: Colors.blueGrey.shade800,
                                ),
                              ),
                              secondaryBackground: Container(
                                alignment: Alignment.centerRight,
                                padding: const EdgeInsets.only(right: 24),
                                decoration: BoxDecoration(
                                  color: colorScheme.error,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Icon(
                                  Icons.delete_outline,
                                  color: colorScheme.onError,
                                ),
                              ),
                              onDismissed: (_) => _deleteNote(note),
                              child: Card(
                                color: note.isImportant
                                    ? Colors.amber.shade50
                                    : null,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20),
                                  side: BorderSide(color: cardBorderColor),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.fromLTRB(
                                    16,
                                    10,
                                    8,
                                    10,
                                  ),
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: GestureDetector(
                                          behavior: HitTestBehavior.opaque,
                                          onTap: () => _showNote(note),
                                          onDoubleTap: () =>
                                              _toggleImportant(note),
                                          onLongPress: () => _editNote(note),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                note.content,
                                                maxLines: 3,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                              const SizedBox(height: 6),
                                              Text(
                                                _formatDate(note.createdAt),
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .bodySmall,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                      if (note.isImportant)
                                        Padding(
                                          padding: const EdgeInsets.only(
                                            left: 4,
                                          ),
                                          child: Icon(
                                            Icons.star,
                                            color: Colors.amber.shade800,
                                          ),
                                        ),
                                      IconButton(
                                        tooltip: 'Редактировать заметку',
                                        onPressed: () => _editNote(note),
                                        icon: const Icon(
                                          Icons.edit_outlined,
                                        ),
                                      ),
                                      IconButton(
                                        tooltip: 'Удалить заметку',
                                        onPressed: () => _deleteNote(note),
                                        icon: Icon(
                                          Icons.delete_outline,
                                          color: colorScheme.error,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EditNoteDialog extends StatefulWidget {
  const _EditNoteDialog({required this.initialContent});

  final String initialContent;

  @override
  State<_EditNoteDialog> createState() => _EditNoteDialogState();
}

class _EditNoteDialogState extends State<_EditNoteDialog> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialContent);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Редактировать заметку'),
      content: TextField(
        controller: _controller,
        autofocus: true,
        minLines: 2,
        maxLines: 5,
        textCapitalization: TextCapitalization.sentences,
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Отмена'),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(_controller.text.trim()),
          child: const Text('Сохранить'),
        ),
      ],
    );
  }
}
