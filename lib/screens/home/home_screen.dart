import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../models/transaction_model.dart';
import '../../theme/app_colors.dart';
import 'widgets/summary_cards.dart';
import 'widgets/planned_vs_actual_chart.dart';
import 'widgets/expense_savings_charts.dart';
import 'widgets/available_balance_widget.dart';
import 'widgets/category_table.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final dateStr = DateFormat('MMMM yyyy').format(now);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0,
        title: const Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'HOME',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
            Text(
              'الرئيسية',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.person_outline, color: AppColors.textPrimary),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 12),
            // Summary Cards
            const SummaryCards(),
            const SizedBox(height: 16),
            // Date
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                dateStr,
                style: const TextStyle(
                  fontSize: 12,
                  color: AppColors.textSecondary,
                ),
              ),
            ),
            const SizedBox(height: 8),
            // Planned vs Actual Chart
            const PlannedVsActualChart(),
            const SizedBox(height: 16),
            // Pie Charts
            const ExpenseSavingsCharts(),
            const SizedBox(height: 16),
            // Available Balance
            const AvailableBalanceWidget(),
            const SizedBox(height: 16),
            // Bills Table
            const CategoryTable(
              titleAr: 'الفواتير',
              titleEn: 'BILLS',
              type: TransactionType.bill,
              accentColor: AppColors.bills,
            ),
            const SizedBox(height: 8),
            // Expenses Table
            const CategoryTable(
              titleAr: 'المصروفات',
              titleEn: 'EXPENSES',
              type: TransactionType.expense,
              accentColor: AppColors.expenses,
            ),
            const SizedBox(height: 8),
            // Savings Table
            const CategoryTable(
              titleAr: 'الادخار',
              titleEn: 'SAVINGS',
              type: TransactionType.savings,
              accentColor: AppColors.savings,
            ),
            const SizedBox(height: 8),
            // Debt Table
            const CategoryTable(
              titleAr: 'الديون',
              titleEn: 'DEBT',
              type: TransactionType.debt,
              accentColor: AppColors.debt,
            ),
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }
}
