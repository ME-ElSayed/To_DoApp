import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:to_do/controllers/task_controller.dart';
import 'package:to_do/models/task_category.dart';

class UncompletedTask extends StatelessWidget {
  final TaskCategory category;
  final TaskController controller = Get.find();
  UncompletedTask({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: controller.unCompletedTasksList(category).length,
      itemBuilder: (context, index) {
        final task = controller.unCompletedTasksList(category)[index];

        return Row(
          children: [
            Checkbox(
              value: task.isCompleted,
              onChanged: (val) {
                controller.toggleTaskCompletion(category, task);
              },
            ),
            Expanded(
              child: Text(
                task.title,
                softWrap: true,
                overflow: TextOverflow.visible,
                style: TextStyle(fontSize: 16),
              ),
            ),
          ],
        );
      },
    );
  }
}
