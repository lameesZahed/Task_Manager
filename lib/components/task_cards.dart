import 'package:flutter/material.dart';

class TaskCards extends StatefulWidget { // رجعيه StatefulWidget عشان الـ UI يستجيب فوراً
  final String title;
  final bool isDone;
  final Function onDelete;
  final Function(bool) onToggle;

  TaskCards({
    super.key,
    required this.title,
    required this.isDone,
    required this.onDelete,
    required this.onToggle,
  });

  @override
  State<TaskCards> createState() => _TaskCardsState();
}

class _TaskCardsState extends State<TaskCards> {
  late bool localIsDone;

  @override
  void initState() {
    super.initState();
    localIsDone = widget.isDone; // بنحفظ الحالة اللي جاية من السيرفر في متغير محلي
  }

  @override
  void didUpdateWidget(TaskCards oldWidget) {
    super.didUpdateWidget(oldWidget);
    localIsDone = widget.isDone; // لو الداتا اتغيرت من برا (refresh) بنحدث المحلي
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(widget.title),
      leading: Checkbox(
        value: localIsDone,
        onChanged: (val) {
          setState(() {
            localIsDone = val!; // 1. غير الـ UI فوراً قدام عين لميس
          });
          widget.onToggle(val!); // 2. في الخلفية روح كلم السيرفر براحتك
        },
      ),
      trailing: IconButton(
        icon: const Icon(Icons.delete, color: Colors.red),
        onPressed: () => widget.onDelete(),
      ),
    );
  }
}