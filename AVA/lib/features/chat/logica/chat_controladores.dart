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
/// alumno y el tutor; al abrirla se marcan como leídos los mensajes de la
/// otra parte. Se actualiza sola para ver las respuestas.
class ConversacionControlador extends ControladorCarga<List<Mensaje>> {
  ConversacionControlador({
    required RepositorioChat repositorio,
    required this.idEstudiante,
    required this.idAutor,
    required this.nombreAutor,
    required this.esEstudiante,
    DateTime Function()? reloj,
    Duration? intervalo = const Duration(seconds: 20),
  }) : _repositorio = repositorio,
       _reloj = reloj ?? DateTime.now {
    if (intervalo != null) {
      _temporizador = Timer.periodic(intervalo, (_) => unawaited(cargar()));
    }
  }

  final RepositorioChat _repositorio;
  final String idEstudiante;
  final String idAutor;
  final String nombreAutor;

  /// Si quien usa la conversación es el propio alumno.
  final bool esEstudiante;
  final DateTime Function() _reloj;
  Timer? _temporizador;

  @override
  Future<List<Mensaje>> obtenerDatos() async {
    await _repositorio.marcarLeidos(idEstudiante, porEstudiante: esEstudiante);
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
      await cargar();
    }
    return error;
  }

  /// Mensajes del más reciente al más antiguo, para enseñar primero lo
  /// último que se ha dicho.
  List<Mensaje> get recientesPrimero =>
      (datos ?? const <Mensaje>[]).reversed.toList();

  @override
  void dispose() {
    _temporizador?.cancel();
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
