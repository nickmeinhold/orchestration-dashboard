import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/cost_provider.dart';
import '../../utils/cost_calculator.dart';

/// Cost/token dashboard panel.
class CostPanel extends ConsumerWidget {
  const CostPanel({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cost = ref.watch(costProvider);

    return Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: const BoxDecoration(
              border: Border(bottom: BorderSide(color: Color(0xFF2A2A4A))),
            ),
            child: const Row(
              children: [
                Icon(Icons.attach_money, size: 16, color: Color(0xFF22C55E)),
                SizedBox(width: 8),
                Text(
                  'COST',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.2,
                    color: Color(0xFF9CA3AF),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Total cost
                  Text(
                    CostCalculator.formatCost(cost.totalCost),
                    style: const TextStyle(
                      color: Color(0xFF22C55E),
                      fontSize: 28,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 12),
                  // Token stats
                  _buildTokenRow('Input', cost.inputTokens, const Color(0xFF3B82F6)),
                  const SizedBox(height: 4),
                  _buildTokenRow('Output', cost.outputTokens, const Color(0xFFC084FC)),
                  if (cost.cacheReadTokens > 0) ...[
                    const SizedBox(height: 4),
                    _buildTokenRow('Cache Read', cost.cacheReadTokens, const Color(0xFF6B7280)),
                  ],
                  if (cost.cacheWriteTokens > 0) ...[
                    const SizedBox(height: 4),
                    _buildTokenRow('Cache Write', cost.cacheWriteTokens, const Color(0xFF6B7280)),
                  ],
                  const SizedBox(height: 12),
                  // Per-model breakdown
                  if (cost.perModel.isNotEmpty) ...[
                    const Text(
                      'PER MODEL',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 1,
                        color: Color(0xFF6B7280),
                      ),
                    ),
                    const SizedBox(height: 4),
                    ...cost.perModel.entries.map((e) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: 2),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                e.key.replaceAll('claude-', ''),
                                style: const TextStyle(
                                    color: Color(0xFF9CA3AF), fontSize: 11),
                              ),
                              Text(
                                CostCalculator.formatCost(e.value.cost),
                                style: const TextStyle(
                                    color: Color(0xFFD1D5DB), fontSize: 11),
                              ),
                            ],
                          ),
                        )),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTokenRow(String label, int tokens, Color color) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(color: color, fontSize: 11)),
        Text(
          CostCalculator.formatTokens(tokens),
          style: const TextStyle(color: Color(0xFFD1D5DB), fontSize: 11),
        ),
      ],
    );
  }
}
