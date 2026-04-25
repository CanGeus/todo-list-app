import 'package:hive_flutter/hive_flutter.dart';
import '../models/task.dart';
import '../models/priority.dart';

class HiveService {
  static const String taskBoxName = 'tasks_box';
  static const String settingsBoxName = 'settings_box';

  static Future<void> init() async {
    await Hive.initFlutter();
    
    // Register Adapters
    Hive.registerAdapter(TaskAdapter());
    Hive.registerAdapter(PriorityAdapter());
    
    // Open Boxes
    await Hive.openBox<Task>(taskBoxName);
    await Hive.openBox(settingsBoxName);
  }

  // Task CRUD Operations
  static Box<Task> getTaskBox() => Hive.box<Task>(taskBoxName);

  static List<Task> getAllTasks() {
    return getTaskBox().values.toList();
  }

  static Future<void> addTask(Task task) async {
    final box = getTaskBox();
    await box.add(task);
  }

  static Future<void> updateTask(int index, Task task) async {
    final box = getTaskBox();
    await box.putAt(index, task);
  }

  static Future<void> deleteTask(int index) async {
    final box = getTaskBox();
    await box.deleteAt(index);
  }

  static Future<void> toggleTaskStatus(int index) async {
    final box = getTaskBox();
    final task = box.getAt(index);
    if (task != null) {
      task.isCompleted = !task.isCompleted;
      await task.save();
    }
  }

  // Settings
  static Box getSettingsBox() => Hive.box(settingsBoxName);

  static bool isDarkMode() {
    return getSettingsBox().get('darkMode', defaultValue: false);
  }

  static Future<void> setDarkMode(bool value) async {
    await getSettingsBox().put('darkMode', value);
  }
}
