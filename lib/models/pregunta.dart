// Necesario para .shuffle()

class Pregunta {
  final String enunciado;
  final String respuestaCorrecta;
  final bool esVerdaderoFalso; // true para V/F, false para selección múltiple
  final List<String>? opcionesAdicionales; // Solo para selección múltiple

  Pregunta({
    required this.enunciado,
    required this.respuestaCorrecta,
    required this.esVerdaderoFalso,
    this.opcionesAdicionales,
  });

  // Getter para obtener todas las opciones mezcladas para una pregunta
  // Esto asegura que el orden de las opciones cambie cada vez.
  List<String> get todasLasOpciones {
    if (esVerdaderoFalso) {
      return ['Verdadero', 'Falso'];
    } else {
      List<String> opciones = [respuestaCorrecta];
      if (opcionesAdicionales != null) {
        opciones.addAll(opcionesAdicionales!);
      }
      opciones.shuffle(); // Mezcla las opciones
      return opciones;
    }
  }
}