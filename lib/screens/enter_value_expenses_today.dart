import 'package:flutter/material.dart';

class EnterValueExpensesToday extends StatelessWidget {
  const EnterValueExpensesToday({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).primaryColor,
        title: const Text('Ingresar Gastos de Hoy'),
      ),
      body: const Center(
        child: Text('Pantalla para ingresar el valor de los gastos de hoy'),
      ),
    );
  }
}