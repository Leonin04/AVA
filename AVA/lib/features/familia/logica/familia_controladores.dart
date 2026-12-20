import 'dart:async';

import '../../../core/utilidades/controlador_carga.dart';
import '../../agenda/logica/calculos_agenda.dart';
import '../../autenticacion/dominio/cuenta.dart';
import '../../autenticacion/logica/permisos.dart';
import '../../aulas/dominio/repositorio_aulas.dart';
import '../../perfil/dominio/perfil_estudiante.dart';
import '../../perfil/dominio/repositorio_estudiantes.dart';
import '../../tareas/dominio/repositorio_tareas.dart';
import '../../tareas/dominio/tarea_agenda.dart';

/// Alumnos vinculados a la cuenta: para el familiar, su hijo o hijos; para
/// un tutor, los suyos (HU-17, T-137).
Future<List<Estudiante>> alumnosDeLaCuenta(
  Cuenta cuenta,
  RepositorioEstudiantes estudiantes,
  RepositorioAulas aulas,
) async => Permisos.estudiantesVisibles(
  cuenta,
  await estudiantes.listar(),
  await aulas.obtenerAulas(),
);

/// Identificador de la tarea de la que sale una aparición: las tareas que
/// se repiten tienen una aparición por día (`{id}|{fecha}`).
String idBase(Tarea tarea) => tarea.id.split('|').first;

/// Base común: carga los alumnos de la cuenta y permite elegir uno.
abstract class _ConAlumnoElegido<T> extends ControladorCarga<T> {
  _ConAlumnoElegido({
    required this.cuenta,
    required RepositorioEstudiantes estudiantes,
    required RepositorioAulas aulas,
  }) : _estudiantes = estudiantes,
       _aulas = aulas;

  final Cuenta cuenta;
  final RepositorioEstudiantes _estudiantes;
  final RepositorioAulas _aulas;

  List<Estudiante> alumnos = const [];
  Estudiante? elegido;

  /// Carga los alumnos si aún no se han cargado y elige el primero.
  Future<Estudiante?> prepararAlumno() async {
    if (alumnos.isEmpty) {
      alumnos = await alumnosDeLaCuenta(cuenta, _estudiantes, _aulas);
    }
    final actual = elegido;
    elegido = actual == null
        ? alumnos.firstOrNull
        : alumnos.where((a) => a.id == actual.id).firstOrNull ??
              alumnos.firstOrNull;
    return elegido;
  }

  void elegir(Estudiante alumno) {
    elegido = alumno;
    unawaited(cargar());
  }
}

/// Rutinas para casa de un alumno (HU-31): sus tareas de tipo «Casa» de los
/// próximos siete días, una por rutina aunque se repita.
class RutinasCasaControlador extends _ConAlumnoElegido<List<Tarea>> {
  RutinasCasaControlador({
    required super.cuenta,
    required super.estudiantes,
    required super.aulas,
    required RepositorioTareas tareas,
    DateTime Function()? reloj,
  }) : _tareas = tareas,
       _reloj = reloj ?? DateTime.now;

  final RepositorioTareas _tareas;
  final DateTime Function() _reloj;

  DateTime get hoy => CalculosAgenda.soloFecha(_reloj());

  @override
  Future<List<Tarea>> obtenerDatos() async {
    final alumno = await prepararAlumno();
    final List<Tarea> rutinas;
    if (alumno == null) {
      rutinas = const [];
    } else {
      final dias = CalculosAgenda.sieteDiasDesde(hoy);
      final tareas = await _tareas.obtenerTareas(
        idEstudiante: alumno.id,
        desde: dias.first,
        hasta: dias.last.add(const Duration(days: 1)),
      );
      final vistas = <String>{};
      rutinas = [
        for (final tarea in CalculosAgenda.ordenarPorHora(tareas))
          if (tarea.tipo == TipoTarea.domestica && vistas.add(idBase(tarea)))
            tarea,
      ];
    }
    return rutinas;
  }

  @override
  String get mensajeErrorCarga => 'No se han podido cargar las rutinas.';
}

/// Resumen de un día: cuántas tareas del colegio tenía y cuántas terminó.
typedef ResumenDia = ({DateTime dia, int total, int terminadas});

/// Progreso de las tareas del colegio vistas desde casa (HU-32): las
/// terminadas del día elegido y un resumen de cada día de la semana. Solo
/// los alumnos vinculados a la cuenta (T-137). Se actualiza cada minuto
/// para recoger los cambios de estado (T-138).
class ProgresoFamiliaControlador extends _ConAlumnoElegido<List<Tarea>> {
  ProgresoFamiliaControlador({
    required super.cuenta,
    required super.estudiantes,
    required super.aulas,
    required RepositorioTareas tareas,
    DateTime Function()? reloj,
    Duration intervalo = const Duration(minutes: 1),
  }) : _tareas = tareas,
       _reloj = reloj ?? DateTime.now {
    _temporizador = Timer.periodic(intervalo, (_) => unawaited(cargar()));
  }

  final RepositorioTareas _tareas;
  final DateTime Function() _reloj;
  late final Timer _temporizador;

  /// Día del que se ven las tareas terminadas. Por defecto, hoy.
  late DateTime dia = CalculosAgenda.soloFecha(_reloj());

  /// Días de la semana del día elegido, de lunes a viernes.
  List<DateTime> get diasSemana => CalculosAgenda.diasDeSemana(
    dia,
  ).where((d) => !CalculosAgenda.esFinDeSemana(d)).toList();

  static bool esDelColegio(Tarea tarea) =>
      tarea.tipo == TipoTarea.escolar || tarea.tipo == TipoTarea.encargoCentro;

  @override
  Future<List<Tarea>> obtenerDatos() async {
    final alumno = await prepararAlumno();
    final dias = diasSemana;
    return alumno == null
        ? const []
        : [
            for (final tarea in await _tareas.obtenerTareas(
              idEstudiante: alumno.id,
              desde: dias.first,
              hasta: dias.last.add(const Duration(days: 1)),
            ))
              if (esDelColegio(tarea)) tarea,
          ];
  }

  @override
  String get mensajeErrorCarga => 'No se ha podido cargar el progreso.';

  void elegirDia(DateTime nuevo) {
    dia = CalculosAgenda.soloFecha(nuevo);
    unawaited(cargar());
  }

  /// Tareas del colegio terminadas el día elegido, por hora.
  List<Tarea> get terminadas => CalculosAgenda.tareasDelDia(
    (datos ?? const <Tarea>[]).where((t) => t.estado == EstadoTarea.completada),
    dia,
  );

  /// Resumen de cada día de la semana.
  List<ResumenDia> get resumen => [
    for (final d in diasSemana)
      (
        dia: d,
        total: CalculosAgenda.tareasDelDia(datos ?? const [], d).length,
        terminadas: CalculosAgenda.tareasDelDia(
          datos ?? const [],
          d,
        ).where((t) => t.estado == EstadoTarea.completada).length,
      ),
  ];

  @override
  void dispose() {
    _temporizador.cancel();
    super.dispose();
  }
}
