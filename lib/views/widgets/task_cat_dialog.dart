import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:to_do/constants/icons.dart';
import 'package:to_do/controllers/task_controller.dart';
import 'package:to_do/constants/colors.dart';

class TaskCatDialog extends StatelessWidget {
  TaskCatDialog({
    super.key,
  });
  final TaskController taskcontroller = Get.find();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text("Category Name", style: TextStyle(color: textGrey)),
          const SizedBox(height: 8),
          TextFormField(
            onChanged: (newValue) {
              taskcontroller.catname = newValue;
            },
            validator: (value) {
              if (value!.isEmpty) {
                return "Please enter a name";
              } else {
                return null;
              }
            },
            decoration: InputDecoration(
              hintText: "e.g., Work, Personal, Fitness",
              hintStyle: TextStyle(color: Colors.grey.shade400),
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: textGrey),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: primaryBlue, width: 2),
              ),
            ),
          ),
          const SizedBox(height: 20),
          const Text("Choose Icon", style: TextStyle(color: textGrey)),
          const SizedBox(height: 10),
          GetX<TaskController>(
            init: TaskController(),
            builder: (controller) => Wrap(
              alignment: WrapAlignment.start,
              runAlignment: WrapAlignment.start,
              spacing: 12,
              runSpacing: 12,
              children: iconsdata.entries.map((entry) {
                final icon = entry.key;
                final color = entry.value;
                final isSelected =
                    controller.selectedIconCode.value == icon.codePoint;

                return GestureDetector(
                  onTap: () {
                    controller.selectedIconCode.value = icon.codePoint;
                    taskcontroller.icondata = icon.codePoint;
                    taskcontroller.color = color.value;
                  },
                  child: Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: isSelected ? primaryBlue : Colors.grey.shade200,
                        width: isSelected ? 2 : 1,
                      ),
                      boxShadow: [
                        if (isSelected)
                          BoxShadow(
                            color: primaryBlue.withOpacity(0.2),
                            blurRadius: 8,
                            spreadRadius: 1,
                          )
                      ],
                    ),
                    child: Icon(
                      icon,
                      color: color,
                      size: 24,
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
