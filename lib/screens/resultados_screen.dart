import 'package:flutter/material.dart';
import 'package:mi_app_estudio/screens/examen_screen.dart'; // Para poder reiniciar el examen
import 'package:mi_app_estudio/screens/home_screen.dart'; // Para poder volver a la pantalla de inicio

class ResultadosScreen extends StatelessWidget {
  final int respuestasCorrectas;
  final int totalPreguntas;
  final List<double> tiemposPorPregunta;

  const ResultadosScreen({
    super.key,
    required this.respuestasCorrectas,
    required this.totalPreguntas,
    required this.tiemposPorPregunta,
  });

  @override
  Widget build(BuildContext context) {
    // Calcula el tiempo total sumando todos los tiempos individuales
    final double tiempoTotal = tiemposPorPregunta.isNotEmpty
        ? tiemposPorPregunta.reduce((a, b) => a + b)
        : 0.0;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Resultados del Examen'),
        centerTitle: true,
        automaticallyImplyLeading: false, // Quita el botón de retroceso
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.check_circle_outline,
                color: Theme.of(context).hintColor, // Usa el color de acento para el icono
                size: 100,
              ),
              const SizedBox(height: 30),
              Text(
                '¡Examen Completado!',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Theme.of(context).primaryColorDark),
              ),
              const SizedBox(height: 20),
              Text(
                'Respuestas Correctas: $respuestasCorrectas / $totalPreguntas',
                style: const TextStyle(fontSize: 24, color: Colors.black87),
              ),
              const SizedBox(height: 10),
              Text(
                'Tiempo Total Empleado: ${tiempoTotal.toStringAsFixed(2)} segundos',
                style: const TextStyle(fontSize: 20, color: Colors.black87),
              ),
              const SizedBox(height: 40),
              ElevatedButton.icon(
                onPressed: () {
                  // Vuelve a iniciar el examen con un nuevo conjunto de preguntas mezcladas
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(
                      builder: (context) => const ExamenScreen(),
                    ),
                  );
                },
                icon: const Icon(Icons.refresh, size: 28),
                label: const Text(
                  'Repetir Examen',
                  style: TextStyle(fontSize: 22),
                ),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  backgroundColor: Theme.of(context).primaryColor, // Usa el color primario
                  foregroundColor: Colors.white,
                  elevation: 5,
                ),
              ),
              const SizedBox(height: 15),
              TextButton(
                onPressed: () {
                  // Vuelve a la pantalla de inicio
                  Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(builder: (context) => const HomeScreen()),
                    (Route<dynamic> route) => false, // Elimina todas las rutas anteriores
                  );
                },
                child: Text(
                  'Volver al Inicio',
                  style: TextStyle(fontSize: 18, color: Theme.of(context).primaryColorDark),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}