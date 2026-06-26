import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../shared/widgets/cg_card.dart';

class MonthlyChartWidget extends StatelessWidget {
  const MonthlyChartWidget({super.key});

  static const _mockMonthlyData = [
    _MonthData('Jan', 245.50),
    _MonthData('Feb', 252.90),
    _MonthData('Mar', 268.80),
    _MonthData('Apr', 275.40),
    _MonthData('May', 282.90),
    _MonthData('Jun', 292.90),
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return CgCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'MONTHLY SPEND TREND',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: isDark ? AppColors.gray400 : AppColors.gray400,
              letterSpacing: 0.6,
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          SizedBox(
            height: 180,
            child: LineChart(
              LineChartData(
                gridData: const FlGridData(show: false),
                titlesData: FlTitlesData(
                  rightTitles: const AxisTitles(),
                  topTitles: const AxisTitles(),
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 50,
                      getTitlesWidget: (value, meta) {
                        return Text(
                          CurrencyFormatter.formatCad(value),
                          style: TextStyle(
                            fontSize: 9,
                            color: isDark
                                ? AppColors.gray400
                                : AppColors.gray400,
                          ),
                        );
                      },
                      interval: 25,
                    ),
                  ),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        final index = value.toInt();
                        if (index < 0 ||
                            index >= _mockMonthlyData.length) {
                          return const SizedBox.shrink();
                        }
                        return Text(
                          _mockMonthlyData[index].month,
                          style: TextStyle(
                            fontSize: 10,
                            color: isDark
                                ? AppColors.gray400
                                : AppColors.gray400,
                          ),
                        );
                      },
                    ),
                  ),
                ),
                borderData: FlBorderData(show: false),
                minY: 230,
                maxY: 310,
                lineBarsData: [
                  LineChartBarData(
                    spots: List.generate(
                      _mockMonthlyData.length,
                      (i) => FlSpot(
                        i.toDouble(),
                        _mockMonthlyData[i].amount,
                      ),
                    ),
                    isCurved: true,
                    color: AppColors.teal600,
                    barWidth: 2.5,
                    dotData: FlDotData(
                      getDotPainter: (spot, percent, barData, index) =>
                          FlDotCirclePainter(
                        radius: 4,
                        color: AppColors.teal600,
                        strokeWidth: 2,
                        strokeColor: AppColors.white,
                      ),
                    ),
                    belowBarData: BarAreaData(
                      show: true,
                      color: AppColors.teal50.withOpacity(0.5),
                    ),
                  ),
                ],
                lineTouchData: LineTouchData(
                  touchTooltipData: LineTouchTooltipData(
                    tooltipBgColor: AppColors.gray900,
                    getTooltipItems: (spots) => spots
                        .map(
                          (s) => LineTooltipItem(
                            CurrencyFormatter.formatCad(s.y),
                            const TextStyle(
                              color: AppColors.white,
                              fontWeight: FontWeight.w600,
                              fontSize: 12,
                            ),
                          ),
                        )
                        .toList(),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MonthData {
  const _MonthData(this.month, this.amount);
  final String month;
  final double amount;
}
