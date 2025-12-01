import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:to_do/constants/colors.dart';
import 'package:to_do/controllers/home_controller.dart';
import 'package:to_do/controllers/task_controller.dart';
import 'package:to_do/models/task_category.dart';
import 'package:to_do/views/widgets/add_cat_task_card.dart';
import 'package:to_do/views/widgets/task_card.dart';
import 'package:to_do/views/widgets/task_list_item.dart';

class HomeView extends StatelessWidget {
  HomeView({super.key});
  final TaskController taskcontroller = Get.find();
  final HomeController homeController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgGrey,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: ScrollConfiguration(
            behavior:
                ScrollConfiguration.of(context).copyWith(scrollbars: false),
            child: CustomScrollView(
              slivers: [
                _buildHeader(),
                _buildCategoryGrid(),
                _buildTodayTasksHeader(),
                _buildTodayTaskList(),
                const SliverPadding(
                    padding: EdgeInsets.only(bottom: 80)), // Space for FAB
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return SliverToBoxAdapter(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 20),
          Row(
            children: [
              Icon(Icons.list_alt, color: primaryBlue, size: 28),
              const SizedBox(width: 10),
              const Text(
                "My Tasks",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: textDark,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const Text(
            "Organize your tasks by categories",
            style: TextStyle(
              fontSize: 16,
              color: textGrey,
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            "Categories",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: textDark,
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _buildCategoryGrid() {
    return Obx(() {
      return SliverGrid(
        gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 200,
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          childAspectRatio: 0.85,
        ),
        delegate: SliverChildBuilderDelegate(
          (context, index) {
            if (index == taskcontroller.categories.length) {
              return AddCatTaskCard();
            }
            final category = taskcontroller.categories[index];
            return LongPressDraggable<TaskCategory>(
              data: category,
              onDragStarted: () => homeController.changeDeleting(true),
              onDragEnd: (_) => homeController.changeDeleting(false),
              onDraggableCanceled: (_, __) =>
                  homeController.changeDeleting(false),
              feedback: Opacity(
                opacity: 0.5,
                child: SizedBox(
                  width: 150,
                  height: 180,
                  child: TaskCard(category: category),
                ),
              ),
              child: TaskCard(category: category),
            );
          },
          childCount: taskcontroller.categories.length + 1,
        ),
      );
    });
  }

  Widget _buildTodayTasksHeader() {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.only(top: 24, bottom: 16),
        child: const Text(
          "Today's Tasks",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: textDark,
          ),
        ),
      ),
    );
  }

  Widget _buildTodayTaskList() {
    return Obx(() {
      // Flatten all tasks for the "Today's Tasks" list
      // For now, just showing all uncompleted tasks from all categories
      // In a real app, you might filter by date
      final allTasks = <Widget>[];
      for (var category in taskcontroller.categories) {
        for (var task in category.tasks) {
          if (!task.isCompleted) {
            allTasks.add(TaskListItem(task: task, category: category));
          }
        }
      }

      if (allTasks.isEmpty) {
        return SliverToBoxAdapter(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child:
                  Text("No tasks for today", style: TextStyle(color: textGrey)),
            ),
          ),
        );
      }

      return SliverList(
        delegate: SliverChildBuilderDelegate(
          (context, index) => allTasks[index],
          childCount: allTasks.length,
        ),
      );
    });
  }
}
