import 'package:shared_preferences/shared_preferences.dart';

class LocalStorageService {
  static const String taskKey = "tasks";

  static Future<List<String>> loadTasks() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getStringList(taskKey) ?? [];
  }

  static Future<void> saveTasks(List<String> tasks) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setStringList(taskKey, tasks);
  }
}
