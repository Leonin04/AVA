import '../../../core/constantes/paleta.dart';
import '../../../core/constantes/pictogramas.dart';
import '../../../core/modelos/recurso_visual.dart';

/// Tarea rutinaria del centro en la que pueden participar los alumnos, como
/// reprografía (HU-35, HU-07 › T-155). Funciona como el comedor: cada alumno
/// dice qué días va y un encargado consulta la lista del día.
///
/// Si [conPeticiones], el personal del centro le hace peticiones (por
/// ejemplo, «20 copias de la ficha de mates») que el encargado va marcando
/// como hechas (HU-33).
class TareaCentro {
  const TareaCentro({
    required this.id,
    required this.nombre,
    this.pictograma,
    this.color = ColorPastel.amarillo,
    this.idEncargado,
    this.conPeticiones = false,
  });

  /// Identificador de reprografía, que existe siempre y no se puede borrar
  /// (HU-35, T-151).
  static const idReprografia = 'reprografia';

  static const reprografia = TareaCentro(
    id: idReprografia,
    nombre: 'Reprografía',
    pictograma: Pictogramas.fotocopiadora,
    conPeticiones: true,
  );

  final String id;
  final String nombre;
  final RecursoVisual? pictograma;
  final ColorPastel color;

  /// Alumno encargado, uno para todo el centro (HU-33, T-142 y T-152).
  final String? idEncargado;
  final bool conPeticiones;

  bool get esReprografia => id == idReprografia;

  TareaCentro copyWith({
    String? nombre,
    RecursoVisual? pictograma,
    ColorPastel? color,
    String? idEncargado,
    bool quitarEncargado = false,
    bool? conPeticiones,
  }) => TareaCentro(
    id: id,
    nombre: nombre ?? this.nombre,
    pictograma: pictograma ?? this.pictograma,
    color: color ?? this.color,
    idEncargado: quitarEncargado ? null : idEncargado ?? this.idEncargado,
    conPeticiones: conPeticiones ?? this.conPeticiones,
  );

  Map<String, Object?> toMap() => {
    'nombre': nombre,
    'pictograma': pictograma?.toMap(),
    'color': color.name,
    'encargado': idEncargado ?? '',
    'conPeticiones': conPeticiones,
  };

  factory TareaCentro.fromMap(String id, Map<Object?, Object?> datos) {
    final encargado = datos['encargado'] as String? ?? '';
    return TareaCentro(
      id: id,
      nombre: datos['nombre'] as String? ?? '',
      pictograma: RecursoVisual.fromMap(datos['pictograma']),
      color: ColorPastel.porNombre(datos['color'] as String?),
      idEncargado: encargado.isEmpty ? null : encargado,
      conPeticiones: datos['conPeticiones'] as bool? ?? false,
    );
  }
}

/// Quién ha registrado la participación de un alumno.
enum OrigenParticipacion {
  estudiante('El alumno'),
  tutor('El tutor');

  const OrigenParticipacion(this.nombre);

  final String nombre;

  static OrigenParticipacion desde(Object? valor) =>
      values.where((o) => o.name == valor).firstOrNull ??
      OrigenParticipacion.estudiante;
}

/// Si un alumno va a una tarea del centro un día (T-155).
class Participacion {
  const Participacion({
    required this.idEstudiante,
    required this.va,
    required this.origen,
    this.idActor,
  });

  final String idEstudiante;
  final bool va;

  /// Si la registró el tutor, se considera revisada (T-153).
  final OrigenParticipacion origen;
  final String? idActor;

  Map<String, Object?> toMap() => {
    'va': va,
    'origen': origen.name,
    'idActor': idActor,
  };

  factory Participacion.fromMap(
    String idEstudiante,
    Map<Object?, Object?> datos,
  ) => Participacion(
    idEstudiante: idEstudiante,
    va: datos['va'] as bool? ?? false,
    origen: OrigenParticipacion.desde(datos['origen']),
    idActor: datos['idActor'] as String?,
  );
}

/// Petición a una tarea del centro, por ejemplo a reprografía (HU-33,
/// T-143).
class PeticionTareaCentro {
  const PeticionTareaCentro({
    required this.id,
    required this.idTarea,
    required this.texto,
    required this.creadaEn,
    this.nombreSolicitante = '',
    this.idSolicitante,
    this.hecha = false,
    this.hechaPor,
  });

  final String id;
  final String idTarea;
  final String texto;
  final DateTime creadaEn;
  final String nombreSolicitante;
  final String? idSolicitante;
  final bool hecha;

  /// Quién la marcó como hecha (el encargado o un tutor).
  final String? hechaPor;

  Map<String, Object?> toMap() => {
    'idTarea': idTarea,
    'texto': texto,
    'creadaEn': creadaEn.toIso8601String(),
    'nombreSolicitante': nombreSolicitante,
    'idSolicitante': idSolicitante,
    'hecha': hecha,
    'hechaPor': hechaPor,
  };

  factory PeticionTareaCentro.fromMap(String id, Map<Object?, Object?> d) =>
      PeticionTareaCentro(
        id: id,
        idTarea: d['idTarea'] as String? ?? '',
        texto: d['texto'] as String? ?? '',
        creadaEn:
            DateTime.tryParse(d['creadaEn'] as String? ?? '') ?? DateTime(0),
        nombreSolicitante: d['nombreSolicitante'] as String? ?? '',
        idSolicitante: d['idSolicitante'] as String?,
        hecha: d['hecha'] as bool? ?? false,
        hechaPor: d['hechaPor'] as String?,
      );
}
