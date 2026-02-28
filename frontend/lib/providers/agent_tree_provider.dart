import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/agent_node.dart';
import 'websocket_provider.dart';
import 'session_provider.dart';

/// Agent hierarchy for the selected session.
final agentTreeProvider = StateNotifierProvider<AgentTreeNotifier, AgentNode?>(
  (ref) {
    final notifier = AgentTreeNotifier();
    final selectedId = ref.watch(selectedSessionIdProvider);

    ref.listen(wsFrameStreamProvider, (prev, next) {
      next.whenData((frame) {
        frame.mapOrNull(
          agentTreeUpdate: (f) {
            if (f.sessionId == selectedId) {
              notifier.updateTree(AgentNode.fromJson(f.tree));
            }
          },
        );
      });
    });
    return notifier;
  },
);

class AgentTreeNotifier extends StateNotifier<AgentNode?> {
  AgentTreeNotifier() : super(null);

  void updateTree(AgentNode tree) {
    state = tree;
  }

  void clear() {
    state = null;
  }
}
