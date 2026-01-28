import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/note.dart';
import '../services/hive_service.dart';

class NotesProvider extends ChangeNotifier {
  final _service = HiveService();

  List<Note> _notes = [];
  String _searchQuery = '';
  String _selectedCategory = 'All';
  List<Note> _selectedNotes = [];

  List<Note> get notes => _notes;
  String get searchQuery => _searchQuery;
  String get selectedCategory => _selectedCategory;
  bool get isMultiSelectMode => _selectedNotes.isNotEmpty;
  List<Note> get selectedNotes => _selectedNotes;

  NotesProvider() {
    _loadNotes();
    // Listen to box changes for live updates (add, update, delete anywhere)
    Hive.box<Note>('notes').listenable().addListener(_loadNotes);
  }

  void _loadNotes() {
    _notes = _service.getAllNotes();
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query.trim().toLowerCase();
    notifyListeners();
  }

  void setCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  void toggleSelect(Note note) {
    if (_selectedNotes.contains(note)) {
      _selectedNotes.remove(note);
    } else {
      _selectedNotes.add(note);
    }
    notifyListeners();
  }

  void clearSelection() {
    _selectedNotes.clear();
    notifyListeners();
  }

  List<Note> get filteredNotes {
    var list = _notes;

    // Category filter
    if (_selectedCategory != 'All') {
      list = list
          .where((n) => (n.category ?? 'Personal') == _selectedCategory)
          .toList();
    }

    // Search filter (safe null handling)
    if (_searchQuery.isNotEmpty) {
      list = list.where((n) {
        final title = (n.title ?? '').toLowerCase();
        final content = (n.content ?? '').toLowerCase();
        return title.contains(_searchQuery) || content.contains(_searchQuery);
      }).toList();
    }

    return list;
  }

  /// Create a new note
  Future<void> create(Note note) async {
    await _service.createNote(note);
    // No need to manually add — listener will call _loadNotes()
  }

  /// Update an existing note
  Future<void> update(Note note) async {
    await _service.updateNote(note);
    // Listener handles refresh
  }

  /// Delete a single note
  Future<void> delete(Note note) async {
    await _service.deleteNote(note);
  }

  /// Bulk delete selected notes
  Future<void> bulkDelete() async {
    if (_selectedNotes.isEmpty) return;
    await _service.deleteMultiple(_selectedNotes);
    clearSelection();
  }

  /// Toggle pin status of a note
  Future<void> togglePin(Note note) async {
    note.isPinned = !(note.isPinned ?? false);
    note.updatedAt = DateTime.now(); // bump timestamp for sorting
    await update(note);
    // Sorting will update automatically via listener
  }

  @override
  void dispose() {
    Hive.box<Note>('notes').listenable().removeListener(_loadNotes);
    super.dispose();
  }
}
