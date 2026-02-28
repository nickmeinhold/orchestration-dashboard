import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/task_provider.dart';
import '../../models/task_item.dart';

/// Kanban-style task board panel.
class TaskListPanel extends ConsumerWidget {
  const TaskListPanel({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tasks = ref.watch(taskProvider);
    final pending = tasks.where((t) => t.status == 'pending').toList();
    final active = tasks.where((t) => t.status == 'in_progress').toList();
    final done = tasks.where((t) => t.status == 'completed' || t.status == 'failed').toList();

    return Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: const BoxDecoration(
              border: Border(bottom: BorderSide(color: Color(0xFF2A2A4A))),
            ),
            child: Row(
              children: [
                const Icon(Icons.checklist, size: 16, color: Color(0xFFF59E0B)),
                const SizedBox(width: 8),
                const Text(
                  'TASKS',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.2,
                    color: Color(0xFF9CA3AF),
                  ),
                ),
                const Spacer(),
                Text(
                  '${tasks.length} total',
                  style: const TextStyle(fontSize: 11, color: Color(0xFF6B7280)),
                ),
              ],
            ),
          ),
          Expanded(
            child: tasks.isEmpty
                ? const Center(
                    child: Text(
                      'No tasks',
                      style: TextStyle(color: Color(0xFF6B7280)),
                    ),
                  )
                : Row(
                    children: [
                      _buildColumn('Pending', pending, const Color(0xFF8B5CF6)),
                      const VerticalDivider(color: Color(0xFF2A2A4A), width: 1),
                      _buildColumn('Active', active, const Color(0xFF22C55E)),
                      const VerticalDivider(color: Color(0xFF2A2A4A), width: 1),
                      _buildColumn('Done', done, const Color(0xFF3B82F6)),
                    ],
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildColumn(String title, List<TaskItem> items, Color color) {
    return Expanded(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: Row(
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(color: color, shape: BoxShape.circle),
                ),
                const SizedBox(width: 6),
                Text(
                  '$title (${items.length})',
                  style: const TextStyle(
                    color: Color(0xFF9CA3AF),
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: items.length,
              padding: const EdgeInsets.symmetric(horizontal: 6),
              itemBuilder: (context, index) {
                final task = items[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 4),
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1E1E3A),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        task.title,
                        style: const TextStyle(
                          color: Color(0xFFD1D5DB),
                          fontSize: 11,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (task.assignedAgent != null) ...[
                        const SizedBox(height: 4),
                        Text(
                          task.assignedAgent!,
                          style: const TextStyle(color: Color(0xFF6B7280), fontSize: 9),
                        ),
                      ],
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
