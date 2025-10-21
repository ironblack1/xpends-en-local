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
            iconSize: 50,
            icon: const Icon(Icons.add_circle),
            onPressed: () {
              context.push('/createExpense');// Acción al presionar el ícono de notificaciones
            },
          ),
        ],
      ),
      drawer:const MyDrawer(),
      body:  Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Padding(
                padding: const EdgeInsets.only(top: 41),
                child: Column(
                  children: [
                    ListTile(
                      selectedColor: Colors.blue,
                      leading: const Icon(Icons.food_bank_sharp),
                      title: const Text('Desayuno'),
                      onTap: () {
                        
                      },
                    ),
                    ListTile(
                      selectedColor: Colors.cyan,
                      leading: const Icon(Icons.local_cafe),
                      title: const Text('Almuerzo'),
                      onTap: () {
                        
                      },
                    ),
                    ListTile(
                      selectedColor: Colors.cyan,
                      leading: const Icon(Icons.thunderstorm_outlined),
                      title: const Text('Luz'),
                      onTap: () {
                        
                      },
                    ),
                    ListTile(
                      selectedColor: Colors.red,
                      leading: const Icon(Icons.water_drop),
                      title: const Text('Agua'),
                      onTap: () {
                        
                      },
                    ),
                    ListTile(
                      selectedColor: Colors.blue,
                      leading: const Icon(Icons.food_bank_sharp),
                      title: const Text('Desayuno'),
                      onTap: () {
                        
                      },
                    ),
                    ListTile(
                      selectedColor: Colors.cyan,
                      leading: const Icon(Icons.local_cafe),
                      title: const Text('Almuerzo'),
                      onTap: () {
                        
                      },
                    ),
                    ListTile(
                      selectedColor: Colors.cyan,
                      leading: const Icon(Icons.thunderstorm_outlined),
                      title: const Text('Luz'),
                      onTap: () {
                        
                      },
                    ),
                    ListTile(
                      selectedColor: Colors.red,
                      leading: const Icon(Icons.water_drop),
                      title: const Text('Agua'),
                      onTap: () {
                        
                      },
                    ),
                     ListTile(
                      selectedColor: Colors.blue,
                      leading: const Icon(Icons.food_bank_sharp),
                      title: const Text('Desayuno'),
                      onTap: () {
                        
                      },
                    ),
                    ListTile(
                      selectedColor: Colors.cyan,
                      leading: const Icon(Icons.local_cafe),
                      title: const Text('Almuerzo'),
                      onTap: () {
                        
                      },
                    ),
                    ListTile(
                      selectedColor: Colors.cyan,
                      leading: const Icon(Icons.thunderstorm_outlined),
                      title: const Text('Luz'),
                      onTap: () {
                        
                      },
                    ),
                    ListTile(
                      selectedColor: Colors.red,
                      leading: const Icon(Icons.water_drop),
                      title: const Text('Agua'),
                      onTap: () {
                        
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
                              child: Text("500", style: TextStyle(fontSize: 40),),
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
                          child: Text("Presupuesto Asignado"),
                        ),               
                        Container(
                          height: size.height*0.25*0.5 , 
                          color: Colors.yellow[100],
                          child: CircleAvatar(
                            radius: 60,
                            backgroundColor: Colors.yellow,
                            child: Center(
                              child: Text("500", style: TextStyle(fontSize: 40),),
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

/*class _GridMenuItem extends StatelessWidget {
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
}*/