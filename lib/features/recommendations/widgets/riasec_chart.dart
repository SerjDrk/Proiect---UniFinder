import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:unifinder/domain/models/riasec_profile.dart';

class RiasecChart extends StatelessWidget {
  const RiasecChart({super.key, required this.profile});

  final RiasecProfile profile;

  @override
  Widget build(BuildContext context) {
    final data = profile.toShortMap();
    final items = data.entries.toList();
    return SizedBox(
      height: 220,
      child: BarChart(
        BarChartData(
          alignment: BarChartAlignment.spaceAround,
          titlesData: FlTitlesData(
            leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: true, reservedSize: 32)),
            rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, meta) {
                  final idx = value.toInt();
                  if (idx < 0 || idx >= items.length) return const SizedBox.shrink();
                  return Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(items[idx].key),
                  );
                },
              ),
            ),
          ),
          gridData: const FlGridData(show: true),
          borderData: FlBorderData(show: false),
          barGroups: [
            for (var i = 0; i < items.length; i++)
              BarChartGroupData(
                x: i,
                barRods: [
                  BarChartRodData(
                    toY: (items[i].value * 100).clamp(0, 100),
                    gradient: const LinearGradient(colors: [Color(0xFF0054A6), Color(0xFF00A89C)]),
                    borderRadius: BorderRadius.circular(8),
                    width: 18,
                  )
                ],
              )
          ],
        ),
      ),
    );
  }
}
