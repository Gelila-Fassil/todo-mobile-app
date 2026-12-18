# ADR-001: Riverpod for state management
Status: Accepted

## Context
The todo list is read by the list screen and changed by the edit screen
and the tile (toggle, delete, undo). The theme mode is read by the whole app.

## Options
1. setState + passing data down
2. Riverpod (Notifier)
3. BLoC

## Decision
Riverpod: one `TodosNotifier` and one `ThemeModeNotifier`.

## Consequences
+ shared state across both screens, easy to unit test with ProviderContainer
+ less code than BLoC
- in-memory only: tasks are lost when the app closes (no data layer / repository yet)