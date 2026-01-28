import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';

import 'core/theme.dart';
import 'models/note.dart';
// ← MUST import the generated file
import 'providers/notes_provider.dart';
import 'screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Hive with app documents directory
  final appDir = await getApplicationDocumentsDirectory();
  await Hive.initFlutter(appDir.path);

  // Register the generated adapter
  Hive.registerAdapter(NoteAdapter()); // ← this line must be present

  // Open the box
  await Hive.openBox<Note>('notes');

  runApp(
    ChangeNotifierProvider(
      create: (_) => NotesProvider(),
      child: const NoteHiveApp(),
    ),
  );
}

class NoteHiveApp extends StatelessWidget {
  const NoteHiveApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Note Hive',
      debugShowCheckedModeBanner: false,
      theme: noteHiveTheme,
      home: const HomeScreen(),
    );
  }
}
