import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/cost_snapshot.dart';
import 'websocket_provider.dart';
import 'session_provider.dart';

/// Cost aggregation for the selected session.
final costProvider = StateNotifierProvider<CostNotifier, CostSnapshot>(
  (ref) {
    final notifier = CostNotifier();
    final selectedId = ref.watch(selectedSessionIdProvider);

    ref.listen(wsFrameStreamProvider, (prev, next) {
      next.whenData((frame) {
        frame.mapOrNull(
          costUpdate: (f) {
            if (f.sessionId == selectedId) {
              notifier.updateCost(CostSnapshot.fromJson(f.cost));
            }
          },
        );
      });
    });
    return notifier;
  },
);

class CostNotifier extends StateNotifier<CostSnapshot> {
  CostNotifier() : super(const CostSnapshot());

  void updateCost(CostSnapshot cost) {
    state = cost;
  }

  void reset() {
    state = const CostSnapshot();
  }
}
