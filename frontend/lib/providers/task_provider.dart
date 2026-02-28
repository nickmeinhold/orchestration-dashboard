import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/task_item.dart';
import 'websocket_provider.dart';
import 'session_provider.dart';

/// Task list state for the selected session.
final taskProvider = StateNotifierProvider<TaskNotifier, List<TaskItem>>(
  (ref) {
    final notifier = TaskNotifier();
    final selectedId = ref.watch(selectedSessionIdProvider);

    ref.listen(wsFrameStreamProvider, (prev, next) {
      next.whenData((frame) {
        frame.mapOrNull(
          taskUpdate: (f) {
            if (f.sessionId == selectedId) {
              notifier
                  .setTasks(f.tasks.map((t) => TaskItem.fromJson(t)).toList());
            }
          },
        );
      });
    });
    return notifier;
  },
);

class TaskNotifier extends StateNotifier<List<TaskItem>> {
  TaskNotifier() : super([]);

  void setTasks(List<TaskItem> tasks) {
    state = tasks;
  }

  void clear() {
    state = [];
  }
}
