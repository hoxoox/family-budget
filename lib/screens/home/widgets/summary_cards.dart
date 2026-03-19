import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../providers/budget_provider.dart';
import '../../../theme/app_colors.dart';

class SummaryCards extends StatelessWidget {
  const SummaryCards({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<BudgetProvider>();

    return SizedBox(
      height: 80,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          _SummaryCard(
            titleEn: 'TOTAL INCOME',
            titleAr: 'إجمالي الدخل',
            amount: provider.totalIncome,
            color: AppColors.income,
          ),
          _SummaryCard(
            titleEn: 'TOTAL BILLS',
            titleAr: 'إجمالي الفواتير',
            amount: provider.totalBills,
            color: AppColors.bills,
          ),
          _SummaryCard(
            titleEn: 'TOTAL EXPENSES',
            titleAr: 'إجمالي المصروفات',
            amount: provider.totalExpenses,
            color: AppColors.expenses,
          ),
          _SummaryCard(
            titleEn: 'TOTAL SAVINGS',
            titleAr: 'إجمالي الادخار',
            amount: provider.totalSavings,
            color: AppColors.savings,
          ),
          _SummaryCard(
            titleEn: 'TOTAL DEBT',
            titleAr: 'إجمالي الدين',
            amount: provider.totalDebt,
            color: AppColors.debt,
          ),
        ],
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  final String titleEn;
  final String titleAr;
  final double amount;
  final Color color;

  const _SummaryCard({
    required this.titleEn,
    required this.titleAr,
    required this.amount,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 140,
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            children: [
              Text(
                titleAr,
                style: TextStyle(
                  fontSize: 10,
                  color: color,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          Text(
            titleEn,
            style: const TextStyle(
              fontSize: 8,
              color: AppColors.textSecondary,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '\$${amount.toStringAsFixed(0)}',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
