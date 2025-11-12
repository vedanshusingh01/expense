import 'package:flutter/material.dart';
import 'package:myapp/providers/budget_provider.dart';
import 'package:myapp/widgets/add_budget_dialog.dart';
import 'package:provider/provider.dart';

class BudgetsScreen extends StatelessWidget {
  const BudgetsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final budgetProvider = Provider.of<BudgetProvider>(context);

    return Scaffold(
      body: ListView.builder(
        itemCount: budgetProvider.budgets.length,
        itemBuilder: (context, index) {
          final budget = budgetProvider.budgets[index];
          return ListTile(
            title: Text(budget.category),
            trailing: Text('\$${budget.amount.toStringAsFixed(2)}'),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) => const AddBudgetDialog(),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
