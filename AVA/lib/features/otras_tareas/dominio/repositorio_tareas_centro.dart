import 'tarea_centro.dart';

/// Datos de las otras tareas del centro (HU-33, HU-35, T-155).
///
/// Implementaciones: `RepositorioTareasCentroSimulado` (pruebas) y
/// `RepositorioTareasCentroFirebase`.
abstract interface class RepositorioTareasCentro {
  /// Tareas del centro, por nombre. Reprografía está siempre (T-151).
  Future<List<TareaCentro>> listar();

  /// Crea o cambia una tarea.
  Future<void> guardar(TareaCentro tarea);

  /// Quita una tarea. Reprografía no se puede quitar.
  Future<void> eliminar(String idTarea);

  /// Quién va a [idTarea] el día [fecha], por estudiante. Quien no aparece
  /// no ha respondido.
  Future<Map<String, Participacion>> participacion({
    required String idTarea,
    required DateTime fecha,
  });

  /// Guarda si un alumno va a [idTarea] el día [fecha].
  Future<void> registrarParticipacion({
    required String idTarea,
    required DateTime fecha,
    required Participacion participacion,
  });

  /// Peticiones de [idTarea]: primero las pendientes y después las hechas,
  /// de la más antigua a la más reciente.
  Future<List<PeticionTareaCentro>> peticiones(String idTarea);

  Future<void> crearPeticion(PeticionTareaCentro peticion);

  /// Marca una petición como hecha (o la vuelve a dejar pendiente).
  Future<void> marcarPeticion(
    String idPeticion, {
    required bool hecha,
    required String idActor,
  });

  String nuevoId(String prefijo);
}

/// Ordena los encargos: pendientes primero; dentro de cada grupo, por el día
/// para el que hacen falta (los que no tienen día, al final) y después por
/// orden de llegada.
List<PeticionTareaCentro> ordenarPeticiones(
  Iterable<PeticionTareaCentro> peticiones,
) => peticiones.toList()..sort(_comparar);

int _comparar(PeticionTareaCentro a, PeticionTareaCentro b) {
  final dia = switch ((a.paraDia, b.paraDia)) {
    (final x?, final y?) => x.compareTo(y),
    (null, null) => 0,
    (null, _) => 1,
    (_, null) => -1,
  };
  return a.hecha != b.hecha
      ? (a.hecha ? 1 : -1)
      : dia != 0
      ? dia
      : a.creadaEn.compareTo(b.creadaEn);
}

/// Clave de un día: `yyyy-MM-dd`.
String claveFechaTareaCentro(DateTime fecha) =>
    '${fecha.year.toString().padLeft(4, '0')}-'
    '${fecha.month.toString().padLeft(2, '0')}-'
    '${fecha.day.toString().padLeft(2, '0')}';
