import 'package:actividad_conexion_api/screens/home_screen.dart';
import 'package:actividad_conexion_api/screens/login_screen.dart';
import 'package:actividad_conexion_api/screens/register_screen.dart';
import 'package:flutter/material.dart';


void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Login App',
      initialRoute: 'login',
      routes: {
        'login': (context) => LoginScreen(),
        'home': (context) => HomeScreen(),
        'register': (context) => RegisterScreen(),
      },
    );
  }
}