import 'package:hive/hive.dart';

part 'task_item.g.dart';

@HiveType(typeId: 1)
class TaskItem extends HiveObject {
  @HiveField(0)
  String title;

  @HiveField(1)
  bool isCompleted;

  @HiveField(2)
  String? description;

  TaskItem({
    required this.title,
    this.isCompleted = false,
    this.description,
  });
}
