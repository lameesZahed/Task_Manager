import 'package:flutter/material.dart';

import '../models/task.dart';

class AddDialog extends StatelessWidget {
final Function onAdd;
final TextEditingController controller;
   AddDialog({super.key, required this.onAdd, required this.controller});

  // TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Add New Task'),
      content: TextField(controller: controller, decoration: InputDecoration(hintText: 'Task name')),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: Text('Cancel')),
        ElevatedButton(
          onPressed: (){
            onAdd();
            // Navigator.pop(context);

          },

          child: Text('Add'),
        ),
      ],
    );
  }
}
