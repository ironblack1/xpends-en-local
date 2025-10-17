import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds:2), () {
      context.push('/login');
    });
  }
   
  @override
  Widget build(BuildContext context) {
    
    return const Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            width: double.infinity,
            //height: 420,
            child: Text('  X P E N D S', textAlign: TextAlign.center,style: TextStyle(color: Color.fromARGB(255, 47, 24, 221), fontSize: 40, fontStyle: FontStyle.normal ),),
          ),
          SizedBox(
            width: double.infinity,
            height: 180,
            child: Image(
              image: AssetImage('assets/images/foto-splash.jpg')
            ),
          ),
          SizedBox(
            width: double.infinity,
            //height: 420,
            child: Text('  \u00A9Copyright DutyCodes', textAlign: TextAlign.center,style: TextStyle(color: Color.fromARGB(255, 29, 76, 205)),),
          ),
        ],
      ),
    );
  }
}