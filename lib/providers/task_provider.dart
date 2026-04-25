import 'package:flutter/material.dart';
import '../models/task.dart';
import '../services/hive_service.dart';
import '../services/notification_service.dart';

enum TaskFilter { all, pending, completed }
enum TaskSort { date, priority }

class TaskProvider extends ChangeNotifier {
  List<Task> _tasks = [];
  TaskFilter _filter = TaskFilter.all;
  TaskSort _sort = TaskSort.date;
  String _searchQuery = '';

  List<Task> get tasks {
    List<Task> filteredTasks = _tasks;

    // Apply Filter
    if (_filter == TaskFilter.pending) {
      filteredTasks = filteredTasks.where((t) => !t.isCompleted).toList();
    } else if (_filter == TaskFilter.completed) {
      filteredTasks = filteredTasks.where((t) => t.isCompleted).toList();
    }

    // Apply Search
    if (_searchQuery.isNotEmpty) {
      filteredTasks = filteredTasks
          .where((t) =>
              t.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
              t.description.toLowerCase().contains(_searchQuery.toLowerCase()))
          .toList();
    }

    // Apply Sort
    if (_sort == TaskSort.date) {
      filteredTasks.sort((a, b) {
        if (a.dueDate == null && b.dueDate == null) return 0;
        if (a.dueDate == null) return 1;
        if (b.dueDate == null) return -1;
        return a.dueDate!.compareTo(b.dueDate!);
      });
    } else {
      filteredTasks.sort((a, b) => b.priority.index.compareTo(a.priority.index));
    }

    return filteredTasks;
  }

  TaskFilter get filter => _filter;
  TaskSort get sort => _sort;
  String get searchQuery => _searchQuery;

  void loadTasks() {
    _tasks = HiveService.getAllTasks();
    notifyListeners();
  }

  Future<void> addTask(Task task) async {
    await HiveService.addTask(task);
    if (task.dueDate != null) {
      await NotificationService.scheduleTaskNotification(task);
    }
    loadTasks();
  }

  Future<void> updateTask(int index, Task task) async {
    // In Hive, we need the actual index in the box
    // But since we are using HiveObject, we can just call save()
    // However, HiveService uses putAt, so we need to be careful with filtered lists
    // A better way is to use task.key if using HiveObject
    await task.save();
    
    // Update notification
    final id = task.key is int ? task.key as int : task.hashCode;
    await NotificationService.cancelNotification(id);
    if (!task.isCompleted && task.dueDate != null) {
      await NotificationService.scheduleTaskNotification(task);
    }
    
    loadTasks();
  }

  Future<void> toggleTaskStatus(Task task) async {
    task.isCompleted = !task.isCompleted;
    await task.save();
    
    final id = task.key is int ? task.key as int : task.hashCode;
    if (task.isCompleted) {
      await NotificationService.cancelNotification(id);
    } else if (task.dueDate != null) {
      await NotificationService.scheduleTaskNotification(task);
    }
    
    loadTasks();
  }

  Future<void> deleteTask(Task task) async {
    final id = task.key is int ? task.key as int : task.hashCode;
    await NotificationService.cancelNotification(id);
    await task.delete();
    loadTasks();
  }

  void setFilter(TaskFilter filter) {
    _filter = filter;
    notifyListeners();
  }

  void setSort(TaskSort sort) {
    _sort = sort;
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }
}
