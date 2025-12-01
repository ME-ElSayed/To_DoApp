import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:to_do/constants/colors.dart';
import 'package:to_do/controllers/home_controller.dart';
import 'package:to_do/controllers/task_controller.dart';
import 'package:to_do/models/task_category.dart';
import 'package:to_do/views/home_view.dart';
import 'package:to_do/views/new_task_view.dart';
import 'package:to_do/views/report_view.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  final HomeController homeController = Get.find();
  final TaskController taskcontroller = Get.find();

  final List<Widget> _screens = [
    HomeView(),
    NewTaskView(),
    ReportView(),
  ];

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final currentIndex = homeController.tabIndex.value;
      return Scaffold(
        backgroundColor: bgGrey,
        resizeToAvoidBottomInset: false,
        body: IndexedStack(
          index: currentIndex,
          children: _screens,
        ),
        bottomNavigationBar: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.1),
                spreadRadius: 5,
                blurRadius: 10,
              ),
            ],
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildNavItem(Icons.home_outlined, "Home", 0, currentIndex),
                  _buildFab(),
                  _buildNavItem(
                      Icons.pie_chart_outline, "Report", 2, currentIndex),
                ],
              ),
            ),
          ),
        ),
      );
    });
  }

  Widget _buildNavItem(
      IconData icon, String label, int index, int currentIndex) {
    final isSelected = currentIndex == index;
    return InkWell(
      onTap: () => homeController.changeTab(index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: isSelected ? primaryBlue : textGrey,
            size: 28,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              color: isSelected ? primaryBlue : textGrey,
              fontSize: 12,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFab() {
    return DragDeleteFab();
  }
}

class DragDeleteFab extends StatelessWidget {
  DragDeleteFab({super.key});
  final HomeController homeController = Get.find();
  final TaskController taskcontroller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return homeController.isDeleting.value
          ? DragTarget<TaskCategory>(
              onAccept: (category) {
                taskcontroller.deleteCategory(category);
                Get.snackbar(
                  "Deleted",
                  "${category.name} category deleted",
                  snackPosition: SnackPosition.BOTTOM,
                  backgroundColor: Colors.red.withOpacity(0.8),
                  colorText: Colors.white,
                  margin: const EdgeInsets.all(10),
                  borderRadius: 10,
                );
                homeController.changeDeleting(false);
              },
              builder: (context, candidateData, rejectedData) {
                final isHovering = candidateData.isNotEmpty;
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: isHovering ? 70 : 56,
                  height: isHovering ? 70 : 56,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isHovering ? Colors.red.shade700 : Colors.red,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.red.withOpacity(0.4),
                        blurRadius: isHovering ? 15 : 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Icon(
                    Icons.delete_outline,
                    color: Colors.white,
                    size: isHovering ? 38 : 32,
                  ),
                );
              },
            )
          : GestureDetector(
              onTap: () =>
                  Get.to(() => NewTaskView(), transition: Transition.downToUp),
              child: Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(
                    colors: [primaryBlue, primaryPurple],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: primaryBlue.withOpacity(0.4),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.add,
                  color: Colors.white,
                  size: 32,
                ),
              ),
            );
    });
  }
}
