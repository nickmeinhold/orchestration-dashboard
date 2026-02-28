import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../models/cost_snapshot.dart';

/// Cumulative cost over time chart.
class CostTimelineChart extends StatelessWidget {
  final List<CostPoint> history;

  const CostTimelineChart({super.key, required this.history});

  @override
  Widget build(BuildContext context) {
    if (history.length < 2) {
      return const SizedBox(
        height: 120,
        child: Center(
          child: Text('Insufficient data', style: TextStyle(color: Color(0xFF6B7280))),
        ),
      );
    }

    final startTime = history.first.timestamp;
    final spots = history
        .map((p) => FlSpot(
              (p.timestamp - startTime) / 1000.0,
              p.cost,
            ))
        .toList();

    return SizedBox(
      height: 120,
      child: LineChart(
        LineChartData(
          gridData: FlGridData(
            show: true,
            drawVerticalLine: false,
            horizontalInterval: _calcInterval(spots),
            getDrawingHorizontalLine: (value) => FlLine(
              color: const Color(0xFF2A2A4A),
              strokeWidth: 1,
            ),
          ),
          titlesData: FlTitlesData(
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 40,
                getTitlesWidget: (value, meta) => Text(
                  '\$${value.toStringAsFixed(2)}',
                  style: const TextStyle(color: Color(0xFF6B7280), fontSize: 9),
                ),
              ),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, meta) => Text(
                  '${value.toInt()}s',
                  style: const TextStyle(color: Color(0xFF6B7280), fontSize: 9),
                ),
              ),
            ),
            topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          ),
          borderData: FlBorderData(
            show: true,
            border: const Border(
              bottom: BorderSide(color: Color(0xFF2A2A4A)),
              left: BorderSide(color: Color(0xFF2A2A4A)),
            ),
          ),
          lineBarsData: [
            LineChartBarData(
              spots: spots,
              isCurved: true,
              color: const Color(0xFF6366F1),
              barWidth: 2,
              isStrokeCapRound: true,
              dotData: const FlDotData(show: false),
              belowBarData: BarAreaData(
                show: true,
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    const Color(0xFF6366F1).withValues(alpha: 0.3),
                    const Color(0xFF6366F1).withValues(alpha: 0.0),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  double _calcInterval(List<FlSpot> spots) {
    if (spots.isEmpty) return 1;
    final maxY = spots.map((s) => s.y).reduce((a, b) => a > b ? a : b);
    if (maxY <= 0) return 0.01;
    return maxY / 4;
  }
}
