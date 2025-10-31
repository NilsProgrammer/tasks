import 'package:flutter/material.dart';
import 'package:tasks/model/task.dart';
import 'package:tasks/component/task_widget.dart';

class TasksPage extends StatefulWidget {
  const TasksPage({super.key});

  @override
  State<TasksPage> createState() => _TasksPageState();
}

class _TasksPageState extends State<TasksPage> {
  List<Task> tasks = List<Task>.of({
    Task(title: "Task1", description: "Wäsche waschen", timestamp: DateTime.now()),
    Task(title: "Task2", description: "Essen machen", timestamp: DateTime.now()),
  });
  void _addTaskPressed() {

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        // Here we take the value from the MyHomePage object that was created by
        // the App.build method, and use it to set our appbar title.
        title: const Text("Tasks"),
      ),
      body: Center(
        // Center is a layout widget. It takes a single child and positions it
        // in the middle of the parent
        child: ListView.builder(
          itemCount: tasks.length,
          itemBuilder: (context, index) {
            return TaskWidget(task: tasks[index]);
          },
        )
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addTaskPressed,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ), // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}
