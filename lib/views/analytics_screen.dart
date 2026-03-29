import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:provider/provider.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:spendsmart/constants.dart';
import 'package:spendsmart/viewmodels/transaction_provider.dart';

class AnalyticsScreen extends StatelessWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Analytics', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: Consumer<TransactionProvider>(
        builder: (context, provider, child) {
          final expenses = provider.transactions.where((t) => t.type == 'expense').toList();
          
          // Calculate category totals
          final Map<String, double> categoryTotals = {};
          double totalExpense = 0;
          for (var item in expenses) {
            categoryTotals[item.category] = (categoryTotals[item.category] ?? 0) + item.amount;
            totalExpense += item.amount;
          }

          // Mock Budget logic: Assume $2000 total budget
          const double mockTotalBudget = 2000.0;
          final double spentPercentage = totalExpense > mockTotalBudget 
              ? 1.0 
              : totalExpense / mockTotalBudget;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Detailed Progress Bar
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      )
                    ]
                  ),
                  child: Column(
                    children: [
                      const Text(
                        'Monthly Budget',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: AppColors.darkNavy,
                        ),
                      ),
                      const SizedBox(height: 16),
                      LinearPercentIndicator(
                        lineHeight: 20.0,
                        percent: spentPercentage,
                        center: Text(
                          "${(spentPercentage * 100).toStringAsFixed(1)}% Spent",
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        barRadius: const Radius.circular(10),
                        backgroundColor: AppColors.textLight.withOpacity(0.2),
                        progressColor: spentPercentage > 0.9 
                            ? Colors.redAccent 
                            : AppColors.primaryPurple,
                        animation: true,
                        animationDuration: 1000,
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '\$${totalExpense.toStringAsFixed(2)} spent',
                            style: const TextStyle(
                              color: AppColors.textLight,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const Text(
                            '\$2000.00 total',
                            style: TextStyle(
                              color: AppColors.textLight,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
                
                const SizedBox(height: 32),
                
                const Text(
                  'Expense Breakdown',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppColors.darkNavy,
                  ),
                ),
                const SizedBox(height: 24),

                // Pie Chart
                if (expenses.isEmpty)
                  const Center(
                    child: Padding(
                      padding: EdgeInsets.all(32.0),
                      child: Text('No expenses to analyze yet.'),
                    ),
                  )
                else
                  SizedBox(
                    height: 250,
                    child: PieChart(
                      PieChartData(
                        sectionsSpace: 2,
                        centerSpaceRadius: 60,
                        sections: _generatePieSections(categoryTotals, totalExpense),
                      ),
                    ),
                  ),
                  
                const SizedBox(height: 32),
                
                // Legend
                if (expenses.isNotEmpty)
                  ...categoryTotals.entries.map((e) {
                    final percentage = (e.value / totalExpense) * 100;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12.0),
                      child: Row(
                        children: [
                          Container(
                            width: 16,
                            height: 16,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: _getCategoryColor(e.key),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Text(
                            e.key,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              color: AppColors.darkNavy,
                            ),
                          ),
                          const Spacer(),
                          Text(
                            '${percentage.toStringAsFixed(1)}%',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textLight,
                            ),
                          )
                        ],
                      ),
                    );
                  }).toList(),
              ],
            ),
          );
        },
      ),
    );
  }

  List<PieChartSectionData> _generatePieSections(Map<String, double> totals, double totalAmount) {
    return totals.entries.map((entry) {
      final isLarge = (entry.value / totalAmount) > 0.1;
      return PieChartSectionData(
        color: _getCategoryColor(entry.key),
        value: entry.value,
        title: isLarge ? '${((entry.value / totalAmount) * 100).toStringAsFixed(0)}%' : '',
        radius: isLarge ? 60 : 50,
        titleStyle: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      );
    }).toList();
  }

  Color _getCategoryColor(String category) {
    switch (category.toLowerCase()) {
      case 'food':
        return AppColors.accentOrange;
      case 'transport':
        return Colors.blueAccent;
      case 'shopping':
        return AppColors.primaryPurple;
      case 'health':
        return AppColors.successGreen;
      default:
        return Colors.grey;
    }
  }
}
