import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:myapp/providers/budget_provider.dart';
import 'package:myapp/providers/expense_provider.dart';
import 'package:provider/provider.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final expenseProvider = Provider.of<ExpenseProvider>(context);
    final budgetProvider = Provider.of<BudgetProvider>(context);

    // Calculate total expenses
    final totalExpenses = expenseProvider.expenses.fold(0.0, (sum, item) => sum + item.amount);

    // Calculate total budget
    final totalBudget = budgetProvider.budgets.fold(0.0, (sum, item) => sum + item.amount);

    // Data for Expense vs Budget Pie Chart
    final pieChartData = [      PieChartSectionData(        value: totalExpenses,        title: 'Expenses',        color: Colors.red,      ),      PieChartSectionData(        value: totalBudget - totalExpenses > 0 ? totalBudget - totalExpenses : 0,        title: 'Remaining',        color: Colors.green,      ),    ];

    return SingleChildScrollView(
      child: Column(
        children: [
          // Summary Cards
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildSummaryCard('Total Budget', '\$${totalBudget.toStringAsFixed(2)}'),
              _buildSummaryCard('Total Expenses', '\$${totalExpenses.toStringAsFixed(2)}'),
            ],
          ),
          const SizedBox(height: 20),

          // Expense vs Budget Pie Chart
          SizedBox(
            height: 200,
            child: PieChart(
              PieChartData(
                sections: pieChartData,
              ),
            ),
          ),
          const SizedBox(height: 20),

          // TODO: Add more charts and visualizations
        ],
      ),
    );
  }

  Widget _buildSummaryCard(String title, String value) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(value, style: const TextStyle(fontSize: 18)),
          ],
        ),
      ),
    );
  }
}
