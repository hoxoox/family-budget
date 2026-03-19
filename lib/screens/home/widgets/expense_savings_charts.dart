import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../providers/budget_provider.dart';
import '../../../theme/app_colors.dart';

class ExpenseSavingsCharts extends StatelessWidget {
  const ExpenseSavingsCharts({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Expanded(child: _PieChartCard(title: 'المصروفات', titleEn: 'EXPENSES', isExpense: true)),
          const SizedBox(width: 12),
          Expanded(child: _PieChartCard(title: 'الادخار', titleEn: 'SAVINGS', isExpense: false)),
        ],
      ),
    );
  }
}

class _PieChartCard extends StatelessWidget {
  final String title;
  final String titleEn;
  final bool isExpense;

  const _PieChartCard({
    required this.title,
    required this.titleEn,
    required this.isExpense,
  });

  static const _colors = [
    Color(0xFF9575CD),
    Color(0xFFE1BEE7),
    Color(0xFFD1C4E9),
    Color(0xFFB39DDB),
    Color(0xFF7E57C2),
    Color(0xFFCE93D8),
  ];

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<BudgetProvider>();
    final breakdown = isExpense
        ? provider.getExpenseBreakdown()
        : provider.getSavingsBreakdown();

    final total = breakdown.values.fold(0.0, (a, b) => a + b);

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
          Text(
            titleEn,
            style: const TextStyle(fontSize: 9, color: AppColors.textSecondary),
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 100,
            child: breakdown.isEmpty
                ? const Center(
                    child: Text('No data', style: TextStyle(color: AppColors.textLight)),
                  )
                : PieChart(
                    PieChartData(
                      sectionsSpace: 2,
                      centerSpaceRadius: 20,
                      sections: breakdown.entries.toList().asMap().entries.map((entry) {
                        final idx = entry.key;
                        final mapEntry = entry.value;
                        final percent = total > 0
                            ? (mapEntry.value / total * 100).round()
                            : 0;
                        return PieChartSectionData(
                          color: _colors[idx % _colors.length],
                          value: mapEntry.value,
                          title: '$percent%',
                          radius: 28,
                          titleStyle: const TextStyle(
                            fontSize: 9,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        );
                      }).toList(),
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
