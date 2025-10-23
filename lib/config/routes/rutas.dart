

import 'package:flutter/material.dart';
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
    GoRoute(path: "/home", builder: (context, state) =>  HomePage(), ),
    GoRoute(path: "/createExpense", builder: (context, state) => const CreateExpense(), ),
    GoRoute(path: "/enterValueExpensesToday", builder: (context, state) => const EnterValueExpensesToday(), ),
    GoRoute(path: "/editExpenses", builder: (context, state) => const EditExpenses(), ),
    GoRoute(
      path: "/editBudget",builder: (context, state) {
        final args = state.extra as Map<String, dynamic>? ?? {};
        return EditBudget(
          categoria: args['categoria'] ?? 'Categoría',
          gastoActual: (args['gastoActual'] as num?)?.toDouble() ?? 0.0,
          presupuesto: (args['presupuesto'] as num?)?.toDouble() ?? 0.0,
          color: args['color'] != null 
              ? Color(args['color'] as int) 
              : Colors.grey,
          icono: args['icono'] != null
              ? IconData(args['icono'] as int, fontFamily: 'MaterialIcons')
              : Icons.category,
        );
      },
    ),
  ],
);