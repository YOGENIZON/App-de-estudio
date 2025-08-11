import 'package:flutter/material.dart';
import 'package:mi_app_estudio/screens/examen_screen.dart'; // Importa la pantalla del examen

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('App de Estudio: Operatoria'),
        centerTitle: true,
        backgroundColor: Theme.of(context).primaryColor, // Usar el color primario del tema
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Icono de bienvenida
            Icon(
              Icons.school, // Puedes cambiarlo por Icons.book, Icons.quiz, etc.
              size: 120,
              color: Theme.of(context).primaryColor, // Usa el color primario del tema
            ),
            const SizedBox(height: 30),
            Text(
              'Bienvenido a tu Repaso de Operatoria',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).primaryColorDark, // Un tono más oscuro del primario
              ),
            ),
            const SizedBox(height: 15),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.0),
              child: Text(
                'Prepárate para tu examen de selección múltiple y verdadero/falso.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18, color: Colors.black87),
              ),
            ),
            const SizedBox(height: 50),
            ElevatedButton.icon(
              onPressed: () {
                // Navega a la pantalla del examen cuando se presiona el botón
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ExamenScreen()),
                );
              },
              icon: const Icon(Icons.play_arrow, size: 30),
              label: const Text(
                'Iniciar Examen',
                style: TextStyle(fontSize: 24),
              ),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 18),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                backgroundColor: Theme.of(context).hintColor, // Usa el color de acento del tema
                foregroundColor: Colors.white,
                elevation: 8,
              ),
            ),
          ],
        ),
      ),
    );
  }
}