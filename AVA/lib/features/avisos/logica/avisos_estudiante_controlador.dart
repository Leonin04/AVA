import 'dart:async';

import 'package:flutter/foundation.dart';

import '../../../core/servicios/servicio_notificaciones.dart';
import '../../autenticacion/logica/sesion_controlador.dart';
import '../../tareas/dominio/repositorio_tareas.dart';
import 'planificador_avisos.dart';

/// Avisos previos al estudiante con la sesión iniciada (HU-28).
///
/// Mientras la app está abierta revisa cada [intervalo] las tareas de hoy y
/// deja en [aviso] el que toca mostrar. Cada aviso se muestra una sola vez
/// (T-135) y, si cambia la hora de la tarea o su antelación, se recalcula
/// solo porque se lee de las tareas guardadas (T-131).
///
/// Además programa en el dispositivo los avisos de los próximos
/// [diasProgramados] días, para que lleguen aunque la aplicación esté en
/// segundo plano o cerrada (RNF-07, T-130). Se vuelven a programar cada
/// [intervaloProgramacion] (por si el tutor cambia una tarea o el alumno ya
/// la ha empezado) y se quitan al
/// cerrar la sesión, porque la tableta la comparten varios alumnos.
class AvisosEstudianteControlador extends ChangeNotifier {
  AvisosEstudianteControlador({
    required RepositorioTareas tareas,
    required SesionControlador sesion,
    this.intervalo = const Duration(seconds: 30),
    this.intervaloProgramacion = const Duration(minutes: 1),
    ServicioNotificaciones? notificaciones,
    DateTime Function()? reloj,
  }) : _tareas = tareas,
       _sesion = sesion,
       _notificaciones = notificaciones ?? NotificacionesEnMemoria(),
       _reloj = reloj ?? DateTime.now {
    _sesion.addListener(_alCambiarSesion);
    _alCambiarSesion();
  }

  final RepositorioTareas _tareas;
  final SesionControlador _sesion;
  final DateTime Function() _reloj;
  final Duration intervalo;
  final Duration intervaloProgramacion;
  final ServicioNotificaciones _notificaciones;

  /// Días en los que se programan avisos en el dispositivo.
  static const diasProgramados = 7;

  Timer? _programacion;

  /// Lo último programado, para no tocar el sistema si no cambia nada.
  String? _ultimaProgramacion;

  final Set<String> _mostrados = {};
  Timer? _revision;
  AvisoPrevio? _aviso;
  String? _idEstudiante;

  /// Aviso que hay que mostrar ahora, o `null`.
  AvisoPrevio? get aviso => _aviso;

  void _alCambiarSesion() {
    final id = _sesion.estudiante?.id;
    if (id != _idEstudiante) {
      _idEstudiante = id;
      _revision?.cancel();
      _programacion?.cancel();
      _mostrados.clear();
      _aviso = null;
      _ultimaProgramacion = null;
      if (id != null) {
        _revision = Timer.periodic(intervalo, (_) => unawaited(revisar()));
        _programacion = Timer.periodic(
          intervaloProgramacion,
          (_) => unawaited(programar()),
        );
        unawaited(revisar());
        unawaited(programar());
      } else {
        unawaited(_cancelar());
      }
      notifyListeners();
    }
  }

  /// Busca el próximo aviso que toca. Si no se pueden leer las tareas (por
  /// ejemplo, sin conexión), lo intenta en la siguiente revisión.
  Future<void> revisar() async {
    final id = _idEstudiante;
    if (id != null && _aviso == null) {
      final ahora = _reloj();
      final hoy = DateTime(ahora.year, ahora.month, ahora.day);
      try {
        final tareas = await _tareas.obtenerTareas(
          idEstudiante: id,
          desde: hoy,
          hasta: hoy.add(const Duration(days: 1)),
        );
        final pendientes = PlanificadorAvisos.pendientes(
          tareas,
          ahora,
          mostrados: _mostrados,
        );
        if (pendientes.isNotEmpty && id == _idEstudiante) {
          _aviso = pendientes.first;
          notifyListeners();
        }
      } on Exception {
        // Se vuelve a intentar en la próxima revisión.
      }
    }
  }

  /// Programa en el dispositivo los avisos previos de los próximos
  /// [diasProgramados] días (RF-25, T-130). Si no se pueden leer las tareas,
  /// se deja lo que hubiera y se intenta en la siguiente programación.
  Future<void> programar() async {
    final id = _idEstudiante;
    if (id != null) {
      final ahora = _reloj();
      final hoy = DateTime(ahora.year, ahora.month, ahora.day);
      try {
        final tareas = await _tareas.obtenerTareas(
          idEstudiante: id,
          desde: hoy,
          hasta: hoy.add(const Duration(days: diasProgramados)),
        );
        final avisos = [
          for (final aviso in PlanificadorAvisos.avisosPrevios(tareas))
            if (aviso.momento.isAfter(ahora))
              AvisoProgramado(
                id: aviso.clave.hashCode & 0x7fffffff,
                momento: aviso.momento,
                titulo: 'Prepárate: ${aviso.tarea.titulo}',
                cuerpo: aviso.texto,
              ),
        ];
        final firma = [
          for (final a in avisos)
            '${a.id}@${a.momento.toIso8601String()}:${a.titulo}',
        ].join(',');
        if (id == _idEstudiante && firma != _ultimaProgramacion) {
          await _notificaciones.programar(avisos);
          _ultimaProgramacion = firma;
        }
      } on Exception {
        // Se vuelve a intentar en la próxima programación.
      }
    }
  }

  Future<void> _cancelar() async {
    try {
      await _notificaciones.cancelarTodos();
    } on Exception {
      // Si no se pueden quitar, caducan solos al pasar su hora.
    }
  }

  /// El estudiante ha visto el aviso: no se vuelve a mostrar.
  void descartar() {
    final aviso = _aviso;
    if (aviso != null) {
      _mostrados.add(aviso.clave);
      _aviso = null;
      notifyListeners();
      unawaited(revisar());
    }
  }

  @override
  void dispose() {
    _revision?.cancel();
    _programacion?.cancel();
    _sesion.removeListener(_alCambiarSesion);
    super.dispose();
  }
}
