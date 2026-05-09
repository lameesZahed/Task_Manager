import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/task.dart';

class ApiService {
  // شيلنا /tasks من هنا عشان نتحكم فيها تحت براحتنا
  static const String baseUrl = 'http://192.168.1.5:8080';

  // Fetch Tasks (Read)
  static Future<List<Task>> getTasks() async {
    final response = await http.get(Uri.parse('$baseUrl/tasks'));
    if (response.statusCode == 200) {
      List jsonResponse = json.decode(response.body);
      return jsonResponse.map((data) => Task.fromJson(data)).toList();
    } else {
      throw Exception('Failed to load tasks');
    }
  }

  // Add Task (Create)
  static Future<void> addTask(String title) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/tasks'),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "title": title,
          "isDone": false
        }),
      );
      if (response.statusCode == 201 || response.statusCode == 200) {
        print("✅ Task Added to MongoDB!");
      }
    } catch (e) {
      print("❌ Connection Error: $e");
    }
  }

  // Update Task Status (Update) - التعديل هنا
  static Future<void> updateTaskStatus(String id, bool isDone) async {
    final response = await http.put(
      Uri.parse('$baseUrl/tasks/$id'),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"isDone": isDone}),
    );
    if (response.statusCode != 200) {
      throw Exception('Failed to update task');
    }
  }

  // Delete Task (Delete) - التعديل هنا
  static Future<void> deleteTask(String id) async {
    final response = await http.delete(Uri.parse('$baseUrl/tasks/$id'));
    if (response.statusCode != 200) {
      throw Exception('Failed to delete task');
    }
  }
}