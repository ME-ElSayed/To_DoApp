import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:to_do/constants/colors.dart';
import 'package:to_do/controllers/task_controller.dart';
import 'package:to_do/models/task_category.dart';
import 'package:to_do/views/widgets/task_list_item.dart';

class TasksDetailsView extends StatelessWidget {
  final TaskCategory taskcategory;
  TasksDetailsView({super.key, required this.taskcategory});
  final TaskController taskcontroller = Get.find();
  final TextEditingController titleController = TextEditingController();
  final TextEditingController descController = TextEditingController();
  final GlobalKey<FormState> formkey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgGrey,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            _buildTaskList(),
          ],
        ),
      ),
      floatingActionButton: _buildFab(),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Get.back(),
            icon: const Icon(Icons.arrow_back, color: textDark),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              taskcategory.name,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: textDark,
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Color(taskcategory.colorValue).withOpacity(0.2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              IconData(taskcategory.iconCode, fontFamily: 'MaterialIcons'),
              color: Color(taskcategory.colorValue),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTaskList() {
    return Expanded(
      child: GetBuilder<TaskController>(builder: (controller) {
        final tasks = taskcategory.tasks;
        if (tasks.isEmpty) {
          return Center(
            child: Text(
              "No tasks in this category",
              style: TextStyle(color: textGrey),
            ),
          );
        }
        return ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          itemCount: tasks.length,
          itemBuilder: (context, index) {
            return TaskListItem(
              task: tasks[index],
              category: taskcategory,
            );
          },
        );
      }),
    );
  }

  Widget _buildFab() {
    return FloatingActionButton(
      onPressed: _showAddTaskDialog,
      backgroundColor: Color(taskcategory.colorValue),
      child: const Icon(Icons.add, color: Colors.white),
    );
  }

  void _showAddTaskDialog() {
    Get.defaultDialog(
      title: "Add Task",
      titleStyle: const TextStyle(fontWeight: FontWeight.bold),
      content: Form(
        key: formkey,
        child: Column(
          children: [
            TextFormField(
              controller: titleController,
              decoration: const InputDecoration(
                hintText: "Task Title",
                border: OutlineInputBorder(),
                contentPadding:
                    EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              ),
              validator: (val) => val!.isEmpty ? "Required" : null,
            ),
            const SizedBox(height: 10),
            TextFormField(
              controller: descController,
              decoration: const InputDecoration(
                hintText: "Description (Optional)",
                border: OutlineInputBorder(),
                contentPadding:
                    EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              ),
              maxLines: 3,
            ),
          ],
        ),
      ),
      confirm: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryBlue,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        onPressed: () {
          if (formkey.currentState!.validate()) {
            taskcontroller.addTask(
              taskcategory,
              titleController.text.trim(),
              descController.text.trim(),
            );
            titleController.clear();
            descController.clear();
            Get.back();
          }
        },
        child: const Text("Add", style: TextStyle(color: Colors.white)),
      ),
      radius: 10,
    );
  }
}
