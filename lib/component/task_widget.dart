import 'package:flutter/material.dart';
import 'package:tasks/model/task.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

class TaskWidget extends StatefulWidget {
  final Task task;

  const TaskWidget({super.key, required this.task});

  @override
  State<TaskWidget> createState() => _TaskWidgetState();
}

class _TaskWidgetState extends State<TaskWidget> with SingleTickerProviderStateMixin{
  late final controller = SlidableController(this);
  @override
  Widget build(BuildContext context) {
    return Slidable(
      controller: controller,

      endActionPane: ActionPane(motion: const ScrollMotion(), children: [
        SlidableAction(
            onPressed: (_) => controller.close(),
            icon: Icons.delete_forever,
            label: "Delete",
            foregroundColor: Color(int.parse(widget.task.color)),
        )
      ]),
      child: Container(
        width: double.infinity, // full width!,
        padding: const EdgeInsets.all(16),
        child: Text(
          widget.task.title,
          style: const TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}