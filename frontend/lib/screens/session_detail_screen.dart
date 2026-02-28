import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../widgets/panels/message_stream_panel.dart';
import '../widgets/panels/cost_panel.dart';
import '../widgets/panels/agent_tree_panel.dart';

/// Deep-dive single session view.
class SessionDetailScreen extends ConsumerWidget {
  final String sessionId;

  const SessionDetailScreen({super.key, required this.sessionId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Session ${sessionId.substring(0, 8)}...'),
        backgroundColor: const Color(0xFF1A1A2E),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            const Expanded(flex: 2, child: AgentTreePanel()),
            const SizedBox(width: 16),
            const Expanded(flex: 4, child: MessageStreamPanel()),
            const SizedBox(width: 16),
            const Expanded(flex: 2, child: CostPanel()),
          ],
        ),
      ),
    );
  }
}
