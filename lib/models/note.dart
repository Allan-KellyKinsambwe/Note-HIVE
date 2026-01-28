import 'package:hive/hive.dart';

part 'note.g.dart';

@HiveType(typeId: 0)
class Note extends HiveObject {
  @HiveField(0)
  String? id; // Will be set to Hive's generated key as string

  @HiveField(1)
  String? title;

  @HiveField(2)
  String? content;

  @HiveField(3)
  DateTime? createdAt;

  @HiveField(4)
  DateTime? updatedAt;

  @HiveField(5)
  bool? isPinned;

  @HiveField(6)
  String? category;

  @HiveField(7)
  String? imagePath; // local file path

  // Constructor with safe defaults — prevents null values in practice
  Note({
    this.id,
    String? title,
    String? content,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isPinned,
    String? category,
    this.imagePath,
  }) : title = title ?? '',
       content = content ?? '',
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now(),
       isPinned = isPinned ?? false,
       category = category ?? 'Personal';

  // Optional: convenience getters for UI (non-null access)
  String get displayTitle => title ?? 'Untitled';
  String get displayContent => content ?? 'No content yet...';
  String get displayCategory => category ?? 'Personal';
  bool get isPinnedSafe => isPinned ?? false;
}
