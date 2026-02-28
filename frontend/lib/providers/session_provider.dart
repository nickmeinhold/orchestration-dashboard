import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'websocket_provider.dart';

/// Tracks the list of active sessions.
final sessionListProvider =
    StateNotifierProvider<SessionListNotifier, List<Map<String, dynamic>>>(
  (ref) {
    final notifier = SessionListNotifier();
    ref.listen(wsFrameStreamProvider, (prev, next) {
      next.whenData((frame) {
        frame.map(
          sdkMessage: (_) {},
          sessionCreated: (f) => notifier.addSession({
            'sessionId': f.sessionId,
            'status': 'running',
            ...f.config,
            'startedAt': f.timestamp,
          }),
          sessionEnded: (f) => notifier.updateSessionStatus(f.sessionId, 'completed'),
          sessionList: (f) => notifier.setSessions(f.sessions),
          agentTreeUpdate: (_) {},
          costUpdate: (_) {},
          toolCallUpdate: (_) {},
          taskUpdate: (_) {},
          rateLimitUpdate: (_) {},
          error: (_) {},
          heartbeat: (_) {},
          unknown: (_) {},
        );
      });
    });
    return notifier;
  },
);

class SessionListNotifier extends StateNotifier<List<Map<String, dynamic>>> {
  SessionListNotifier() : super([]);

  void addSession(Map<String, dynamic> session) {
    state = [...state, session];
  }

  void setSessions(List<Map<String, dynamic>> sessions) {
    state = sessions;
  }

  void updateSessionStatus(String sessionId, String status) {
    state = [
      for (final s in state)
        if (s['sessionId'] == sessionId)
          {...s, 'status': status}
        else
          s,
    ];
  }

  void removeSession(String sessionId) {
    state = state.where((s) => s['sessionId'] != sessionId).toList();
  }
}

/// Currently selected/focused session ID.
final selectedSessionIdProvider = StateProvider<String?>((ref) => null);
