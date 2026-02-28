import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/tool_call_provider.dart';
import '../../models/tool_call.dart';
import '../common/status_badge.dart';

/// Tool call Gantt timeline panel.
class ToolCallPanel extends ConsumerWidget {
  const ToolCallPanel({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final toolCalls = ref.watch(toolCallProvider);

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
                const Icon(Icons.timeline, size: 16, color: Color(0xFFC084FC)),
                const SizedBox(width: 8),
                const Text(
                  'TOOL CALLS',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.2,
                    color: Color(0xFF9CA3AF),
                  ),
                ),
                const Spacer(),
                Text(
                  '${toolCalls.length} calls',
                  style: const TextStyle(fontSize: 11, color: Color(0xFF6B7280)),
                ),
              ],
            ),
          ),
          Expanded(
            child: toolCalls.isEmpty
                ? const Center(
                    child: Text(
                      'No tool calls yet',
                      style: TextStyle(color: Color(0xFF6B7280)),
                    ),
                  )
                : ListView.builder(
                    itemCount: toolCalls.length,
                    padding: const EdgeInsets.all(8),
                    itemBuilder: (context, index) {
                      return _buildToolCallBar(toolCalls[index], toolCalls);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildToolCallBar(ToolCall call, List<ToolCall> allCalls) {
    final color = _toolColor(call.toolName);
    final duration = call.endedAt != null
        ? Duration(milliseconds: call.endedAt! - call.startedAt)
        : null;

    return Container(
      margin: const EdgeInsets.only(bottom: 4),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: color.withValues(alpha: 0.2)),
      ),
      child: Row(
        children: [
          Container(
            width: 4,
            height: 24,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  call.toolName,
                  style: TextStyle(
                    color: color,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (duration != null)
                  Text(
                    '${duration.inMilliseconds}ms',
                    style: const TextStyle(color: Color(0xFF6B7280), fontSize: 10),
                  ),
              ],
            ),
          ),
          StatusBadge.fromStatus(call.status),
        ],
      ),
    );
  }

  Color _toolColor(String name) {
    final colors = {
      'Read': const Color(0xFF3B82F6),
      'Write': const Color(0xFF22C55E),
      'Edit': const Color(0xFFF59E0B),
      'Bash': const Color(0xFFEF4444),
      'Glob': const Color(0xFF8B5CF6),
      'Grep': const Color(0xFFC084FC),
      'WebSearch': const Color(0xFF06B6D4),
      'WebFetch': const Color(0xFF14B8A6),
      'Task': const Color(0xFFEC4899),
    };
    return colors[name] ?? const Color(0xFF6B7280);
  }
}
