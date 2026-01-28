# Note Hive 🐝✨

Note Hive 🐝✨

A beautiful, offline-first notes app built with Flutter and Hive.
Modern dark theme, markdown support, image attachments, categories, pinning, multi-select delete, and smooth live updates.

<p align="center">
  <img src="screenshots/1.png" alt="Note Hive Home Screen" width="32%" />
  <img src="screenshots/2.png" alt="Note Editor - Write Mode" width="32%" />
  <img src="screenshots/3.png" alt="Note Editor - Preview Mode" width="32%" />
</p>

<p align="center">
  <i>Home screen • Editor (writing) • Editor (markdown preview)</i>
</p>

Features
- Completely offline – powered by Hive (fast, lightweight NoSQL)
- Modern glassmorphism dark theme
- Markdown editing + live preview
- Image attachments (gallery picker + local storage)
- Categories (Personal, Work, Ideas, Study, Quotes)
- Pin important notes (always shown first)
- Search by title/content
- Multi-select notes → bulk delete
- Live updates using Hive box listener
- Clean architecture (Provider + services + models)

Screenshots (described – add actual images in repo if desired)
Home screen: shows list of notes, pinned at top, category chips, search bar
Editor screen: title field, category dropdown, markdown text area or preview, image preview + picker button

Getting Started
Prerequisites
- Flutter SDK ≥ 3.24.x
- Dart ≥ 3.5.x

Installation
1. Clone the repository
   git clone https://github.com/yourusername/note_hive.git
   cd note_hive

2. Get dependencies
   flutter pub get

3. Generate Hive adapters (only needed after model changes)
   dart run build_runner build --delete-conflicting-outputs

4. Run the app
   flutter run

Project Structure
lib/
├── core/               # Theme, constants
├── models/             # Hive models + adapters
├── services/           # Hive service layer
├── providers/          # State management (Provider)
├── screens/            # UI screens
├── widgets/            # Reusable components
└── main.dart

Tech Stack
- Flutter 3.x
- Hive & hive_flutter (local storage)
- Provider (state management)
- image_picker (gallery access)
- path_provider (file paths)
- flutter_markdown (markdown rendering)

License
MIT License
See LICENSE file for details (create one if missing).

Built with love in Jinja, Uganda

Happy noting! 🐝