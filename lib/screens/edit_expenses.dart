import 'package:flutter/material.dart';

class EditExpenses extends StatelessWidget {
  const EditExpenses({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).primaryColor,
        title: const Text('Editar Gasto'),
      ),
      body: const Center(
        child: Text('Pantalla para editar un gasto existente'),
      ),
    );
  }
}