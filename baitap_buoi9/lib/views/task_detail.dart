import 'package:flutter/material.dart';
import 'package:baitap_buoi9/models/task.dart';
import 'package:baitap_buoi9/controllers/task_controller.dart';

class TaskDetailScreen extends StatefulWidget {
  final Task task;

  const TaskDetailScreen({Key? key, required this.task}) : super(key: key);

  @override
  _TaskDetailScreenState createState() => _TaskDetailScreenState();
}

class _TaskDetailScreenState extends State<TaskDetailScreen> {
  late bool _isCompleted;
  final TaskController _taskController = TaskController();

  @override
  void initState() {
    super.initState();
    _isCompleted = widget.task.isCompleted;
  }

  void _updateTask() async {
    // Cập nhật trạng thái task
    Task updatedTask = Task(
      id: widget.task.id,
      title: widget.task.title,
      description: widget.task.description,
      isCompleted: _isCompleted,
    );
    await _taskController.updateTask(updatedTask);
    // Quay về màn hình TaskScreen
    Navigator.pop(context, true); // có thể trả về true để refresh
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Task Details')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Title', style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 4),
            Text(widget.task.title),
            SizedBox(height: 16),
            Text('Description', style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 4),
            Text(widget.task.description),
            SizedBox(height: 16),
            Row(
              children: [
                Checkbox(
                  value: _isCompleted,
                  onChanged: (value) {
                    setState(() {
                      _isCompleted = value ?? false;
                    });
                  },
                ),
                Text('Completed'),
              ],
            ),
            SizedBox(height: 20),
            Center(
              child: ElevatedButton(
                onPressed: _updateTask,
                child: Text('Update'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}