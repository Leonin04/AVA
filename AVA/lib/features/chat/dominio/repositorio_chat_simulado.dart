import 'dart:async';

import '../../../core/servicios/almacen_simulado.dart';
import 'mensaje.dart';
import 'repositorio_chat.dart';

/// Mensajes del chat en el [AlmacenSimulado], para las pruebas y el modo sin
/// conexión. Avisa a quien escucha cada vez que cambia una conversación.
class RepositorioChatSimulado implements RepositorioChat {
  RepositorioChatSimulado(this._almacen);

  static const _coleccion = 'mensajes';

  final AlmacenSimulado _almacen;

  /// Alumno cuya conversación ha cambiado.
  final _cambios = StreamController<String>.broadcast();

  @override
  Future<List<Mensaje>> mensajes(String idEstudiante) async => enOrden([
    for (final (id, datos) in _almacen.listar(
      _coleccion,
      donde: (d) => d['idEstudiante'] == idEstudiante,
    ))
      Mensaje.fromMap(id, datos),
  ]);

  @override
  Stream<List<Mensaje>> escuchar(String idEstudiante) async* {
    yield await mensajes(idEstudiante);
    await for (final cambiado in _cambios.stream) {
      if (cambiado == idEstudiante) yield await mensajes(idEstudiante);
    }
  }

  @override
  Future<void> enviar(Mensaje mensaje) async {
    _almacen.guardar(_coleccion, mensaje.id, mensaje.toMap());
    _cambios.add(mensaje.idEstudiante);
  }

  @override
  Future<void> marcarLeidos(
    String idEstudiante, {
    required bool porEstudiante,
  }) async {
    final pendientes = _almacen.listar(
      _coleccion,
      donde: (d) =>
          d['idEstudiante'] == idEstudiante &&
          d['deEstudiante'] != porEstudiante &&
          d['leido'] != true,
    );
    for (final (id, datos) in pendientes) {
      _almacen.guardar(_coleccion, id, {...datos, 'leido': true});
    }
    if (pendientes.isNotEmpty) _cambios.add(idEstudiante);
  }

  @override
  String nuevoId() => _almacen.nuevoId('mensaje');
}
