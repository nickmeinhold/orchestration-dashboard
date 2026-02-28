import 'package:flutter/material.dart';

/// Color-coded status pill widget.
class StatusBadge extends StatelessWidget {
  final String label;
  final Color color;

  const StatusBadge({super.key, required this.label, required this.color});

  factory StatusBadge.fromStatus(String status) {
    final color = switch (status) {
      'running' => const Color(0xFF22C55E),
      'completed' => const Color(0xFF3B82F6),
      'error' => const Color(0xFFEF4444),
      'interrupted' => const Color(0xFFF59E0B),
      'idle' => const Color(0xFF6B7280),
      'pending' => const Color(0xFF8B5CF6),
      'in_progress' => const Color(0xFF22C55E),
      'failed' => const Color(0xFFEF4444),
      _ => const Color(0xFF6B7280),
    };
    return StatusBadge(label: status, color: color);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Text(
        label.toUpperCase(),
        style: TextStyle(
          color: color,
          fontSize: 10,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}
