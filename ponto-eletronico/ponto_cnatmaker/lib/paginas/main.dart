import 'package:flutter/material.dart';
import 'package:ponto_cnatmaker/controles/main_controler.dart'; // Corrija o nome se for diferente
import 'package:ponto_cnatmaker/paginas/login.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => MainController(),
      child: MaterialApp(
        title: 'Ponto Eletrônico',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.blue,
        ),
        // inicial da aplicação é Login.
        home: const LoginScreen(),
      ),
    );
  }
}