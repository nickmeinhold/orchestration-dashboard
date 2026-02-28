import 'dart:async';
import 'package:flutter/material.dart';

/// Running timer that displays elapsed time since a start timestamp.
class LiveElapsedTimer extends StatefulWidget {
  final int startTimestamp;
  final int? endTimestamp;

  const LiveElapsedTimer({
    super.key,
    required this.startTimestamp,
    this.endTimestamp,
  });

  @override
  State<LiveElapsedTimer> createState() => _LiveElapsedTimerState();
}

class _LiveElapsedTimerState extends State<LiveElapsedTimer> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    if (widget.endTimestamp == null) {
      _timer = Timer.periodic(const Duration(seconds: 1), (_) {
        if (mounted) setState(() {});
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final end = widget.endTimestamp ?? DateTime.now().millisecondsSinceEpoch;
    final elapsed = Duration(milliseconds: end - widget.startTimestamp);
    final minutes = elapsed.inMinutes;
    final seconds = elapsed.inSeconds % 60;

    return Text(
      '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}',
      style: TextStyle(
        color: widget.endTimestamp == null
            ? const Color(0xFF22C55E)
            : const Color(0xFF6B7280),
        fontFamily: 'monospace',
        fontSize: 13,
      ),
    );
  }
}
