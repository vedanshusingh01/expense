# Personal Finance Tracker App

## Overview

A Flutter application for tracking personal expenses and managing budgets. The app provides a clear and intuitive interface for users to input their financial data and visualize their spending habits.

## Features

*   **Expense Tracking:** Users can add, view, and categorize their daily expenses.
*   **Budget Management:** Users can set monthly or categorical budgets to keep their spending in check.
*   **Dashboard:** A comprehensive dashboard provides a visual summary of expenses vs. budgets, spending by category, and historical data.
*   **Data Visualization:** Interactive charts and graphs help users understand their financial health at a glance.
*   **Theme Toggle:** Users can switch between light and dark modes for comfortable viewing in different lighting conditions.

## Design

*   **Theme:** The app uses a modern and clean design, with a blue color scheme for the light theme and a dark theme for low-light environments. The `google_fonts` package is used for a consistent and readable typography (`Lato` font).
*   **Layout:** The app uses a `BottomNavigationBar` for easy navigation between the main screens: Dashboard, Expenses, and Budgets.
*   **Components:** The app is built with standard Material Design components, including `Card`s for displaying summary information, `ListTile`s for expense and budget items, and `FloatingActionButton`s for adding new entries.
*   **Charts:** The `fl_chart` package is used to create a `PieChart` on the dashboard to visualize the relationship between expenses and the total budget.

## Testing

*   **Unit and Widget Tests:** The project includes a suite of tests to ensure the application's stability and correctness. The tests cover the main functionalities, including the initial screen display and provider integration.
*   **Test Execution:** Tests are run automatically after any significant code change to provide immediate feedback and catch regressions.

## Current Plan

This is the initial version of the application. The current plan was to implement the core features of the personal finance tracker.

### Steps taken:

1.  Set up the project structure with folders for `models`, `providers`, `screens`, and `widgets`.
2.  Created the data models for `Expense` and `Budget`.
3.  Implemented `ChangeNotifier` providers for managing the state of expenses, budgets, and the theme.
4.  Built the main screens: `DashboardScreen`, `ExpensesScreen`, and `BudgetsScreen`.
5.  Created dialogs for adding new expenses and budgets.
6.  Integrated the `google_fonts` package for custom typography.
7.  Integrated the `fl_chart` package for data visualization on the dashboard.
8.  Implemented a bottom navigation bar for switching between screens.
9.  Added a theme toggle to switch between light and dark modes.
10. Added the `uuid` package for generating unique IDs for expenses and budgets.
11. Implemented widget tests to ensure the main screen displays correctly and that all providers are correctly integrated.
12. Debugged and fixed issues related to missing imports and corrupted files.
