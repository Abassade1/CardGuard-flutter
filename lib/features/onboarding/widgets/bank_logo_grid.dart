import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../shared/widgets/cg_card.dart';

class BankInfo {
  const BankInfo({required this.name, required this.color, required this.abbr});
  final String name;
  final Color color;
  final String abbr;
}

const _banks = [
  BankInfo(name: 'TD Bank', color: Color(0xFF2E8B57), abbr: 'TD'),
  BankInfo(name: 'RBC', color: Color(0xFF003DA5), abbr: 'RBC'),
  BankInfo(name: 'Scotiabank', color: Color(0xFFEC111A), abbr: 'BNS'),
  BankInfo(name: 'BMO', color: Color(0xFF0075BE), abbr: 'BMO'),
  BankInfo(name: 'CIBC', color: Color(0xFF8B0000), abbr: 'CIBC'),
  BankInfo(name: 'EQ Bank', color: Color(0xFFFF6B00), abbr: 'EQ'),
];

class BankLogoGrid extends StatelessWidget {
  const BankLogoGrid({required this.onBankSelected, super.key});

  final ValueChanged<String> onBankSelected;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: AppSpacing.md,
        crossAxisSpacing: AppSpacing.md,
        childAspectRatio: 1.1,
      ),
      itemCount: _banks.length,
      itemBuilder: (context, index) {
        final bank = _banks[index];
        return CgCard(
          onTap: () => onBankSelected(bank.name),
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: bank.color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: Text(
                    bank.abbr,
                    style: TextStyle(
                      color: bank.color,
                      fontWeight: FontWeight.w700,
                      fontSize: 12,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                bank.name,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: AppColors.gray900,
                ),
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        );
      },
    );
  }
}
