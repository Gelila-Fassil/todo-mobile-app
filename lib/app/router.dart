import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../features/todos/presentation/todo_detail_screen.dart';
import '../features/todos/presentation/todo_list_screen.dart';

CustomTransitionPage<void> _slideUp(GoRouterState state, Widget child) {
  return CustomTransitionPage<void>(
    key: state.pageKey,
    child: child,
    transitionDuration: const Duration(milliseconds: 300),
    transitionsBuilder: (context, animation, secondary, child) {
      final slide = Tween<Offset>(
        begin: const Offset(0, 1),
        end: Offset.zero,
      ).chain(CurveTween(curve: Curves.easeOutCubic)).animate(animation);
      return SlideTransition(position: slide, child: child);
    },
  );
}

final router = GoRouter(
  routes: [
    GoRoute(path: '/', builder: (context, state) => const TodoListScreen()),
    GoRoute(
      path: '/todo/new',
      pageBuilder: (context, state) =>
          _slideUp(state, const TodoDetailScreen()),
    ),
    GoRoute(
      path: '/todo/:id',
      pageBuilder: (context, state) => _slideUp(
        state,
        TodoDetailScreen(todoId: state.pathParameters['id']),
      ),
    ),
  ],
);
