# Todo App (Flutter)

A 2-screen todo list app built for SE331 Mobile Application Development.

**Demo video (1 min):** [Watch on Loom](https://www.loom.com/share/6fd01577748b444880a7d7b88c86cb01)

## Screens
1. **Todo List** (`/`): shows all todos with a checkbox, title and due date (if set).
   Tap the checkbox to mark done (title is struck through). Tap a todo to open it.
   Delete icon (or swipe) removes a todo, with an **Undo** option.
   The + button adds a todo. An empty list shows a message and an
   "Add your first todo" button.
2. **Todo Detail** (`/todo/:id` and `/todo/new`): title (required), note (optional) and due date
   (optional, `showDatePicker`). Save is disabled while the title is empty.
   Existing todos have a Delete button. An id that does not exist shows "Todo not found".

## Course concepts used
- **Theme:** Material 3 theme from one seed colour (`ColorScheme.fromSeed`), light and dark
  `ThemeData`, a theme toggle (`ThemeMode`), and spacing tokens (`AppSpacing`).
- **Routing and navigation:** `go_router` with routes `/`, `/todo/new` and `/todo/:id`;
  `context.push` to open the detail screen and `context.pop` to return.
- **Animation:** `AnimatedSwitcher` (theme icon, list/empty state), animated strike-through
  (`AnimatedDefaultTextStyle`), fade/slide-in for new tiles, and a slide-up page transition.
  Animations are skipped when the device has "remove animations" turned on.
- **State management:** Riverpod (`Notifier` and `NotifierProvider`) for the todo list and
  the theme mode. Widgets use `ref.watch` to draw and `ref.read` to act.

## Project structure

lib/
  main.dart
  app/ theme, router, spacing, motion, theme mode provider
  features/todos/
    domain/ Todo entity (pure Dart, immutable, copyWith)
    presentation/ notifier, list screen, detail screen, todo tile
docs/adr/ 001-state-management.md (why Riverpod)
test/ notifier unit test

The app keeps data in memory only (no database), so todos are lost when the app closes.
This decision is recorded in the ADR.

## Run

flutter pub get
flutter run

Run the tests with `flutter test`. Built with Flutter 3.19.3.

## AI usage
I used Claude (Anthropic) as a tutor for this assignment.
It helped me set up the Android emulator and plan the project structure and draft some of the code. 
i ran and tested every feature, fixed my environment problems, and recorded the video.

**Justification:** I used AI to learn Riverpod and go_router faster and to debug my
setup errors (Java/Gradle and emulator issues). I reviewed the codes that are given by the ai, tested it on an emulator, and can explain how it works.