import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    // Obtiene toda la información de la pantalla
    final screenHeight = MediaQuery.of(context).size.height;
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: <Widget>[
          // 1. Opcional: Cabecera del Drawer (como un banner)
          SizedBox(
            height: screenHeight * 0.15,
            child: DrawerHeader(
              decoration: BoxDecoration(color: Theme.of(context).colorScheme.primary),
              child: Text('Menú de Opciones', style: TextStyle(color: Colors.white, fontSize: 24)),
            ),
          ),

          // 2. Opción: Crear Categoría
          ListTile(
            leading: const Icon(Icons.add_circle),
            title: const Text('Crear Categoría de Gastos'),
            onTap: () {
              // Cierra el drawer y navega
              Navigator.pop(context); //cierra el drawer
              context.push('/createExpense');
              //Navigator.pushNamed(context, '/createExpense'); //navega a la ruta
            },
          ),

          // 3. Opción: Editar Presupuesto
          ListTile(
            leading: const Icon(Icons.edit),
            title: const Text('Editar Presupuesto'),
            onTap: () {
              Navigator.pop(context); 
              context.push('/editBudget');
              //Navigator.pushNamed(context, '/editBudget');
            },
          ),
          
          // 4. Opción: Ingresar Gastos del Día
          ListTile(
            leading: const Icon(Icons.attach_money),
            title: const Text('Ingresar Gastos del Día'),
            onTap: () {
              Navigator.pop(context); 
              context.push('/enterValueExpensesToday');
              //Navigator.pushNamed(context, '/enterValueExpensesToday');
            },
          ),
          
          // 5. Opción: Editar Categorías
          ListTile(
            leading: const Icon(Icons.category),
            title: const Text('Editar Categorías'),
            onTap: () {
              Navigator.pop(context); 
              context.push('/editExpenses');
              //Navigator.pushNamed(context, '/editExpenses');
            },
          ),
        ],
      ),
    );
  }
}