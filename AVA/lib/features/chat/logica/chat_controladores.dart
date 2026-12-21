import 'dart:async';

import '../../../core/modelos/recurso_visual.dart';
import '../../../core/utilidades/controlador_carga.dart';
import '../../autenticacion/dominio/cuenta.dart';
import '../../aulas/dominio/repositorio_aulas.dart';
import '../../familia/logica/familia_controladores.dart';
import '../../perfil/dominio/perfil_estudiante.dart';
import '../../perfil/dominio/repositorio_estudiantes.dart';
import '../dominio/mensaje.dart';
import '../dominio/repositorio_chat.dart';

/// Conversación de un alumno con sus tutores (HU-30, T-148). La usan el
/// alumno y el tutor. Escucha la conversación: los mensajes llegan al
/// momento, sin recargar, siempre del más antiguo al más reciente. Mientras
/// está abierta, los mensajes de la otra parte se marcan como leídos.
class ConversacionControlador extends ControladorCarga<List<Mensaje>> {
  ConversacionControlador({
    required RepositorioChat repositorio,
    required this.idEstudiante,
    required this.idAutor,
    required this.nombreAutor,
    required this.esEstudiante,
    DateTime Function()? reloj,
  }) : _repositorio = repositorio,
       _reloj = reloj ?? DateTime.now;

  final RepositorioChat _repositorio;
  final String idEstudiante;
  final String idAutor;
  final String nombreAutor;

  /// Si quien usa la conversación es el propio alumno.
  final bool esEstudiante;
  final DateTime Function() _reloj;
  StreamSubscription<List<Mensaje>>? _suscripcion;

  /// Carga la conversación y, a partir de ahí, la escucha.
  @override
  Future<void> cargar() async {
    await super.cargar();
    _suscripcion ??= _repositorio
        .escuchar(idEstudiante)
        .listen(_alCambiar, onError: (Object _) {});
  }

  void _alCambiar(List<Mensaje> mensajes) {
    actualizarDatos(mensajes);
    if (sinLeer(mensajes, paraEstudiante: esEstudiante) > 0) {
      unawaited(_marcarLeidos());
    }
  }

  Future<void> _marcarLeidos() async {
    try {
      await _repositorio.marcarLeidos(
        idEstudiante,
        porEstudiante: esEstudiante,
      );
    } on Exception {
      // Sin conexión: se marcan con el siguiente cambio.
    }
  }

  @override
  Future<List<Mensaje>> obtenerDatos() async {
    await _marcarLeidos();
    return _repositorio.mensajes(idEstudiante);
  }

  @override
  String get mensajeErrorCarga => 'No se han podido cargar los mensajes.';

  /// Envía un mensaje. Devuelve el motivo si no es válido.
  Future<String?> enviar(String texto, {RecursoVisual? pictograma}) async {
    final limpio = texto.trim();
    String? error;
    if (limpio.isEmpty) {
      error = 'Escribe un mensaje.';
    } else if (limpio.length > longitudMaximaMensaje) {
      error = 'El mensaje es demasiado largo.';
    } else {
      await _repositorio.enviar(
        Mensaje(
          id: _repositorio.nuevoId(),
          idEstudiante: idEstudiante,
          idAutor: idAutor,
          nombreAutor: nombreAutor,
          deEstudiante: esEstudiante,
          texto: limpio,
          pictograma: pictograma,
          enviadoEn: _reloj(),
        ),
      );
      // No hace falta recargar: llega por la conversación que se escucha.
    }
    return error;
  }

  /// Conversación del más antiguo al más reciente, como en WhatsApp.
  List<Mensaje> get enOrdenDeLlegada => datos ?? const <Mensaje>[];

  /// Último mensaje de la conversación, o `null`.
  Mensaje? get ultimo => enOrdenDeLlegada.lastOrNull;

  @override
  void dispose() {
    unawaited(_suscripcion?.cancel());
    super.dispose();
  }
}

/// Un alumno con los mensajes que sus tutores no han leído.
typedef ResumenChat = ({Estudiante estudiante, int sinLeer});

/// Lista de conversaciones del tutor: sus alumnos, con los no leídos
/// primero (HU-30, T-147).
class ChatsTutorControlador extends ControladorCarga<List<ResumenChat>> {
  ChatsTutorControlador({
    required RepositorioChat repositorio,
    required RepositorioEstudiantes estudiantes,
    required RepositorioAulas aulas,
    required this.cuenta,
  }) : _repositorio = repositorio,
       _estudiantes = estudiantes,
       _aulas = aulas;

  final RepositorioChat _repositorio;
  final RepositorioEstudiantes _estudiantes;
  final RepositorioAulas _aulas;
  final Cuenta cuenta;

  @override
  Future<List<ResumenChat>> obtenerDatos() async {
    final resumenes = [
      for (final estudiante in await alumnosDeLaCuenta(
        cuenta,
        _estudiantes,
        _aulas,
      ))
        (
          estudiante: estudiante,
          sinLeer: sinLeer(
            await _repositorio.mensajes(estudiante.id),
            paraEstudiante: false,
          ),
        ),
    ];
    return resumenes..sort(
      (a, b) => a.sinLeer == b.sinLeer
          ? a.estudiante.nombre.compareTo(b.estudiante.nombre)
          : b.sinLeer.compareTo(a.sinLeer),
    );
  }

  @override
  String get mensajeErrorCarga => 'No se han podido cargar los mensajes.';
}
