import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:myapp/main.dart';
import 'package:myapp/providers/budget_provider.dart';
import 'package:myapp/providers/expense_provider.dart';
import 'package:myapp/providers/theme_provider.dart';
import 'package:myapp/screens/dashboard_screen.dart';
import 'package:provider/provider.dart';

void main() {
  testWidgets('Displays DashboardScreen initially', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (context) => ThemeProvider()),
          ChangeNotifierProvider(create: (context) => ExpenseProvider()),
          ChangeNotifierProvider(create: (context) => BudgetProvider()),
        ],
        child: const MyApp(),
      ),
    );

    // Verify that DashboardScreen is displayed.
    expect(find.byType(DashboardScreen), findsOneWidget);
  });
}
