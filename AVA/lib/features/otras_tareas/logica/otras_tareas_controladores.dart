import '../../../core/modelos/recurso_visual.dart';
import '../../../core/constantes/paleta.dart';
import '../../../core/utilidades/controlador_carga.dart';
import '../../aulas/dominio/repositorio_aulas.dart';
import '../../comedor/logica/listado_cocina.dart';
import '../../perfil/dominio/perfil_estudiante.dart';
import '../../perfil/dominio/repositorio_estudiantes.dart';
import '../dominio/repositorio_tareas_centro.dart';
import '../dominio/tarea_centro.dart';

/// Lo que ha respondido un alumno para un día: `true` va, `false` no va y
/// `null` todavía no ha respondido.
typedef DiaTareaCentro = ({DateTime dia, bool? va});

/// Un alumno con su respuesta del día.
typedef FilaTareaCentro = ({Estudiante estudiante, Participacion? respuesta});

/// Estudiantes activos de todas las clases: las tareas del centro y su
/// encargado son para todo el centro, no para un aula.
Future<List<Estudiante>> estudiantesDelCentro(
  RepositorioAulas aulas,
  RepositorioEstudiantes estudiantes,
) async => [
  for (final aula in await aulas.obtenerAulas())
    for (final estudiante in await estudiantes.listar(idAula: aula.id))
      if (estudiante.activo) estudiante,
];

/// Tareas del centro para el menú «Otras tareas» del alumno [idEstudiante].
/// Las que reciben encargos (como reprografía) solo las ve su encargado: el
/// resto de alumnos marca los días de las demás.
class TareasCentroControlador extends ControladorCarga<List<TareaCentro>> {
  TareasCentroControlador(this._repositorio, {this.idEstudiante});

  final RepositorioTareasCentro _repositorio;
  final String? idEstudiante;

  @override
  Future<List<TareaCentro>> obtenerDatos() async => [
    for (final tarea in await _repositorio.listar())
      if (idEstudiante == null ||
          !tarea.conPeticiones ||
          tarea.idEncargado == idEstudiante)
        tarea,
  ];

  @override
  String get mensajeErrorCarga => 'No se han podido cargar las tareas.';
}

/// El alumno marca qué días de la semana va a una tarea del centro, igual
/// que en el comedor (T-155).
class TareaCentroEstudianteControlador
    extends ControladorCarga<List<DiaTareaCentro>> {
  TareaCentroEstudianteControlador({
    required RepositorioTareasCentro repositorio,
    required this.tarea,
    required this.estudiante,
    DateTime Function()? reloj,
  }) : _repositorio = repositorio,
       _reloj = reloj ?? DateTime.now;

  final RepositorioTareasCentro _repositorio;
  final TareaCentro tarea;
  final Estudiante estudiante;
  final DateTime Function() _reloj;

  /// Si es el encargado de esta tarea (T-142, T-152).
  bool get esEncargado => tarea.idEncargado == estudiante.id;

  @override
  Future<List<DiaTareaCentro>> obtenerDatos() async => [
    for (final dia in CalculosComedor.diasDeLaSemana(_reloj()))
      (
        dia: dia,
        va: (await _repositorio.participacion(
          idTarea: tarea.id,
          fecha: dia,
        ))[estudiante.id]?.va,
      ),
  ];

  @override
  String get mensajeErrorCarga => 'No se ha podido abrir la tarea.';

  Participacion _respuesta(bool va) => Participacion(
    idEstudiante: estudiante.id,
    va: va,
    origen: OrigenParticipacion.estudiante,
    idActor: estudiante.id,
  );

  /// Cambia la respuesta de [dia]. Como en el comedor, al marcar un día los
  /// demás sin responder quedan como «no va».
  Future<void> cambiar(DiaTareaCentro dia) async {
    await Future.wait([
      _repositorio.registrarParticipacion(
        idTarea: tarea.id,
        fecha: dia.dia,
        participacion: _respuesta(!(dia.va ?? false)),
      ),
      for (final otro in datos ?? const <DiaTareaCentro>[])
        if (otro.dia != dia.dia && otro.va == null)
          _repositorio.registrarParticipacion(
            idTarea: tarea.id,
            fecha: otro.dia,
            participacion: _respuesta(false),
          ),
    ]);
    await cargar();
  }
}

