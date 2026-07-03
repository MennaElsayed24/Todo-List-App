// lib/services/task_service.dart

import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/task_model.dart';

class TaskService {
  static const String _tasksKey = 'tasks';

  Future<List<Task>> loadTasks() async {
    final prefs = await SharedPreferences.getInstance();
    final tasksJson = prefs.getString(_tasksKey);
    if (tasksJson == null) return [];
    final List<dynamic> decoded = jsonDecode(tasksJson);
    return decoded.map((e) => Task.fromJson(e)).toList();
  }

  Future<void> saveTasks(List<Task> tasks) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(tasks.map((t) => t.toJson()).toList());
    await prefs.setString(_tasksKey, encoded);
  }

  Future<void> addTask(List<Task> tasks, Task task) async {
    tasks.add(task);
    await saveTasks(tasks);
  }

  Future<void> updateTask(List<Task> tasks, Task updatedTask) async {
    final index = tasks.indexWhere((t) => t.id == updatedTask.id);
    if (index != -1) {
      tasks[index] = updatedTask;
      await saveTasks(tasks);
    }
  }

  Future<void> deleteTask(List<Task> tasks, String id) async {
    tasks.removeWhere((t) => t.id == id);
    await saveTasks(tasks);
  }

  Future<void> toggleTask(List<Task> tasks, String id) async {
    final index = tasks.indexWhere((t) => t.id == id);
    if (index != -1) {
      tasks[index].isCompleted = !tasks[index].isCompleted;
      await saveTasks(tasks);
    }
  }
}
