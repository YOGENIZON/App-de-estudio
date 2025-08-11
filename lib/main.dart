import 'package:flutter/material.dart';
import 'package:mi_app_estudio/screens/home_screen.dart'; // Importa la nueva pantalla de inicio

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'App de Estudio',
      theme: ThemeData(
        // Tema de colores personalizado
        primarySwatch: Colors.teal, // Color principal (verde azulado)
        primaryColor: Colors.teal[700], // Un tono más oscuro para la AppBar
        hintColor: Colors.orangeAccent, // Color de acento para botones, etc.
        scaffoldBackgroundColor: Colors.teal[50], // Un fondo ligeramente verde claro para las pantallas
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.teal[600], // Color de la barra superior
          foregroundColor: Colors.white, // Color del texto y los iconos en la AppBar
        ),
        buttonTheme: ButtonThemeData( // Tema para botones tradicionales
          buttonColor: Colors.teal[400],
          textTheme: ButtonTextTheme.primary,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData( // Tema para ElevatedButtons
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.teal, // Color de fondo por defecto
            foregroundColor: Colors.white, // Color de texto por defecto
            textStyle: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
        useMaterial3: true,
      ),
      home: const HomeScreen(), // Establece la pantalla de inicio como la pantalla inicial
      debugShowCheckedModeBanner: false, // Oculta el banner de "Debug"
    );
  }
}