/// Lista de un día de una tarea del centro: la consulta el encargado
/// (T-155) y la revisa y corrige el tutor (T-153).
class ListaTareaCentroControlador
    extends ControladorCarga<List<FilaTareaCentro>> {
  ListaTareaCentroControlador({
    required RepositorioTareasCentro repositorio,
    required RepositorioEstudiantes estudiantes,
    required RepositorioAulas aulas,
    required this.tarea,
    required this.fecha,
    required this.idActor,
  }) : _repositorio = repositorio,
       _estudiantes = estudiantes,
       _aulas = aulas;

  final RepositorioTareasCentro _repositorio;
  final RepositorioEstudiantes _estudiantes;
  final RepositorioAulas _aulas;
  final TareaCentro tarea;
  final DateTime fecha;
  final String idActor;

  @override
  Future<List<FilaTareaCentro>> obtenerDatos() async {
    final respuestas = await _repositorio.participacion(
      idTarea: tarea.id,
      fecha: fecha,
    );
    return [
      for (final estudiante in await estudiantesDelCentro(_aulas, _estudiantes))
        (estudiante: estudiante, respuesta: respuestas[estudiante.id]),
    ];
  }

  @override
  String get mensajeErrorCarga => 'No se ha podido cargar la lista.';

  /// Alumnos que van ese día.
  List<Estudiante> get van => [
    for (final fila in datos ?? const <FilaTareaCentro>[])
      if (fila.respuesta?.va ?? false) fila.estudiante,
  ];

  int get sinResponder => (datos ?? const <FilaTareaCentro>[])
      .where((f) => f.respuesta == null)
      .length;

  /// El tutor corrige la respuesta de un alumno (T-153).
  Future<void> marcar(Estudiante estudiante, {required bool va}) async {
    await _repositorio.registrarParticipacion(
      idTarea: tarea.id,
      fecha: fecha,
      participacion: Participacion(
        idEstudiante: estudiante.id,
        va: va,
        origen: OrigenParticipacion.tutor,
        idActor: idActor,
      ),
    );
    await cargar();
  }
}

/// Peticiones a una tarea del centro, como reprografía (HU-33, T-143): el
/// personal las crea y el encargado las marca como hechas.
class PeticionesControlador
    extends ControladorCarga<List<PeticionTareaCentro>> {
  PeticionesControlador({
    required RepositorioTareasCentro repositorio,
    required this.tarea,
    required this.idActor,
    this.nombreActor = '',
    DateTime Function()? reloj,
  }) : _repositorio = repositorio,
       _reloj = reloj ?? DateTime.now;

  final RepositorioTareasCentro _repositorio;
  final TareaCentro tarea;
  final String idActor;
  final String nombreActor;
  final DateTime Function() _reloj;

  @override
  Future<List<PeticionTareaCentro>> obtenerDatos() =>
      _repositorio.peticiones(tarea.id);

  @override
  String get mensajeErrorCarga => 'No se han podido cargar las peticiones.';

  List<PeticionTareaCentro> get pendientes => [
    for (final p in datos ?? const <PeticionTareaCentro>[])
      if (!p.hecha) p,
  ];

  /// Comprueba un encargo. En reprografía hacen falta los tres pasos (clase,
  /// copias y a quién llevárselas) y el día. Devuelve el motivo si no vale.
  String? validar({
    required String texto,
    String? idAula,
    int copias = 0,
    String entregarA = '',
    DateTime? paraDia,
  }) {
    final completo =
        idAula != null &&
        copias > 0 &&
        entregarA.trim().isNotEmpty &&
        paraDia != null;
    return texto.trim().isEmpty
        ? 'Escribe qué hay que copiar o hacer.'
        : tarea.esReprografia && !completo
        ? 'Elige la clase, el número de copias, a quién llevárselas y el día.'
        : copias < 0
        ? 'El número de copias no es válido.'
        : null;
  }

  /// Crea un encargo. Devuelve el motivo si no es válido.
  Future<String?> crear({
    required String texto,
    String? idAula,
    String nombreAula = '',
    int copias = 0,
    String entregarA = '',
    DateTime? paraDia,
    String observaciones = '',
  }) async {
    final error = validar(
      texto: texto,
      idAula: idAula,
      copias: copias,
      entregarA: entregarA,
      paraDia: paraDia,
    );
    if (error == null) {
      await _repositorio.crearPeticion(
        PeticionTareaCentro(
          id: _repositorio.nuevoId('peticion'),
          idTarea: tarea.id,
          texto: texto.trim(),
          creadaEn: _reloj(),
          idSolicitante: idActor,
          nombreSolicitante: nombreActor,
          idAula: idAula,
          nombreAula: nombreAula,
          copias: copias,
          entregarA: entregarA.trim(),
          paraDia: paraDia,
          observaciones: observaciones.trim(),
        ),
      );
      await cargar();
    }
    return error;
  }

  Future<void> marcar(
    PeticionTareaCentro peticion, {
    required bool hecha,
  }) async {
    await _repositorio.marcarPeticion(
      peticion.id,
      hecha: hecha,
      idActor: idActor,
    );
    await cargar();
  }
}

