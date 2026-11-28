import 'package:flutter/material.dart';
import 'dados.dart';
import 'telas/login_page.dart';
import 'telas/home_page.dart';

// Ponto de entrada do app
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sabor Já',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: corPrincipal,
        scaffoldBackgroundColor: Colors.white,
        useMaterial3: true,
      ),
      // Rotas nomeadas: o app abre na tela de login
      initialRoute: '/login',
      routes: {
        '/login': (context) => const LoginPage(),
        '/home': (context) => const HomePage(),
      },
    );
  }
}
