import 'package:go_router/go_router.dart';
import 'package:xpends_app/screens/edit_budget.dart';
import 'package:xpends_app/screens/edit_expenses.dart';
import 'package:xpends_app/screens/enter_value_expenses_today.dart';
import 'package:xpends_app/screens/home_page.dart';
import 'package:xpends_app/screens/login_screen.dart';
import 'package:xpends_app/screens/splash_screen.dart';
import 'package:xpends_app/screens/create_expense.dart';

final misRutas = GoRouter(
  routes: [
    GoRoute(path: "/", builder: (context, state) => const SplashScreen(), ),
    GoRoute(path: "/login", builder: (context, state) => const LoginScreen(), ),
    GoRoute(path: "/home", builder: (context, state) => const HomePage(), ),
    GoRoute(path: "/createExpense", builder: (context, state) => const CreateExpense(), ),
    GoRoute(path: "/editBudget", builder: (context, state) => const EditBudget(), ),
    GoRoute(path: "/enterValueExpensesToday", builder: (context, state) => const EnterValueExpensesToday(), ),
    GoRoute(path: "/editExpenses", builder: (context, state) => const EditExpenses(), ),
  ],
);