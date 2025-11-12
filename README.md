# Personal Finance Tracker

A modern, cross-platform application built with Flutter to help you manage your personal finances with ease. Track your expenses, set budgets, and gain insights into your spending habits through a clean and intuitive user interface.

## Features

-   **Dashboard Overview**: A central hub to visualize your financial health at a glance. It features a summary of your total budget and expenses, along with an interactive pie chart showing the proportion of your spending.
-   **Expense Tracking**: Easily add, view, and categorize your daily expenses. Each expense can be given a title and an amount.
-   **Budget Management**: Set monthly or categorical budgets to proactively manage your spending.
-   **Data Visualization**: The app uses the `fl_chart` package to provide a clear visual representation of your budget vs. expenses, helping you understand your financial habits.
-   **Dual Theme**: A beautiful and consistent user interface with support for both **Light and Dark modes**. The app automatically adapts to your system's theme, or you can toggle it manually.
-   **Elegant Typography**: Uses the `google_fonts` package (specifically the `Lato` font) to ensure a clean and readable text style across the application.
-   **Responsive Design**: Built to be responsive, providing a seamless experience on both web and mobile platforms.

## Application Structure

The project follows a feature-driven architecture to ensure a clean and scalable codebase. The core directories are:

-   `lib/models`: Contains the data models for the application, such as `Expense` and `Budget`.
-   `lib/providers`: Manages the application's state using the `provider` package. It separates the business logic from the UI.
-   `lib/screens`: Holds the main screens of the application (Dashboard, Expenses, Budgets).
-   `lib/widgets`: Contains reusable UI components, such as custom dialogs and widgets used across multiple screens.

## State Management

The application uses the **Provider** package for state management. This approach allows for a clean separation of concerns, making the app easier to maintain and scale. Key providers include:

-   `ThemeProvider`: Manages the application's theme (light/dark mode).
-   `ExpenseProvider`: Handles all logic related to creating and managing expenses.
-   `BudgetProvider`: Manages the user's budget.

## Getting Started

To run this project locally, follow these steps:

1.  **Prerequisites**:
    *   Ensure you have the [Flutter SDK](https://flutter.dev/docs/get-started/install) installed on your machine.
    *   A code editor like VS Code or Android Studio with the Flutter plugin.

2.  **Clone the repository**:
    ```sh
    git clone https://github.com/vedanshusingh01/expense.git
    cd expense
    ```

3.  **Install dependencies**:
    ```sh
    flutter pub get
    ```

4.  **Run the application**:
    *   **For Web**:
        ```sh
        flutter run -d chrome
        ```
    *   **For Mobile** (ensure you have an emulator running or a device connected):
        ```sh
        flutter run
        ```

## Testing

The project includes a set of widget tests to ensure the UI components and providers work as expected. To run the tests, execute the following command in your terminal:

```sh
flutter test
```
