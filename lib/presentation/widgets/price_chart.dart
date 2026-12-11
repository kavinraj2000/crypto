import 'package:crypto/core/theme/app_theme.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class PriceChart extends StatelessWidget {
  const PriceChart({super.key, required this.points, this.color = AppStyle.accent});
  final List<double> points;
  final Color color;

  @override
  Widget build(BuildContext context) {
    if (points.isEmpty) {
      return Center(child: Text('No chart data', style: AppStyle.text(14, color: AppStyle.mutedDark)));
    }
    final spots = points.asMap().entries.map((e) => FlSpot(e.key.toDouble(), e.value)).toList();
    final minY = points.reduce((a, b) => a < b ? a : b);
    final maxY = points.reduce((a, b) => a > b ? a : b);
    final range = (maxY - minY).abs();
    final pad = range * 0.12;
    final interval = range == 0 ? 1.0 : range / 4;

    return LineChart(
      LineChartData(
        minY: minY - pad,
        maxY: maxY + pad,
        gridData: FlGridData(
          show: true,
          drawVerticalLine: false,
          horizontalInterval: interval,
          getDrawingHorizontalLine: (_) =>
              const FlLine(color: AppStyle.strokeDark, strokeWidth: 1, dashArray: [4, 4]),
        ),
        titlesData: FlTitlesData(
          show: true,
          leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          bottomTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 52,
              interval: interval,
              getTitlesWidget: (v, meta) => Padding(
                padding: const EdgeInsets.only(left: 6),
                child: Text('\$${v.toStringAsFixed(v.abs() < 10 ? 2 : 0)}',
                    style: AppStyle.text(10, color: AppStyle.mutedDark)),
              ),
            ),
          ),
        ),
        borderData: FlBorderData(show: false),
        lineTouchData: LineTouchData(
          getTouchedSpotIndicator: (bar, indexes) => indexes
              .map((_) => TouchedSpotIndicatorData(
                    const FlLine(color: Colors.white24, strokeWidth: 1),
                    FlDotData(
                      getDotPainter: (s, p, b, i) =>
                          FlDotCirclePainter(radius: 5, color: color, strokeWidth: 2, strokeColor: Colors.white),
                    ),
                  ))
              .toList(),
          touchTooltipData: LineTouchTooltipData(
            getTooltipColor: (_) => AppStyle.accent,
            getTooltipItems: (items) => items
                .map((i) => LineTooltipItem(
                    '\$${i.y.toStringAsFixed(2)}', AppStyle.text(12, w: FontWeight.w700, color: Colors.white)))
                .toList(),
          ),
        ),
        lineBarsData: [
          LineChartBarData(
            spots: spots,
            isCurved: true,
            preventCurveOverShooting: true,
            color: color,
            barWidth: 2.5,
            dotData: const FlDotData(show: false),
            belowBarData: BarAreaData(
              show: true,
              gradient: LinearGradient(
                colors: [color.withValues(alpha: 0.35), color.withValues(alpha: 0.0)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
        ],
      ),
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeOut,
    );
  }
}