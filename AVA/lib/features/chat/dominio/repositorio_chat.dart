import 'mensaje.dart';

/// Mensajes del chat accesible (HU-30).
///
/// Implementaciones: `RepositorioChatSimulado` (pruebas) y
/// `RepositorioChatFirebase`.
abstract interface class RepositorioChat {
  /// Conversación del alumno, del mensaje más antiguo al más reciente.
  Future<List<Mensaje>> mensajes(String idEstudiante);

  /// La conversación del alumno al momento: emite la lista entera (del más
  /// antiguo al más reciente) cada vez que llega, se envía o se lee un
  /// mensaje, sin tener que recargar.
  Stream<List<Mensaje>> escuchar(String idEstudiante);

  Future<void> enviar(Mensaje mensaje);

  /// Marca como leídos los mensajes de la otra parte: si quien lee es el
  /// alumno ([porEstudiante]), los de los tutores, y al revés.
  Future<void> marcarLeidos(String idEstudiante, {required bool porEstudiante});

  String nuevoId();
}

/// Mensajes sin leer por el alumno ([paraEstudiante]) o por sus tutores.
int sinLeer(Iterable<Mensaje> mensajes, {required bool paraEstudiante}) =>
    mensajes.where((m) => !m.leido && m.deEstudiante != paraEstudiante).length;
