import '../../../core/servicios/almacen_simulado.dart';
import '../../../core/utilidades/controlador_carga.dart';
import 'repositorio_tareas_centro.dart';
import 'tarea_centro.dart';

/// Otras tareas del centro en el [AlmacenSimulado], para las pruebas.
class RepositorioTareasCentroSimulado implements RepositorioTareasCentro {
  RepositorioTareasCentroSimulado(this._almacen);

  static const _tareas = 'tareas_centro';
  static const _dias = 'tareas_centro_dias';
  static const _peticiones = 'peticiones_centro';

  final AlmacenSimulado _almacen;

  @override
  Future<List<TareaCentro>> listar() async {
    final tareas = [
      for (final (id, datos) in _almacen.listar(_tareas))
        TareaCentro.fromMap(id, datos),
    ];
    final conReprografia = tareas.any((t) => t.esReprografia)
        ? tareas
        : [TareaCentro.reprografia, ...tareas];
    return conReprografia..sort((a, b) => a.nombre.compareTo(b.nombre));
  }

  @override
  Future<void> guardar(TareaCentro tarea) async =>
      _almacen.guardar(_tareas, tarea.id, tarea.toMap());

  @override
  Future<void> eliminar(String idTarea) async {
    if (idTarea == TareaCentro.idReprografia) {
      throw const ErrorConMensaje('Reprografía no se puede quitar.');
    }
    _almacen.eliminar(_tareas, idTarea);
  }

  String _clave(String idTarea, DateTime fecha) =>
      '${idTarea}_${claveFechaTareaCentro(fecha)}';

  @override
  Future<Map<String, Participacion>> participacion({
    required String idTarea,
    required DateTime fecha,
  }) async {
    final datos = _almacen.obtener(_dias, _clave(idTarea, fecha));
    final porEstudiante = datos?['participacion'] as Map? ?? const {};
    return {
      for (final MapEntry(:key, :value) in porEstudiante.entries)
        key as String: Participacion.fromMap(key, value as Map),
    };
  }

  @override
  Future<void> registrarParticipacion({
    required String idTarea,
    required DateTime fecha,
    required Participacion participacion,
  }) async {
    final clave = _clave(idTarea, fecha);
    final anterior = _almacen.obtener(_dias, clave);
    _almacen.guardar(_dias, clave, {
      'idTarea': idTarea,
      'participacion': {
        ...?anterior?['participacion'] as Map?,
        participacion.idEstudiante: participacion.toMap(),
      },
    });
  }

  @override
  Future<List<PeticionTareaCentro>> peticiones(String idTarea) async =>
      ordenarPeticiones([
        for (final (id, datos) in _almacen.listar(
          _peticiones,
          donde: (d) => d['idTarea'] == idTarea,
        ))
          PeticionTareaCentro.fromMap(id, datos),
      ]);

  @override
  Future<void> crearPeticion(PeticionTareaCentro peticion) async =>
      _almacen.guardar(_peticiones, peticion.id, peticion.toMap());

  @override
  Future<void> marcarPeticion(
    String idPeticion, {
    required bool hecha,
    required String idActor,
  }) async {
    final datos = _almacen.obtener(_peticiones, idPeticion);
    if (datos != null) {
      _almacen.guardar(_peticiones, idPeticion, {
        ...datos,
        'hecha': hecha,
        'hechaPor': hecha ? idActor : null,
      });
    }
  }

  @override
  String nuevoId(String prefijo) => _almacen.nuevoId(prefijo);
}
