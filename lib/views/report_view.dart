import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_progress_indicator/step_progress_indicator.dart';
import 'package:to_do/constants/colors.dart';
import 'package:to_do/controllers/task_controller.dart';
import 'package:to_do/views/widgets/build_statistics_items.dart';
import 'package:intl/intl.dart';

class ReportView extends StatelessWidget {
  const ReportView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgGrey,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'My Report',
                style: TextStyle(
                    fontSize: 28, fontWeight: FontWeight.bold, color: textDark),
              ),
              const SizedBox(height: 8),
              Text(
                DateFormat('MMMM dd, yyyy').format(DateTime.now()),
                style: const TextStyle(fontSize: 16, color: textGrey),
              ),
              const SizedBox(height: 32),
              GetBuilder<TaskController>(
                builder: (controller) {
                  return Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(24),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.05),
                              spreadRadius: 5,
                              blurRadius: 10,
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            CircularStepProgressIndicator(
                              totalSteps: controller.totalCreatedTasks == 0
                                  ? 1
                                  : controller.totalCreatedTasks,
                              currentStep: controller.totalCompletedTasks,
                              stepSize: 20,
                              selectedColor: primaryPurple,
                              unselectedColor: bgGrey,
                              padding: 0,
                              width: 180,
                              height: 180,
                              selectedStepSize: 20,
                              roundedCap: (_, __) => true,
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    '${controller.efficiency}%',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 36.0,
                                      color: textDark,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  const Text(
                                    'Efficiency',
                                    style: TextStyle(
                                      fontWeight: FontWeight.w500,
                                      color: textGrey,
                                      fontSize: 14.0,
                                    ),
                                  )
                                ],
                              ),
                            ),
                            const SizedBox(height: 32),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                BuildStatisticsItems(
                                    color: primaryBlue,
                                    value:
                                        '${controller.totalUncompletedTasks}',
                                    label: 'Live Tasks'),
                                BuildStatisticsItems(
                                    color: Colors.green,
                                    value: '${controller.totalCompletedTasks}',
                                    label: 'Completed'),
                                BuildStatisticsItems(
                                    color: Colors.orange,
                                    value: '${controller.totalCreatedTasks}',
                                    label: 'Created'),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}
