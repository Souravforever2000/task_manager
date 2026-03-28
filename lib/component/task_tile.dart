import 'package:flutter/material.dart';

import '../screen/task_screen/model/task_model.dart';

class TaskTile extends StatelessWidget {
  final Task task;
  final VoidCallback onToggle;

  const TaskTile({super.key, required this.task, required this.onToggle});

  @override
  Widget build(BuildContext context) {
    final isCompleted = task.completed;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      child: ListTile(
        title: Text(task.title, style: TextStyle(fontWeight: FontWeight.w500)),
        subtitle: Text(
          isCompleted ? "Completed" : "Pending",
          style: TextStyle(
            color: isCompleted ? Colors.green : Colors.red,
            fontWeight: FontWeight.bold,
          ),
        ),
        trailing: Checkbox(value: isCompleted, onChanged: (_) => onToggle()),
      ),
    );
  }
}
