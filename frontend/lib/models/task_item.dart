import 'package:freezed_annotation/freezed_annotation.dart';

part 'task_item.freezed.dart';
part 'task_item.g.dart';

@freezed
class TaskItem with _$TaskItem {
  const factory TaskItem({
    required String id,
    required String title,
    required String status,
    String? assignedAgent,
    required int createdAt,
    required int updatedAt,
  }) = _TaskItem;

  factory TaskItem.fromJson(Map<String, dynamic> json) =>
      _$TaskItemFromJson(json);
}