/// El tutor configura las otras tareas del centro (HU-35): crearlas,
/// cambiarlas y quitarlas (T-150, T-151) y nombrar a su encargado (T-152).
class GestionTareasCentroControlador
    extends ControladorCarga<List<TareaCentro>> {
  GestionTareasCentroControlador({
    required RepositorioTareasCentro repositorio,
    required RepositorioEstudiantes estudiantes,
    required RepositorioAulas aulas,
  }) : _repositorio = repositorio,
       _estudiantes = estudiantes,
       _aulas = aulas;

  final RepositorioTareasCentro _repositorio;
  final RepositorioEstudiantes _estudiantes;
  final RepositorioAulas _aulas;

  /// Tarea que se está viendo.
  TareaCentro? elegida;

  /// Alumnos activos de todas las clases, para elegir encargado.
  List<Estudiante> estudiantesCentro = const [];

  @override
  Future<List<TareaCentro>> obtenerDatos() async {
    final tareas = await _repositorio.listar();
    final actual = elegida;
    elegida = actual == null
        ? tareas.firstOrNull
        : tareas.where((t) => t.id == actual.id).firstOrNull ??
              tareas.firstOrNull;
    estudiantesCentro = await estudiantesDelCentro(_aulas, _estudiantes);
    return tareas;
  }

  @override
  String get mensajeErrorCarga => 'No se han podido cargar las tareas.';

  void elegir(TareaCentro tarea) {
    elegida = tarea;
    notifyListeners();
  }

  /// Comprueba el nombre de una tarea. Devuelve el motivo si no vale.
  String? validarNombre(String nombre, {String? idActual}) {
    final limpio = nombre.trim().toLowerCase();
    final repetido = (datos ?? const <TareaCentro>[]).any(
      (t) => t.id != idActual && t.nombre.trim().toLowerCase() == limpio,
    );
    return limpio.isEmpty
        ? 'Escribe el nombre de la tarea.'
        : repetido
        ? 'Ya hay una tarea con ese nombre.'
        : null;
  }

  /// Crea una tarea nueva. Devuelve el motivo si no se puede.
  Future<String?> crear({
    required String nombre,
    RecursoVisual? pictograma,
    ColorPastel color = ColorPastel.amarillo,
    bool conPeticiones = false,
  }) async {
    final error = validarNombre(nombre);
    if (error == null) {
      final tarea = TareaCentro(
        id: _repositorio.nuevoId('tarea_centro'),
        nombre: nombre.trim(),
        pictograma: pictograma,
        color: color,
        conPeticiones: conPeticiones,
      );
      await _repositorio.guardar(tarea);
      elegida = tarea;
      await cargar();
    }
    return error;
  }

  /// Cambia nombre, pictograma, color o peticiones. Devuelve el motivo si no
  /// se puede.
  Future<String?> actualizar(TareaCentro tarea) async {
    final error = validarNombre(tarea.nombre, idActual: tarea.id);
    if (error == null) {
      await _repositorio.guardar(tarea);
      elegida = tarea;
      await cargar();
    }
    return error;
  }

  /// Quita una tarea. Reprografía no se puede quitar (T-151).
  Future<String?> eliminar(TareaCentro tarea) async {
    String? error;
    if (tarea.esReprografia) {
      error = 'Reprografía no se puede quitar.';
    } else {
      await _repositorio.eliminar(tarea.id);
      elegida = null;
      await cargar();
    }
    return error;
  }

  /// Nombra al encargado de la tarea elegida, o lo quita si [idEstudiante]
  /// es `null` (T-142, T-152).
  Future<void> elegirEncargado(String? idEstudiante) async {
    final actual = elegida;
    if (actual != null) {
      final cambiada = idEstudiante == null
          ? actual.copyWith(quitarEncargado: true)
          : actual.copyWith(idEncargado: idEstudiante);
      await _repositorio.guardar(cambiada);
      elegida = cambiada;
      await cargar();
    }
  }
}
