import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Configure agent teams.
class TeamConfigScreen extends ConsumerWidget {
  const TeamConfigScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Team Configuration'),
        backgroundColor: const Color(0xFF1A1A2E),
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.group_add, size: 64, color: const Color(0xFF6366F1).withValues(alpha: 0.4)),
            const SizedBox(height: 16),
            const Text(
              'Team Configuration',
              style: TextStyle(color: Color(0xFF6B7280), fontSize: 16),
            ),
            const SizedBox(height: 8),
            const Text(
              'Define agent teams and assign tasks for coordinated execution.',
              style: TextStyle(color: Color(0xFF4B5563), fontSize: 13),
            ),
            const SizedBox(height: 24),
            const Text(
              'Coming in Phase 4',
              style: TextStyle(color: Color(0xFF4B5563), fontSize: 11),
            ),
          ],
        ),
      ),
    );
  }
}
