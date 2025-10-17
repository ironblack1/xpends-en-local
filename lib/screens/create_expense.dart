import 'package:flutter/material.dart';

class CreateExpense extends StatelessWidget {
  const CreateExpense({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).primaryColor,
        title: const Text('Crear Gasto'),
      ),
      body: const Center(
        child: Text('Pantalla para crear un nuevo gasto'),
      ),
    );
  }
}