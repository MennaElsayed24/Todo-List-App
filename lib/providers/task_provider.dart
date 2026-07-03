// lib/providers/task_provider.dart

import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../models/task_model.dart';
import '../services/task_service.dart';

enum FilterType { all, active, completed }

class TaskProvider extends ChangeNotifier {
  final TaskService _taskService = TaskService();
  final Uuid _uuid = const Uuid();

  List<Task> _tasks = [];
  FilterType _filter = FilterType.all;
  bool _isLoading = false;
  String _searchQuery = '';

  // --- Undo delete support ---
  Task? _lastDeletedTask;

  List<Task> get tasks => _filteredTasks;
  FilterType get filter => _filter;
  bool get isLoading => _isLoading;
  String get searchQuery => _searchQuery;

  int get totalTasks => _tasks.length;
  int get completedTasks => _tasks.where((t) => t.isCompleted).length;
  int get pendingTasks => _tasks.where((t) => !t.isCompleted).length;
  double get completionRate =>
      _tasks.isEmpty ? 0.0 : completedTasks / _tasks.length;

  List<Task> get _filteredTasks {
    List<Task> filtered = _tasks;

    switch (_filter) {
      case FilterType.active:
        filtered = filtered.where((t) => !t.isCompleted).toList();
        break;
      case FilterType.completed:
        filtered = filtered.where((t) => t.isCompleted).toList();
        break;
      case FilterType.all:
        break;
    }

    if (_searchQuery.isNotEmpty) {
      filtered = filtered
          .where((t) =>
      t.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          t.description.toLowerCase().contains(_searchQuery.toLowerCase()))
          .toList();
    }

    filtered.sort((a, b) {
      if (a.isCompleted != b.isCompleted) return a.isCompleted ? 1 : -1;
      if (a.priority.index != b.priority.index)
        return b.priority.index.compareTo(a.priority.index);
      return b.createdAt.compareTo(a.createdAt);
    });

    return filtered;
  }

  Future<void> loadTasks() async {
    _isLoading = true;
    notifyListeners();
    _tasks = await _taskService.loadTasks();
    _isLoading = false;
    notifyListeners();
  }

  Future<void> addTask({
    required String title,
    String description = '',
    DateTime? dueDate,
    TaskPriority priority = TaskPriority.medium,
    TaskCategory category = TaskCategory.personal,
  }) async {
    final task = Task(
      id: _uuid.v4(),
      title: title,
      description: description,
      createdAt: DateTime.now(),
      dueDate: dueDate,
      priority: priority,
      category: category,
    );
    await _taskService.addTask(_tasks, task);
    notifyListeners();
  }

  Future<void> updateTask(Task task) async {
    await _taskService.updateTask(_tasks, task);
    notifyListeners();
  }

  /// Deletes a task and remembers it for a potential undo.
  Future<void> deleteTask(String id) async {
    _lastDeletedTask = _tasks.firstWhere((t) => t.id == id,
        orElse: () => Task(id: '', title: '', createdAt: DateTime.now()));
    if (_lastDeletedTask!.id.isEmpty) _lastDeletedTask = null;
    await _taskService.deleteTask(_tasks, id);
    notifyListeners();
  }

  /// Restores the last deleted task (undo).
  Future<void> undoDelete() async {
    if (_lastDeletedTask == null) return;
    await _taskService.addTask(_tasks, _lastDeletedTask!);
    _lastDeletedTask = null;
    notifyListeners();
  }

  Future<void> toggleTask(String id) async {
    await _taskService.toggleTask(_tasks, id);
    notifyListeners();
  }

  void setFilter(FilterType filter) {
    _filter = filter;
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  /// Clears all completed tasks at once.
  Future<void> clearCompleted() async {
    final completedIds = _tasks
        .where((t) => t.isCompleted)
        .map((t) => t.id)
        .toList();
    for (final id in completedIds) {
      _tasks.removeWhere((t) => t.id == id);
    }
    await _taskService.saveTasks(_tasks);
    notifyListeners();
  }
}
