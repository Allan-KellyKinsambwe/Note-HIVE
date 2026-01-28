import 'package:hive/hive.dart';
import '../models/note.dart';

class HiveService {
  static const String boxName = 'notes';

  // Lazy box getter
  Box<Note> get box => Hive.box<Note>(boxName);

  /// Get all notes sorted properly:
  /// 1. Pinned notes first
  /// 2. Within each group: newest updatedAt first
  List<Note> getAllNotes() {
    final notes = box.values.toList();

    notes.sort((a, b) {
      // Safe null handling for isPinned (treat null as false/unpinned)
      final aPinned = a.isPinned ?? false;
      final bPinned = b.isPinned ?? false;

      if (aPinned != bPinned) {
        return aPinned ? -1 : 1; // pinned notes come first (smaller index)
      }

      // Safe null handling for updatedAt (treat null as very old date)
      final aTime = a.updatedAt ?? DateTime(2000);
      final bTime = b.updatedAt ?? DateTime(2000);

      return bTime.compareTo(aTime); // newer first
    });

    return notes;
  }

  /// Create a new note → returns the saved instance with id set
  Future<Note> createNote(Note note) async {
    final key = await box.add(note);
    note.id = key.toString();
    await note.save();
    return note;
  }

  /// Update an existing note (must have key)
  Future<void> updateNote(Note note) async {
    if (note.key == null) {
      throw ArgumentError(
        'Cannot update a note without a key. Use createNote() for new notes.',
      );
    }
    await note.save();
  }

  /// Delete a single note
  Future<void> deleteNote(Note note) async {
    if (note.key == null) return;
    await note.delete();
  }

  /// Bulk delete multiple notes
  Future<void> deleteMultiple(List<Note> notes) async {
    if (notes.isEmpty) return;

    final keys = notes.map((note) => note.key).whereType<dynamic>().toList();

    if (keys.isNotEmpty) {
      await box.deleteAll(keys);
    }
  }

  /// Clear entire box (useful for reset / testing)
  Future<void> clearAll() async {
    await box.clear();
  }

  /// Check if the box is open
  bool get isBoxOpen => Hive.isBoxOpen(boxName);
}
