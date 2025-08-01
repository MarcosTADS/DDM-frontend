import 'package:flutter/material.dart';
import 'package:ponto_cnatmaker/controles/main_controler.dart';
import 'package:ponto_cnatmaker/paginas/login.dart';
import 'package:ponto_cnatmaker/data/data_base.dart';
import 'package:ponto_cnatmaker/paginas/dashboard.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers:[
        ChangeNotifierProvider(
          create: (context) => MainController(),
      ),
        Provider<AppDatabase>(
          create: (context) => AppDatabase(),
          dispose: (context, db) => db.close(),
      ),
    ],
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