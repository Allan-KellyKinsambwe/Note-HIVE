import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';
import '../models/note.dart';
import '../providers/notes_provider.dart';

class NoteEditScreen extends StatefulWidget {
  final Note? note;

  const NoteEditScreen({super.key, this.note});

  @override
  State<NoteEditScreen> createState() => _NoteEditScreenState();
}

class _NoteEditScreenState extends State<NoteEditScreen> {
  late TextEditingController _titleController;
  late TextEditingController _contentController;

  late String _selectedCategory;
  String? _imagePath;
  File? _pickedImageFile;

  bool _isPreviewMode = false;

  final List<String> _availableCategories = [
    'Personal',
    'Work',
    'Ideas',
    'Study',
    'Quotes',
  ];

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.note?.title ?? '');
    _contentController = TextEditingController(
      text: widget.note?.content ?? '',
    );
    _selectedCategory = widget.note?.category ?? 'Personal';
    _imagePath = widget.note?.imagePath;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);

    if (picked == null) return;

    setState(() {
      _pickedImageFile = File(picked.path);
    });
  }

  Future<String?> _saveImageToAppDir() async {
    if (_pickedImageFile == null) return _imagePath;

    final appDir = await getApplicationDocumentsDirectory();
    final extension = _pickedImageFile!.path.split('.').last;
    final fileName =
        'note_image_${DateTime.now().millisecondsSinceEpoch}.$extension';
    final destination = File('${appDir.path}/$fileName');

    await _pickedImageFile!.copy(destination.path);
    return destination.path;
  }

  Future<void> _saveNote() async {
    final provider = context.read<NotesProvider>();
    final now = DateTime.now();

    final savedImagePath = await _saveImageToAppDir();

    final updatedNote = Note(
      id: widget.note?.id,
      title: _titleController.text.trim(),
      content: _contentController.text.trim(),
      createdAt: widget.note?.createdAt ?? now,
      updatedAt: now,
      isPinned: widget.note?.isPinned ?? false,
      category: _selectedCategory,
      imagePath: savedImagePath,
    );

    if (widget.note == null) {
      await provider.create(updatedNote);
    } else {
      await provider.update(updatedNote);
    }

    if (mounted) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.note == null ? 'New Note' : 'Edit Note'),
        actions: [
          IconButton(
            icon: Icon(
              _isPreviewMode ? Icons.edit_rounded : Icons.visibility_rounded,
            ),
            tooltip: _isPreviewMode ? 'Edit' : 'Preview',
            onPressed: () => setState(() => _isPreviewMode = !_isPreviewMode),
          ),
          IconButton(
            icon: const Icon(Icons.save_rounded),
            tooltip: 'Save',
            onPressed: _saveNote,
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Title field
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
              child: TextField(
                controller: _titleController,
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600),
                decoration: const InputDecoration(
                  hintText: 'Title',
                  border: InputBorder.none,
                ),
                textCapitalization: TextCapitalization.sentences,
              ),
            ),

            // Category dropdown
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: DropdownButton<String>(
                value: _selectedCategory,
                isExpanded: true,
                items: _availableCategories
                    .map(
                      (cat) => DropdownMenuItem(value: cat, child: Text(cat)),
                    )
                    .toList(),
                onChanged: (value) {
                  if (value != null) setState(() => _selectedCategory = value);
                },
              ),
            ),

            const Divider(height: 12),

            // Content editor / preview
            Expanded(
              child: _isPreviewMode
                  ? Padding(
                      padding: const EdgeInsets.all(16),
                      child: Markdown(
                        data: _contentController.text.trim().isEmpty
                            ? '*Nothing to preview yet…*'
                            : _contentController.text,
                        styleSheet: MarkdownStyleSheet(
                          p: const TextStyle(fontSize: 16, height: 1.5),
                          h1: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                          h2: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                          blockquote: const TextStyle(color: Colors.grey),
                        ),
                      ),
                    )
                  : Padding(
                      padding: const EdgeInsets.all(16),
                      child: TextField(
                        controller: _contentController,
                        maxLines: null,
                        style: const TextStyle(fontSize: 16, height: 1.5),
                        decoration: const InputDecoration(
                          hintText:
                              'Write your note here...\n\nSupports markdown:\n# Heading\n**bold** *italic* [link](url)',
                          border: InputBorder.none,
                        ),
                        textCapitalization: TextCapitalization.sentences,
                      ),
                    ),
            ),

            // Image preview
            if (_pickedImageFile != null || _imagePath != null) ...[
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: _pickedImageFile != null
                      ? Image.file(
                          _pickedImageFile!,
                          height: 180,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        )
                      : Image.file(
                          File(_imagePath!),
                          height: 180,
                          width: double.infinity,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) =>
                              const Center(
                                child: Icon(
                                  Icons.broken_image_rounded,
                                  size: 80,
                                  color: Colors.grey,
                                ),
                              ),
                        ),
                ),
              ),
            ],

            // Image picker button
            Padding(
              padding: const EdgeInsets.all(16),
              child: OutlinedButton.icon(
                icon: const Icon(Icons.image_rounded),
                label: const Text('Add / Change Image'),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(48),
                ),
                onPressed: _pickImage,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
