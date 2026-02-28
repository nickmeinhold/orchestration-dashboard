import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/websocket_provider.dart';
import '../providers/session_provider.dart';
import '../widgets/panels/agent_tree_panel.dart';
import '../widgets/panels/message_stream_panel.dart';
import '../widgets/panels/cost_panel.dart';
import '../widgets/panels/tool_call_panel.dart';
import '../widgets/panels/task_list_panel.dart';
import '../widgets/panels/rate_limit_panel.dart';
import 'team_config_screen.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sessions = ref.watch(sessionListProvider);
    final selectedId = ref.watch(selectedSessionIdProvider);
    final connected = ref.watch(wsConnectionProvider);

    return Scaffold(
      body: Column(
        children: [
          // Toolbar
          _buildToolbar(context, ref, sessions, selectedId, connected),
          // Main content
          Expanded(
            child: selectedId == null
                ? _buildEmptyState(context, ref)
                : _buildDashboardLayout(),
          ),
        ],
      ),
    );
  }

  Widget _buildToolbar(
    BuildContext context,
    WidgetRef ref,
    List<Map<String, dynamic>> sessions,
    String? selectedId,
    AsyncValue<bool> connected,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: const BoxDecoration(
        color: Color(0xFF1A1A2E),
        border: Border(bottom: BorderSide(color: Color(0xFF2A2A4A))),
      ),
      child: Row(
        children: [
          const Text(
            'ORCHESTRATION DASHBOARD',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.5,
              color: Color(0xFF6366F1),
            ),
          ),
          const SizedBox(width: 24),
          // New Session button
          FilledButton.icon(
            onPressed: () => _showLaunchDialog(context, ref),
            icon: const Icon(Icons.add, size: 16),
            label: const Text('New Session', style: TextStyle(fontSize: 12)),
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFF6366F1),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            ),
          ),
          const SizedBox(width: 8),
          // Team Config button
          OutlinedButton.icon(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const TeamConfigScreen()),
            ),
            icon: const Icon(Icons.group, size: 16),
            label: const Text('Team Config', style: TextStyle(fontSize: 12)),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              side: const BorderSide(color: Color(0xFF2A2A4A)),
            ),
          ),
          const Spacer(),
          // Session selector dropdown
          if (sessions.isNotEmpty)
            DropdownButton<String>(
              value: selectedId,
              hint: const Text('Select session',
                  style: TextStyle(color: Color(0xFF6B7280), fontSize: 12)),
              dropdownColor: const Color(0xFF1A1A2E),
              items: sessions.map((s) {
                final id = s['sessionId'] as String;
                final status = s['status'] as String? ?? 'unknown';
                return DropdownMenuItem(
                  value: id,
                  child: Text(
                    '${id.substring(0, 8)}... ($status)',
                    style: const TextStyle(fontSize: 12),
                  ),
                );
              }).toList(),
              onChanged: (id) {
                ref.read(selectedSessionIdProvider.notifier).state = id;
                if (id != null) {
                  ref.read(websocketServiceProvider).subscribeSession(id);
                }
              },
            ),
          const SizedBox(width: 16),
          // Connection indicator
          connected.when(
            data: (isConnected) => Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(
                color: isConnected ? const Color(0xFF22C55E) : const Color(0xFFEF4444),
                shape: BoxShape.circle,
              ),
            ),
            loading: () => const SizedBox(
              width: 10,
              height: 10,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
            error: (_, __) => Container(
              width: 10,
              height: 10,
              decoration: const BoxDecoration(
                color: Color(0xFFEF4444),
                shape: BoxShape.circle,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context, WidgetRef ref) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.dashboard_outlined, size: 64, color: const Color(0xFF6366F1).withValues(alpha: 0.4)),
          const SizedBox(height: 16),
          const Text(
            'No active session',
            style: TextStyle(color: Color(0xFF6B7280), fontSize: 16),
          ),
          const SizedBox(height: 8),
          const Text(
            'Launch a new session to begin monitoring',
            style: TextStyle(color: Color(0xFF4B5563), fontSize: 13),
          ),
          const SizedBox(height: 24),
          FilledButton.icon(
            onPressed: () => _showLaunchDialog(context, ref),
            icon: const Icon(Icons.rocket_launch, size: 16),
            label: const Text('Launch Session'),
            style: FilledButton.styleFrom(backgroundColor: const Color(0xFF6366F1)),
          ),
        ],
      ),
    );
  }

  Widget _buildDashboardLayout() {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Column(
        children: [
          // Top row: Agent Tree | Message Stream | Cost Panel
          Expanded(
            flex: 3,
            child: Row(
              children: [
                const Expanded(flex: 2, child: AgentTreePanel()),
                const SizedBox(width: 8),
                const Expanded(flex: 4, child: MessageStreamPanel()),
                const SizedBox(width: 8),
                Expanded(
                  flex: 2,
                  child: Column(
                    children: [
                      const Expanded(flex: 3, child: CostPanel()),
                      const SizedBox(height: 8),
                      const Expanded(flex: 1, child: RateLimitPanel()),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          // Bottom row: Tool Call Timeline | Task Board
          const Expanded(
            flex: 2,
            child: Row(
              children: [
                Expanded(flex: 3, child: ToolCallPanel()),
                SizedBox(width: 8),
                Expanded(flex: 2, child: TaskListPanel()),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showLaunchDialog(BuildContext context, WidgetRef ref) {
    final promptController = TextEditingController();
    String selectedModel = 'claude-sonnet-4-6';

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF1A1A2E),
        title: const Text('Launch Session', style: TextStyle(fontSize: 16)),
        content: SizedBox(
          width: 500,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                controller: promptController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Prompt',
                  hintText: 'Enter the agent prompt...',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: selectedModel,
                decoration: const InputDecoration(
                  labelText: 'Model',
                  border: OutlineInputBorder(),
                ),
                dropdownColor: const Color(0xFF1A1A2E),
                items: const [
                  DropdownMenuItem(value: 'claude-opus-4-6', child: Text('Claude Opus 4.6')),
                  DropdownMenuItem(value: 'claude-sonnet-4-6', child: Text('Claude Sonnet 4.6')),
                  DropdownMenuItem(value: 'claude-haiku-4-5', child: Text('Claude Haiku 4.5')),
                ],
                onChanged: (v) => selectedModel = v ?? selectedModel,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              if (promptController.text.isNotEmpty) {
                ref.read(websocketServiceProvider).launchSession(
                      prompt: promptController.text,
                      model: selectedModel,
                    );
                Navigator.pop(ctx);
              }
            },
            style: FilledButton.styleFrom(backgroundColor: const Color(0xFF6366F1)),
            child: const Text('Launch'),
          ),
        ],
      ),
    );
  }
}
