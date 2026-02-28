import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/tool_call.dart';
import 'websocket_provider.dart';
import 'session_provider.dart';

/// Tool call log for the selected session.
final toolCallProvider =
    StateNotifierProvider<ToolCallNotifier, List<ToolCall>>(
  (ref) {
    final notifier = ToolCallNotifier();
    final selectedId = ref.watch(selectedSessionIdProvider);

    ref.listen(wsFrameStreamProvider, (prev, next) {
      next.whenData((frame) {
        frame.mapOrNull(
          toolCallUpdate: (f) {
            if (f.sessionId == selectedId) {
              notifier.upsertToolCall(ToolCall.fromJson(f.toolCall));
            }
          },
        );
      });
    });
    return notifier;
  },
);

class ToolCallNotifier extends StateNotifier<List<ToolCall>> {
  ToolCallNotifier() : super([]);

  void upsertToolCall(ToolCall toolCall) {
    final idx = state.indexWhere((t) => t.id == toolCall.id);
    if (idx >= 0) {
      state = [...state]..[idx] = toolCall;
    } else {
      state = [...state, toolCall];
    }
  }

  void clear() {
    state = [];
  }
}
