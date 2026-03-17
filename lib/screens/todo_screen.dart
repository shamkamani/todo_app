import 'package:flutter/material.dart';
import 'package:todo_app/services/local_storage_service.dart';
import 'package:todo_app/widgets/task_item.dart';
import 'package:todo_app/widgets/add_task_field.dart';

class TodoScreen extends StatefulWidget {
  const TodoScreen({super.key});

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {
  List<String> tasks = [];
  final TextEditingController controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    loadTasks();
  }

  void loadTasks() async {
    tasks = await LocalStorageService.loadTasks();
    setState(() {});
  }

  void addTask() async {
    if (controller.text.isNotEmpty) {
      tasks.add(controller.text);
      controller.clear();
      await LocalStorageService.saveTasks(tasks);
      setState(() {});
    }
  }

  void deleteTask(int index) async {
    tasks.removeAt(index);
    await LocalStorageService.saveTasks(tasks);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(236, 238, 235, 235),

      appBar: AppBar(
        title: Text(
          "My Tasks",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: const Color.fromARGB(255, 58, 164, 183),
      ),

      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xff6a11cb), Color(0xff2575fc)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),

        child: Column(
          children: [
            const SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Material(
                elevation: 6,
                borderRadius: BorderRadius.circular(15),
                child: AddTaskField(controller: controller, onAdd: addTask),
              ),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                padding: const EdgeInsets.only(top: 10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),

                child: tasks.isEmpty
                    ? const Center(
                        child: Text(
                          "No Tasks Yet 🎯",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                            color: Colors.grey,
                          ),
                        ),
                      )
                    : ListView.builder(
                        itemCount: tasks.length,
                        itemBuilder: (context, index) {
                          return TaskItem(
                            task: tasks[index],
                            onDelete: () => deleteTask(index),
                          );
                        },
                      ),
              ),
            ),

            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}
