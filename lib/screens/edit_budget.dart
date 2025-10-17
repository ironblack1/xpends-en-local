import 'package:flutter/material.dart';

class EditBudget extends StatelessWidget {
  const EditBudget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).primaryColor,
        title: const Text('Editar Presupuesto'),
      ),
      body: const Center(
        child: Text('Pantalla para editar el presupuesto'),
      ),
    );
  }
}