import 'package:flutter/material.dart';
// Necesario para mezclar las preguntas
import 'dart:async'; // Necesario para el temporizador

import '../data/preguntas_data.dart'; // Importa tus preguntas
import '../models/pregunta.dart'; // Importa la definición de Pregunta
import 'resultados_screen.dart'; // Importa la pantalla de resultados

class ExamenScreen extends StatefulWidget {
  const ExamenScreen({super.key});

  @override
  State<ExamenScreen> createState() => _ExamenScreenState();
}

class _ExamenScreenState extends State<ExamenScreen> {
  List<Pregunta> _preguntasDelExamen = []; // Preguntas seleccionadas para este examen
  int _preguntaActualIndex = 0; // Índice de la pregunta que se está mostrando
  int _respuestasCorrectas = 0; // Contador de respuestas correctas
  List<double> _tiemposPorPregunta = []; // Tiempos individuales para cada pregunta
  DateTime? _tiempoInicioPregunta; // Momento en que la pregunta actual se mostró

  Timer? _timer; // El temporizador para la pregunta actual
  int _segundosTranscurridos = 0; // Segundos transcurridos en la pregunta actual

  String? _respuestaSeleccionada; // La opción que el usuario ha tocado
  bool _haRespondido = false; // Indica si el usuario ya respondió la pregunta actual

  // *** NUEVA VARIABLE DE ESTADO ***
  List<String> _currentQuestionOptions = []; // Opciones mezcladas para la pregunta actual

  @override
  void initState() {
    super.initState();
    _iniciarExamen();
  }

  @override
  void dispose() {
    _timer?.cancel(); // Cancela el temporizador cuando la pantalla se cierra
    super.dispose();
  }

  void _iniciarExamen() {
    _preguntasDelExamen = todasLasPreguntas.toList(); // Copia todas las preguntas
    _preguntasDelExamen.shuffle(); // Mezcla las preguntas aleatoriamente
    
    _preguntaActualIndex = 0;
    _respuestasCorrectas = 0;
    _tiemposPorPregunta = [];
    _respuestaSeleccionada = null; // Reinicia la selección
    _haRespondido = false; // Reinicia el estado de respuesta
    _cargarPreguntaActual(); // *** NUEVA LLAMADA ***
    _iniciarTemporizadorPregunta();
  }

  // *** NUEVO MÉTODO ***
  void _cargarPreguntaActual() {
    if (_preguntaActualIndex < _preguntasDelExamen.length) {
      final preguntaActual = _preguntasDelExamen[_preguntaActualIndex];
      _currentQuestionOptions = preguntaActual.todasLasOpciones; // Guarda las opciones ya mezcladas
    }
  }

