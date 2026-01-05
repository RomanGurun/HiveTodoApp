import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../models/todo_model.dart';
import '../repositories/todo_repository.dart';
import '../services/api_service.dart';
import '../services/hive_service.dart';

// Dependency Providers
final todoRepositoryProvider = Provider((ref) => TodoRepository(ApiService(), HiveService()));

// The Main Notifier
final todoProvider = NotifierProvider<TodoNotifier, List<Todo>>(TodoNotifier.new);

class TodoNotifier extends Notifier<List<Todo>> {
  @override
  List<Todo> build() => [];

  // BUSINESS LOGIC: Initial Load from Repository
  Future<void> fetchTodos() async {
    state = await ref.read(todoRepositoryProvider).getTodos();
  }

  // BUSINESS LOGIC: Add or Edit Logic
  void upsertTodo({String? id, required String title, required String subtitle}) async {
    final repo = ref.read(todoRepositoryProvider);
    if (id == null) {
      // Create New
      final newTodo = Todo(id: const Uuid().v4(), title: title, subtitle: subtitle);
      state = [...state, newTodo]; // Optimistic UI update
      await repo.saveTodo(newTodo);
    } else {
      // Edit Existing
      state = [for (final t in state) if (t.id == id) t.copyWith(title: title, subtitle: subtitle) else t];
      final updated = state.firstWhere((t) => t.id == id);
      await repo.saveTodo(updated);
    }
  }


  // BUSINESS LOGIC: Status Management (Completed/Pending)
  void toggleStatus(String id) async {
    state = [for (final t in state) if (t.id == id) t.copyWith(isCompleted: !t.isCompleted) else t];
    await ref.read(todoRepositoryProvider).saveTodo(state.firstWhere((t) => t.id == id));
  }

  void removeTodo(String id) async {
    state = state.where((t) => t.id != id).toList();
    await ref.read(todoRepositoryProvider).deleteTodo(id);
  }
}