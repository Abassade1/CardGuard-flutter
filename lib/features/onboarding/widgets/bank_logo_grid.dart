import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/utils/logo_urls.dart';

class BankInfo {
  const BankInfo({
    required this.name,
    required this.color,
  });

  final String name;
  final Color color;
}

const _banks = [
  BankInfo(name: 'TD Bank', color: Color(0xFF34A853)),
  BankInfo(name: 'RBC', color: Color(0xFF003DA5)),
  BankInfo(name: 'Scotiabank', color: Color(0xFFEC111A)),
  BankInfo(name: 'BMO', color: Color(0xFF0075BE)),
  BankInfo(name: 'CIBC', color: Color(0xFF8B0000)),
  BankInfo(name: 'EQ Bank', color: Color(0xFFFF6B00)),
];

class BankLogoGrid extends StatelessWidget {
  const BankLogoGrid({required this.onBankSelected, super.key});

  final ValueChanged<String> onBankSelected;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: AppSpacing.sm,
        crossAxisSpacing: AppSpacing.sm,
        childAspectRatio: 1.05,
      ),
      itemCount: _banks.length,
      itemBuilder: (context, index) {
        final bank = _banks[index];
        final logoUrl = LogoUrls.forBank(bank.name);

        return GestureDetector(
          onTap: () => onBankSelected(bank.name),
          child: Container(
            decoration: BoxDecoration(
              color: isDark
                  ? AppColors.surfaceElevatedDark
                  : AppColors.surfaceLight,
              borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
              border: Border.all(
                color: isDark ? AppColors.borderDark : AppColors.borderLight,
                width: 0.5,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: isDark
                        ? AppColors.surfaceSecondaryDark
                        : AppColors.surfaceSecondaryLight,
                    borderRadius:
                        BorderRadius.circular(AppSpacing.radiusSm),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Padding(
                    padding: const EdgeInsets.all(6),
                    child: Image.network(
                      logoUrl,
                      fit: BoxFit.contain,
                      errorBuilder: (_, __, ___) => Center(
                        child: Text(
                          bank.name.substring(0, 2).toUpperCase(),
                          style: TextStyle(
                            color: bank.color,
                            fontWeight: FontWeight.w800,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  bank.name,
                  style: AppTypography.caption.copyWith(
                    fontWeight: FontWeight.w600,
                    color: isDark
                        ? AppColors.textPrimaryDark
                        : AppColors.textPrimaryLight,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
