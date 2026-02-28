import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/agent_tree_provider.dart';
import '../../models/agent_node.dart';
import '../common/status_badge.dart';
import '../common/live_elapsed_timer.dart';

/// Hierarchical agent tree panel.
class AgentTreePanel extends ConsumerWidget {
  const AgentTreePanel({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tree = ref.watch(agentTreeProvider);

    return Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: const BoxDecoration(
              border: Border(bottom: BorderSide(color: Color(0xFF2A2A4A))),
            ),
            child: const Row(
              children: [
                Icon(Icons.account_tree, size: 16, color: Color(0xFF6366F1)),
                SizedBox(width: 8),
                Text(
                  'AGENT TREE',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.2,
                    color: Color(0xFF9CA3AF),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: tree == null
                ? const Center(
                    child: Text(
                      'No active agents',
                      style: TextStyle(color: Color(0xFF6B7280)),
                    ),
                  )
                : SingleChildScrollView(
                    padding: const EdgeInsets.all(12),
                    child: _buildNode(tree, 0),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildNode(AgentNode node, int depth) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(left: depth * 20.0),
          child: Container(
            margin: const EdgeInsets.symmetric(vertical: 3),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFF1E1E3A),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: node.status == 'running'
                    ? const Color(0xFF22C55E).withValues(alpha: 0.4)
                    : const Color(0xFF2A2A4A),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (node.children.isNotEmpty)
                  const Icon(Icons.subdirectory_arrow_right,
                      size: 14, color: Color(0xFF6B7280)),
                const SizedBox(width: 4),
                Text(
                  node.name,
                  style: const TextStyle(
                    color: Color(0xFFE5E7EB),
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(width: 8),
                StatusBadge.fromStatus(node.status),
                if (node.activeTool != null) ...[
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                    decoration: BoxDecoration(
                      color: const Color(0xFFC084FC).withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.build, size: 10, color: Color(0xFFC084FC)),
                        const SizedBox(width: 4),
                        Text(
                          node.activeTool!,
                          style: const TextStyle(color: Color(0xFFC084FC), fontSize: 10),
                        ),
                      ],
                    ),
                  ),
                ],
                const SizedBox(width: 8),
                LiveElapsedTimer(
                  startTimestamp: node.startedAt,
                  endTimestamp: node.endedAt,
                ),
              ],
            ),
          ),
        ),
        ...node.children.map((child) => _buildNode(child, depth + 1)),
      ],
    );
  }
}
