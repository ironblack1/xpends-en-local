import 'package:flutter/material.dart';
import 'package:xpends_app/config/routes/rutas.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
        routerConfig: misRutas,
        title: 'Xpends',
        theme: ThemeData(
          primaryColor: Colors.yellow,
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.yellow),
          useMaterial3: true,
          fontFamily: 'Poppins',
        ),
        debugShowCheckedModeBanner: false,
    );
  }
}
