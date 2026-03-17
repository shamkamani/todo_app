import 'package:flutter/material.dart';

class TaskItem extends StatelessWidget {
  final String task;
  final VoidCallback onDelete;

  const TaskItem({super.key, required this.task, required this.onDelete});

  IconData getTaskIcon(String task) {
    task = task.toLowerCase();

    if (task.contains("study") ||
        task.contains("read") ||
        task.contains("exam")) {
      return Icons.menu_book;
    }

    if (task.contains("buy") ||
        task.contains("shop") ||
        task.contains("market")) {
      return Icons.shopping_cart;
    }

    if (task.contains("gym") ||
        task.contains("workout") ||
        task.contains("exercise")) {
      return Icons.fitness_center;
    }

    if (task.contains("meeting") ||
        task.contains("office") ||
        task.contains("work")) {
      return Icons.work;
    }

    if (task.contains("call") || task.contains("phone")) {
      return Icons.phone;
    }

    if (task.contains("eat") ||
        task.contains("food") ||
        task.contains("dinner")) {
      return Icons.restaurant;
    }

    return Icons.task_alt;
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Icon(getTaskIcon(task), color: Colors.deepPurple),
        title: Text(task),
        trailing: IconButton(
          icon: const Icon(Icons.delete, color: Colors.red),
          onPressed: onDelete,
        ),
      ),
    );
  }
}
