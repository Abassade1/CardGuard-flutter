import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../data/models/subscription.dart';
import '../../../shared/widgets/cg_card.dart';

class PriceHistoryChart extends StatelessWidget {
  const PriceHistoryChart({required this.subscription, super.key});

  final Subscription subscription;

  List<_BarEntry> _generateHistory() {
    final months = <String>[
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
    ];
    final baseAmount = subscription.previousAmountCad ?? subscription.amountCad;
    return List.generate(12, (i) {
      final changed = subscription.hasPriceChanged && i >= 10;
      return _BarEntry(
        month: months[i],
        amount: changed ? subscription.amountCad : baseAmount,
        isHighlighted: changed,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final history = _generateHistory();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return CgCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'PRICE HISTORY',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: isDark ? AppColors.gray400 : AppColors.gray400,
              letterSpacing: 0.6,
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          SizedBox(
            height: 140,
            child: BarChart(
              BarChartData(
                alignment: BarChartAlignment.spaceAround,
                maxY: subscription.amountCad * 1.3,
                barTouchData: BarTouchData(
                  touchTooltipData: BarTouchTooltipData(
                    tooltipBgColor: AppColors.gray900,
                    getTooltipItem: (group, groupIndex, rod, rodIndex) =>
                        BarTooltipItem(
                      CurrencyFormatter.formatCad(rod.toY),
                      const TextStyle(
                        color: AppColors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 11,
                      ),
                    ),
                  ),
                ),
                titlesData: FlTitlesData(
                  rightTitles: const AxisTitles(),
                  topTitles: const AxisTitles(),
                  leftTitles: const AxisTitles(),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        final index = value.toInt();
                        if (index < 0 || index >= history.length) {
                          return const SizedBox.shrink();
                        }
                        if (index % 2 != 0) {
                          return const SizedBox.shrink();
                        }
                        return Text(
                          history[index].month,
                          style: TextStyle(
                            fontSize: 9,
                            color: isDark
                                ? AppColors.gray400
                                : AppColors.gray400,
                          ),
                        );
                      },
                    ),
                  ),
                ),
                gridData: const FlGridData(show: false),
                borderData: FlBorderData(show: false),
                barGroups: List.generate(
                  history.length,
                  (i) => BarChartGroupData(
                    x: i,
                    barRods: [
                      BarChartRodData(
                        toY: history[i].amount,
                        color: history[i].isHighlighted
                            ? AppColors.coral600
                            : AppColors.teal400,
                        width: 14,
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(4),
                        ),
                      ),
                    ],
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

class _BarEntry {
  const _BarEntry({
    required this.month,
    required this.amount,
    this.isHighlighted = false,
  });

  final String month;
  final double amount;
  final bool isHighlighted;
}
