import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../models/cost_snapshot.dart';

/// Real-time token burn sparkline chart.
class TokenBurnChart extends StatelessWidget {
  final List<CostPoint> history;

  const TokenBurnChart({super.key, required this.history});

  @override
  Widget build(BuildContext context) {
    if (history.isEmpty) {
      return const SizedBox(
        height: 60,
        child: Center(
          child: Text('No data', style: TextStyle(color: Color(0xFF6B7280), fontSize: 11)),
        ),
      );
    }

    final spots = history
        .asMap()
        .entries
        .map((e) => FlSpot(e.key.toDouble(), e.value.cost))
        .toList();

    return SizedBox(
      height: 60,
      child: LineChart(
        LineChartData(
          gridData: const FlGridData(show: false),
          titlesData: const FlTitlesData(show: false),
          borderData: FlBorderData(show: false),
          lineBarsData: [
            LineChartBarData(
              spots: spots,
              isCurved: true,
              color: const Color(0xFF22C55E),
              barWidth: 2,
              isStrokeCapRound: true,
              dotData: const FlDotData(show: false),
              belowBarData: BarAreaData(
                show: true,
                color: const Color(0xFF22C55E).withValues(alpha: 0.1),
              ),
            ),
          ],
          lineTouchData: const LineTouchData(enabled: false),
        ),
      ),
    );
  }
}
