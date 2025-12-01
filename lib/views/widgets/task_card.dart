import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:to_do/controllers/task_controller.dart';
import 'package:to_do/models/task_category.dart';
import 'package:to_do/views/tasks_details_view.dart';
import 'package:to_do/constants/colors.dart';

class TaskCard extends StatelessWidget {
  final TaskCategory category;
  TaskCard({
    super.key,
    required this.category,
  });
  final TaskController taskcontroller = Get.find();

  @override
  Widget build(BuildContext context) {
    IconData catIcon = IconData(category.iconCode, fontFamily: 'MaterialIcons');
    return GestureDetector(
      onTap: () {
        FocusManager.instance.primaryFocus?.unfocus();
        Get.to(() => TasksDetailsView(taskcategory: category));
      },
      child: GetBuilder<TaskController>(builder: (controller) {
        final totalTasks = controller.allCreatedTasksInCategory(category);
        final completedTasks = controller.completedTasksInCategory(category);
        final progress = totalTasks == 0 ? 0.0 : completedTasks / totalTasks;

        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.1),
                spreadRadius: 2,
                blurRadius: 8,
                offset: const Offset(0, 2),
              )
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Color(category.colorValue).withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  catIcon,
                  color: Color(category.colorValue),
                  size: 24,
                ),
              ),
              const SizedBox(height: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    category.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: textDark,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "$completedTasks/$totalTasks completed",
                    style: const TextStyle(
                      color: textGrey,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: progress,
                  backgroundColor: bgGrey,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    Color(category.colorValue),
                  ),
                  minHeight: 6,
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
