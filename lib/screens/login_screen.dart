import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {

    final size = MediaQuery.of(context).size;
    Color textColor = const Color.fromARGB(255, 64, 83, 255);

    return Scaffold(
      body: SafeArea(
                top: false,
                bottom: false,
                child: GestureDetector(
                  onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
                  child: SingleChildScrollView(
                    physics: const NeverScrollableScrollPhysics(),
                    child: SizedBox(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          SizedBox(
                            height: size.height * 0.2,
                          ), // 5%
                          SizedBox(
                            height: size.height * 0.25,
                            width: double.infinity,
                            child: const Image(
                               image:  AssetImage('assets/images/ifondo-candado.webp'),
                            ),
                          ),
                          SizedBox(
                            height: size.height * 0.08,
                          ), 
                          SizedBox(
                            height: size.height * 0.08,
                            width: size.width * 0.8,
                            child: TextFormField(
                              onChanged: (value) {},
                              keyboardType: TextInputType.text,
                              decoration: InputDecoration(
                                label: const Text(' Usuario '),
                                enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                                focusedBorder: const OutlineInputBorder(borderSide: BorderSide(color: Colors.blue)),
                                hintText: '',
                                focusColor: Colors.cyan,
                              ),
                            ),
                          ),
                          SizedBox(
                            height: size.height * 0.02,
                          ),
                          SizedBox(
                            height: size.height * 0.08,
                            width: size.width * 0.8,
                            child: TextFormField(
                              onChanged: (value) {},
                              keyboardType: TextInputType.text,
                              obscureText: true,
                              decoration: InputDecoration(
                                label: const Text('Contraseña'),
                                enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                                focusedBorder: const OutlineInputBorder(borderSide: BorderSide(color: Colors.blue)),
                                hintText: '',
                                focusColor: Colors.cyan,
                              ),
                            ),
                          ),
                          SizedBox(
                            height: size.height * 0.01,
                          ), 
                          TextButton(
                            onPressed: (){}, 
                            child: Text('Olvido su contaseña?', style: TextStyle(color: textColor),),
                            
                          ),
                          SizedBox(
                            height: size.height * 0.1,
                          ), 
                          ElevatedButton(
                            onPressed: (){
                              context.push('/home');
                            }, 
                            child: const Text("Conectar"),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            );
          
  }  
}