  void _iniciarTemporizadorPregunta() {
    _timer?.cancel(); // Asegura que el temporizador anterior se detenga
    _segundosTranscurridos = 0;
    _tiempoInicioPregunta = DateTime.now(); // Marca el inicio de la pregunta
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (mounted) { // Verifica si el widget sigue en el árbol de widgets
        setState(() {
          _segundosTranscurridos++;
        });
      }
    });
  }

  void _evaluarRespuesta(String respuestaUsuario) {
    if (_haRespondido) return; // Evita responder múltiples veces

    // Detiene el temporizador y registra el tiempo
    _timer?.cancel();
    final double tiempoTranscurrido = DateTime.now().difference(_tiempoInicioPregunta!).inMilliseconds / 1000.0;
    _tiemposPorPregunta.add(tiempoTranscurrido);

    final preguntaActual = _preguntasDelExamen[_preguntaActualIndex];
    String respuestaCorrectaNormalizada = preguntaActual.respuestaCorrecta.toLowerCase().trim();
    String respuestaUsuarioNormalizada = respuestaUsuario.toLowerCase().trim();

    // Manejo especial para V/F si la respuesta correcta es "F" o "V" pero se muestra como "Falso" o "Verdadero"
    if (preguntaActual.esVerdaderoFalso) {
      if (respuestaCorrectaNormalizada == 'f') respuestaCorrectaNormalizada = 'falso';
      if (respuestaCorrectaNormalizada == 'v') respuestaCorrectaNormalizada = 'verdadero';
    }

    setState(() {
      _respuestaSeleccionada = respuestaUsuario; // Guarda la respuesta seleccionada para mostrar el color
      _haRespondido = true; // Marca que ya se respondió
      if (respuestaUsuarioNormalizada == respuestaCorrectaNormalizada) {
        _respuestasCorrectas++;
      }
    });

    // Espera un momento antes de pasar a la siguiente pregunta para que el usuario vea el feedback
    Future.delayed(const Duration(seconds: 2), () {
      _siguientePregunta();
    });
  }

  void _siguientePregunta() {
    if (_preguntaActualIndex < _preguntasDelExamen.length - 1) {
      setState(() {
        _preguntaActualIndex++;
        _respuestaSeleccionada = null; // Reinicia la selección para la nueva pregunta
        _haRespondido = false; // Reinicia el estado de respuesta
        _cargarPreguntaActual(); // *** NUEVA LLAMADA PARA CARGAR LAS NUEVAS OPCIONES MEZCLADAS ***
        _iniciarTemporizadorPregunta(); // Inicia temporizador para la nueva pregunta
      });
    } else {
      _finalizarExamen();
    }
  }

  void _finalizarExamen() {
    _timer?.cancel(); // Asegúrate de detener el temporizador final
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (context) => ResultadosScreen(
          respuestasCorrectas: _respuestasCorrectas,
          totalPreguntas: _preguntasDelExamen.length,
          tiemposPorPregunta: _tiemposPorPregunta,
        ),
      ),
    );
  }

  // Helper para determinar el color de fondo del botón de opción
  Color? _getOptionButtonColor(String opcion) {
    if (!_haRespondido) return Theme.of(context).primaryColor; // Color por defecto si no se ha respondido

    final preguntaActual = _preguntasDelExamen[_preguntaActualIndex];
    String respuestaCorrectaNormalizada = preguntaActual.respuestaCorrecta.toLowerCase().trim();
    String opcionNormalizada = opcion.toLowerCase().trim();

    // Normalización para V/F
    if (preguntaActual.esVerdaderoFalso) {
      if (respuestaCorrectaNormalizada == 'f') respuestaCorrectaNormalizada = 'falso';
      if (respuestaCorrectaNormalizada == 'v') respuestaCorrectaNormalizada = 'verdadero';
    }

    if (opcionNormalizada == respuestaCorrectaNormalizada) {
      return Colors.green[700]; // Color verde para la respuesta correcta
    } else if (opcion == _respuestaSeleccionada) {
      return Colors.red[700]; // Color rojo para la respuesta incorrecta seleccionada
    }
    return Colors.grey[600]; // Color para las opciones no seleccionadas una vez que se ha respondido
  }

  // Helper para determinar el color del texto del botón de opción
  Color _getOptionButtonTextColor(String opcion) {
    if (!_haRespondido) return Colors.white; // Texto blanco por defecto
    
    // Si ya se ha respondido, el color del texto será siempre blanco para contrastar con los fondos rojo/verde/gris
    return Colors.white;
  }

  @override
  Widget build(BuildContext context) {
    if (_preguntasDelExamen.isEmpty) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final preguntaActual = _preguntasDelExamen[_preguntaActualIndex];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Examen de Operatoria'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Cronómetro
            Text(
              'Tiempo: ${_segundosTranscurridos}s',
              textAlign: TextAlign.right,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
            ),
            const SizedBox(height: 20),

            // Progreso del examen
            LinearProgressIndicator(
              value: (_preguntaActualIndex + 1) / _preguntasDelExamen.length,
              backgroundColor: Colors.grey[300],
              color: Theme.of(context).hintColor, // Usa el color de acento del tema
            ),
            const SizedBox(height: 10),
            Text(
              'Pregunta ${_preguntaActualIndex + 1} de ${_preguntasDelExamen.length}',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16, color: Colors.black54),
            ),
            const SizedBox(height: 30),

            // Enunciado de la Pregunta
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              color: Colors.white, // Fondo blanco para la tarjeta del enunciado
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Text(
                  preguntaActual.enunciado,
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w600, color: Colors.black87),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
            const SizedBox(height: 30),

            // Opciones de Respuesta
            Expanded(
              child: ListView.builder(
                // *** USO DE LA NUEVA VARIABLE DE ESTADO ***
                itemCount: _currentQuestionOptions.length, 
                itemBuilder: (context, index) {
                  // *** USO DE LA NUEVA VARIABLE DE ESTADO ***
                  final opcion = _currentQuestionOptions[index]; 
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: ElevatedButton(
                      // Si ya respondió, el botón está deshabilitado
                      onPressed: _haRespondido ? null : () => _evaluarRespuesta(opcion), 
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                        elevation: 3,
                        backgroundColor: _getOptionButtonColor(opcion), // Color dinámico
                      ),
                      child: Text(
                        opcion,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 18,
                          color: _getOptionButtonTextColor(opcion), // Color de texto dinámico
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}