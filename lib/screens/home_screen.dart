import 'package:flutter/material.dart';
import '../components/add_dialog.dart';
import '../components/task_cards.dart';
import '../models/task.dart';
import '../services/api_service.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Future<List<Task>> tasksFuture;

  @override
  void initState() {
    super.initState();
    _refreshTasks(); // أول ما التطبيق يفتح يحمل البيانات
  }

  void _refreshTasks() {
    setState(() {
      tasksFuture = ApiService.getTasks();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Task Manager - Cloud Project')),
      body: FutureBuilder<List<Task>>(
        future: tasksFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          return ListView.builder(
              itemCount: snapshot.data!.length,
              itemBuilder: (context, index) {
                final task = snapshot.data![index];
                return // داخل ListView.builder في HomeScreen
                 TaskCards(
                  title: task.title,
                  isDone: task.isDone,
                  onDelete: () async {
                    await ApiService.deleteTask(task.id!);
                    _refreshTasks();
                  },
                   // في الـ HomeScreen
                   onToggle: (val) async {
                     try {
                       await ApiService.updateTaskStatus(task.id!, val);
                       // مش لازم _refreshTasks() هنا عشان الـ UI ميرعشش
                     } catch (e) {
                       // لو السيرفر فشل، ممكن ترجعي الحالة لأصلها أو تظهري Error
                       print("Update failed: $e");
                       _refreshTasks();
                     }
                   },
                ); });
        }
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () => _showAddTaskDialog(context), // Create operation [cite: 14]
      ),
    );
  }

  // نافذة بسيطة لإضافة مهمة جديدة
  void _showAddTaskDialog(BuildContext context) {
    TextEditingController controller = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AddDialog(
        controller: controller,
          onAdd: () async {
            if (controller.text.isNotEmpty) {
              // 1. نقفل الـ Dialog فوراً
              Navigator.of(context).pop();

              try {
                // 2. نبعت للسيرفر
                await ApiService.addTask(controller.text);
                // 3. نحدث الشاشة
                _refreshTasks();
              } catch (e) {
                print("Error: $e");
              }
            }
          },
      ),
    );
  }
}