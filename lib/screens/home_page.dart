import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:xpends_app/screens/my_drawer.dart';

class HomePage extends StatelessWidget {
  
  const HomePage({super.key});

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
            icon: const Icon(Icons.add_circle),
            onPressed: () {
              context.push('/createExpense');// Acción al presionar el ícono de notificaciones
            },
          ),
        ],
      ),
      drawer:const MyDrawer(),
      body:  SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Padding(
          padding: const EdgeInsets.only(top: 41),
          child: SizedBox(
              width: size.width,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ListTile(
                    selectedColor: Colors.cyan,
                    leading: const Icon(Icons.food_bank_sharp),
                    title: const Text('Desayuno'),
                    onTap: () {
                      // Cierra el drawer y navega
                      Navigator.pop(context); //cierra el drawer
                      context.push('/createExpense');
                      //Navigator.pushNamed(context, '/createExpense'); //navega a la ruta
                    },
                  ),
                  ListTile(
                    selectedColor: Colors.cyan,
                    leading: const Icon(Icons.local_cafe),
                    title: const Text('Almuerzo'),
                    onTap: () {
                      // Cierra el drawer y navega
                      Navigator.pop(context); //cierra el drawer
                      context.push('/createExpense');
                      //Navigator.pushNamed(context, '/createExpense'); //navega a la ruta
                    },
                  ),
                  ListTile(
                    selectedColor: Colors.cyan,
                    leading: const Icon(Icons.thunderstorm_outlined),
                    title: const Text('Luz'),
                    onTap: () {
                      // Cierra el drawer y navega
                      Navigator.pop(context); //cierra el drawer
                      context.push('/createExpense');
                      //Navigator.pushNamed(context, '/createExpense'); //navega a la ruta
                    },
                  ),
                  ListTile(
                    selectedColor: Colors.cyan,
                    leading: const Icon(Icons.water_drop),
                    title: const Text('Agua'),
                    onTap: () {
                      // Cierra el drawer y navega
                      Navigator.pop(context); //cierra el drawer
                      context.push('/createExpense');
                      //Navigator.pushNamed(context, '/createExpense'); //navega a la ruta
                    },
                  ),
                ],
              )),
        ),
      ),
    );
    // This trailing comma makes auto-formatting nicer for build methods.
  }
}

class _GridMenuItem extends StatelessWidget {
  final String text;
  final String? assetImage;

  const _GridMenuItem({
    required this.text,
    this.assetImage,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8.0),
      child: SizedBox(
        height: 220,
        width: 180,
        child: Card(
          elevation: 5,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
            side: const BorderSide(
              color: Colors.grey,
              width: 0.5,
            ),
          ),
          surfaceTintColor: Colors.white,
          shadowColor: Colors.black,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              ClipRRect(
                clipBehavior: Clip.hardEdge,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(10),
                  topRight: Radius.circular(10),
                ),
                child: SizedBox(
                  height: 150,
                  child: Image(
                    image: AssetImage('assets/images/$assetImage'),
                    width: double.infinity,
                    fit: BoxFit.fitWidth,
                  ),
                ),
              ),
              Container(
                color: Colors.white,
                width: double.infinity,
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  text,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
