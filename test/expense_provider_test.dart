import 'package:flutter_test/flutter_test.dart';
import 'package:myapp/models/expense.dart';
import 'package:myapp/providers/expense_provider.dart';

void main() {
  group('ExpenseProvider', () {
    test('should add an expense', () {
      // Arrange
      final provider = ExpenseProvider();
      final expense = Expense(
        id: '1',
        title: 'Test Expense',
        amount: 10.0,
        date: DateTime.now(),
        category: 'Test',
      );

      // Act
      provider.addExpense(expense);

      // Assert
      expect(provider.expenses.length, 1);
      expect(provider.expenses.first.title, 'Test Expense');
    });
  });
}
