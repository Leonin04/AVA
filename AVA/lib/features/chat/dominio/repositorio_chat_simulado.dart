import '../../../core/servicios/almacen_simulado.dart';
import 'mensaje.dart';
import 'repositorio_chat.dart';

/// Mensajes del chat en el [AlmacenSimulado], para las pruebas.
class RepositorioChatSimulado implements RepositorioChat {
  RepositorioChatSimulado(this._almacen);

  static const _coleccion = 'mensajes';

  final AlmacenSimulado _almacen;

  @override
  Future<List<Mensaje>> mensajes(String idEstudiante) async => [
    for (final (id, datos) in _almacen.listar(
      _coleccion,
      donde: (d) => d['idEstudiante'] == idEstudiante,
    ))
      Mensaje.fromMap(id, datos),
  ]..sort((a, b) => a.enviadoEn.compareTo(b.enviadoEn));

  @override
  Future<void> enviar(Mensaje mensaje) async =>
      _almacen.guardar(_coleccion, mensaje.id, mensaje.toMap());

  @override
  Future<void> marcarLeidos(
    String idEstudiante, {
    required bool porEstudiante,
  }) async {
    for (final (id, datos) in _almacen.listar(
      _coleccion,
      donde: (d) =>
          d['idEstudiante'] == idEstudiante &&
          d['deEstudiante'] != porEstudiante &&
          d['leido'] != true,
    )) {
      _almacen.guardar(_coleccion, id, {...datos, 'leido': true});
    }
  }

  @override
  String nuevoId() => _almacen.nuevoId('mensaje');
}
