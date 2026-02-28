import 'package:flutter/material.dart';

/// Rate limit indicator panel.
class RateLimitPanel extends StatelessWidget {
  final double usagePercent;
  final String statusText;

  const RateLimitPanel({
    super.key,
    this.usagePercent = 0.0,
    this.statusText = 'OK',
  });

  @override
  Widget build(BuildContext context) {
    final color = usagePercent > 0.8
        ? const Color(0xFFEF4444)
        : usagePercent > 0.5
            ? const Color(0xFFF59E0B)
            : const Color(0xFF22C55E);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.speed, size: 16, color: Color(0xFF6366F1)),
                SizedBox(width: 8),
                Text(
                  'RATE LIMIT',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.2,
                    color: Color(0xFF9CA3AF),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    color: color,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  '$statusText (${(usagePercent * 100).toInt()}%)',
                  style: TextStyle(color: color, fontSize: 13, fontWeight: FontWeight.w600),
                ),
              ],
            ),
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: usagePercent,
                backgroundColor: const Color(0xFF2A2A4A),
                valueColor: AlwaysStoppedAnimation(color),
                minHeight: 6,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
