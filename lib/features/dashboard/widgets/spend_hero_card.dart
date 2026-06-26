import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/currency_formatter.dart';
import '../providers/dashboard_provider.dart';

class SpendHeroCard extends StatelessWidget {
  const SpendHeroCard({required this.stats, super.key});

  final DashboardStats stats;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Monthly spend '
          '${CurrencyFormatter.semanticCad(stats.totalMonthlyCad)}',
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(AppSpacing.xl),
        decoration: BoxDecoration(
          color: AppColors.teal600,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.teal800, width: 0.5),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'MONTHLY SPEND',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w500,
                color: AppColors.teal100,
                letterSpacing: 0.6,
              ),
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              CurrencyFormatter.formatCad(stats.totalMonthlyCad),
              style: const TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.w700,
                color: AppColors.white,
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            Row(
              children: [
                _MiniStat(
                  value: '${stats.activeCount}',
                  label: 'Active',
                ),
                const SizedBox(width: AppSpacing.xl),
                _MiniStat(
                  value: '${stats.alertCount}',
                  label: 'Alerts',
                ),
                const SizedBox(width: AppSpacing.xl),
                _MiniStat(
                  value: '${stats.ghostSubCount}',
                  label: 'Ghost subs',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _MiniStat extends StatelessWidget {
  const _MiniStat({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AppColors.white,
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            fontSize: 11,
            color: AppColors.teal100,
          ),
        ),
      ],
    );
  }
}
