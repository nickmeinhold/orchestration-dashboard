import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/sdk_message.dart';
import 'websocket_provider.dart';
import 'session_provider.dart';

/// Live SDK message log for the selected session.
/// Uses a ring buffer to limit memory usage.
final messageStreamProvider =
    StateNotifierProvider<MessageStreamNotifier, List<TimestampedMessage>>(
  (ref) {
    final notifier = MessageStreamNotifier();
    final selectedId = ref.watch(selectedSessionIdProvider);

    ref.listen(wsFrameStreamProvider, (prev, next) {
      next.whenData((frame) {
        frame.mapOrNull(
          sdkMessage: (f) {
            if (f.sessionId == selectedId) {
              final msg = SdkMessage.fromJson(f.message);
              notifier.addMessage(TimestampedMessage(
                message: msg,
                timestamp: f.timestamp,
              ));
            }
          },
        );
      });
    });
    return notifier;
  },
);

class TimestampedMessage {
  final SdkMessage message;
  final int timestamp;
  const TimestampedMessage({required this.message, required this.timestamp});
}

class MessageStreamNotifier extends StateNotifier<List<TimestampedMessage>> {
  static const int maxMessages = 1000;

  MessageStreamNotifier() : super([]);

  void addMessage(TimestampedMessage msg) {
    final newState = [...state, msg];
    if (newState.length > maxMessages) {
      state = newState.sublist(newState.length - maxMessages);
    } else {
      state = newState;
    }
  }

  void clear() {
    state = [];
  }
}
