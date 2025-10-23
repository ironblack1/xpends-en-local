import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:xpends_app/screens/my_drawer.dart';

class HomePage extends StatefulWidget {
  
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Map<String, dynamic>> gastos = [
    {
      'icono': Icons.restaurant,
      'categoria': 'Comida',
      'gasto': 25.50,
      'presupuesto': 100.0,
      'color': Colors.blue,
    },
    {
      'icono': Icons.shopping_cart,
      'categoria': 'Compras',
      'gasto': 120.75,
      'presupuesto': 200.0,
      'color': Colors.green,
    },
    {
      'icono': Icons.directions_car,
      'categoria': 'Transporte',
      'gasto': 45.00,
      'presupuesto': 150.0,
      'color': Colors.orange,
    },
    {
      'icono': Icons.home,
      'categoria': 'Hogar',
      'gasto': 80.25,
      'presupuesto': 300.0,
      'color': Colors.purple,
    },
    {
      'icono': Icons.movie,
      'categoria': 'Entretenimiento',
      'gasto': 35.50,
      'presupuesto': 100.0,
      'color': Colors.red,
    },
    {
    'icono': Icons.lightbulb_outline,
    'categoria': 'Luz',
    'gasto': 85.50,
    'presupuesto': 150.0,
    'color': Colors.amber,
  },
  {
    'icono': Icons.water_drop_outlined,
    'categoria': 'Agua',
    'gasto': 45.00,
    'presupuesto': 80.0,
    'color': Colors.blue,
  },
  {
    'icono': Icons.phone_android,
    'categoria': 'Teléfono',
    'gasto': 35.99,
    'presupuesto': 50.0,
    'color': Colors.green,
  },
  {
    'icono': Icons.checkroom,
    'categoria': 'Ropa',
    'gasto': 120.75,
    'presupuesto': 200.0,
    'color': Colors.purple,
  },
  {
    'icono': Icons.more_horiz,
    'categoria': 'Varios',
    'gasto': 65.25,
    'presupuesto': 150.0,
    'color': Colors.grey,
  },
  ];

  void _actualizarPresupuesto(Map<String, dynamic> resultado) {
    setState(() {
      final index = gastos.indexWhere(
        (g) => g['categoria'] == resultado['categoria']
      );
      if (index != -1) {
        gastos[index]['presupuesto'] = resultado['nuevoPresupuesto'];
      }
    });
  }
  
  double get totalPresupuesto => gastos.fold(0, (sum, item) => sum + (item['presupuesto'] as num).toDouble());
  double get totalGastado => gastos.fold(0, (sum, item) => sum + (item['gasto'] as num).toDouble());
  double get totalDisponible => totalPresupuesto - totalGastado;

  @override
  Widget build(BuildContext context) {

    final size = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: size.height*0.12, 
        backgroundColor: Theme.of(context).primaryColor,    
        title: Column(
          children: [
            const Text('XPENDS'),
            const Text("Controla tus gastos fácilmente", style: TextStyle(fontSize: 18),),
          ],
        ),
        centerTitle: true,
        actions: [
          IconButton(
            iconSize: 50,
            icon: const Icon(Icons.add_circle),
            onPressed: () {
              context.push('/createExpense');
            },
          ),
        ],
      ),
      drawer:const MyDrawer(),
      body:  Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top:8.0),
            child: Text("ABRIL 2025", style: TextStyle(fontSize: size.height*0.03),),
          ),
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Padding(
                padding: const EdgeInsets.only(top: 21),
                child: Column(
                  children: [
                    ListView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: gastos.length,
                      itemBuilder: (context, index) {
                        final gasto = gastos[index];
                        return InkWell(
                          onTap: () async {
                            final resultado = await context.push(
                              '/editBudget',
                              extra: {
                                'categoria': gasto['categoria'],
                                'gastoActual': gasto['gasto'],
                                'presupuesto': gasto['presupuesto'],
                                'color': gasto['color'].value,
                                'icono': gasto['icono'].codePoint,
                              },
                            );
                            if (resultado is Map<String, dynamic>) {
                              _actualizarPresupuesto(resultado);
                            }
                          },
                          child: Card(
                            elevation: 4,
                            margin: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                            child: Padding(
                              padding: EdgeInsets.all(16),
                              child: Row(
                                children: [
                                  Container(
                                    width: 50,
                                    height: 50,
                                    decoration: BoxDecoration(
                                      color: gasto['color'].withOpacity(0.2),
                                      shape: BoxShape.circle,
                                    ),
                                    child: Icon(gasto['icono'], color: gasto['color'], size: 30),
                                  ),
                                  SizedBox(width: 16),
                                  Expanded(
                                    child: Text(
                                      gasto['categoria'],
                                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Text(
                                        '\$${gasto['gasto'].toStringAsFixed(2)}',
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      SizedBox(height: 2),
                                      Text(
                                        'Presupuesto: \$${gasto['presupuesto']}',
                                        style: TextStyle(
                                          fontSize: 14,
                                          color: Colors.grey[600],
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ), 
                  ],
                ),
              ),
            ),
          ),
          Container(
            padding: EdgeInsets.all(10.0),
            color: Colors.white,
            width: size.width,
            height: size.height*0.25,
            child: Card(
              elevation: 5,
              color: Colors.yellow[100],
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
                side: const BorderSide(
                  color: Colors.black,
                  width: 0.5,
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [ 
                  Container(
                    color: Colors.yellow[100],
                    width: size.width * 0.4,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: Text("Presupuesto Asignado"),
                        ),               
                        Container(
                          height: size.height*0.25*0.5 , 
                          color: Colors.yellow[100],
                          child: CircleAvatar(
                            radius: 60,
                            backgroundColor: Colors.yellow,
                            child: Center(
                              child: Text('\$${totalPresupuesto.toStringAsFixed(0)}', style: TextStyle(fontSize: 30),),
                            ),
                          ),
                        ),
                        Text("Abril"),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text("01/04/20252"),
                            SizedBox(width: size.width * 0.05,),
                            Text("30/04/2025")
                          ],
                        )
                      ],
                    ),
                  ),
                  SizedBox(width: size.width * 0.05,),
                  Container(
                    color: Colors.yellow[100],
                    width: size.width * 0.4,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: Text("Presupuesto Disponible"),
                        ),               
                        Container(
                          height: size.height*0.25*0.5 , 
                          color: Colors.yellow[100],
                          child: CircleAvatar(
                            radius: 60,
                            backgroundColor: Colors.yellow,
                            child: Center(
                              child: Text('\$${totalDisponible.toStringAsFixed(0)}', style: TextStyle(fontSize: 30),),
                            ),
                          ),
                        ),
                        Text("Abril"),
                        Text("Restan 14 días"),
                      ],
                    ),
                  ), 
                ],                
              ),
            ),
          )
        ],
      ),
    );
  }
}
