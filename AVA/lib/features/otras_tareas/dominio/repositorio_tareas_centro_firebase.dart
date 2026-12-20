import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../core/utilidades/controlador_carga.dart';
import 'repositorio_tareas_centro.dart';
import 'tarea_centro.dart';

/// Otras tareas del centro en Cloud Firestore (HU-33, HU-35, T-155):
/// - `tareas_centro/{id}`: nombre, pictograma, color, encargado y si recibe
///   peticiones. Reprografía (`reprografia`) existe siempre.
/// - `tareas_centro_dias/{idTarea}_{yyyy-MM-dd}`: quién va ese día, con un
///   campo por estudiante en `participacion`.
/// - `peticiones_centro/{id}`: peticiones a una tarea (por ejemplo, a
///   reprografía) y si están hechas.
class RepositorioTareasCentroFirebase implements RepositorioTareasCentro {
  RepositorioTareasCentroFirebase({FirebaseFirestore? firestore})
    : _db = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _db;

  CollectionReference<Map<String, dynamic>> get _tareas =>
      _db.collection('tareas_centro');

  DocumentReference<Map<String, dynamic>> _dia(String idTarea, DateTime f) =>
      _db
          .collection('tareas_centro_dias')
          .doc('${idTarea}_${claveFechaTareaCentro(f)}');

  CollectionReference<Map<String, dynamic>> get _peticiones =>
      _db.collection('peticiones_centro');

  @override
  Future<List<TareaCentro>> listar() async {
    final resultado = await _tareas.get();
    final tareas = [
      for (final doc in resultado.docs) TareaCentro.fromMap(doc.id, doc.data()),
    ];
    final conReprografia = tareas.any((t) => t.esReprografia)
        ? tareas
        : [TareaCentro.reprografia, ...tareas];
    return conReprografia..sort((a, b) => a.nombre.compareTo(b.nombre));
  }

  @override
  Future<void> guardar(TareaCentro tarea) =>
      _tareas.doc(tarea.id).set(tarea.toMap());

  @override
  Future<void> eliminar(String idTarea) async {
    if (idTarea == TareaCentro.idReprografia) {
      throw const ErrorConMensaje('Reprografía no se puede quitar.');
    }
    await _tareas.doc(idTarea).delete();
  }

  @override
  Future<Map<String, Participacion>> participacion({
    required String idTarea,
    required DateTime fecha,
  }) async {
    final datos = (await _dia(idTarea, fecha).get()).data();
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
  }) => _dia(idTarea, fecha).set({
    'idTarea': idTarea,
    'fecha': claveFechaTareaCentro(fecha),
    // Solo se cambia la respuesta de ese estudiante.
    'participacion': {
      participacion.idEstudiante: {
        ...participacion.toMap(),
        'actualizadoEn': FieldValue.serverTimestamp(),
      },
    },
  }, SetOptions(merge: true));

  @override
  Future<List<PeticionTareaCentro>> peticiones(String idTarea) async {
    final resultado = await _peticiones
        .where('idTarea', isEqualTo: idTarea)
        .get();
    return ordenarPeticiones([
      for (final doc in resultado.docs)
        PeticionTareaCentro.fromMap(doc.id, doc.data()),
    ]);
  }

  @override
  Future<void> crearPeticion(PeticionTareaCentro peticion) =>
      _peticiones.doc(peticion.id).set(peticion.toMap());

  @override
  Future<void> marcarPeticion(
    String idPeticion, {
    required bool hecha,
    required String idActor,
  }) => _peticiones.doc(idPeticion).update({
    'hecha': hecha,
    'hechaPor': hecha ? idActor : null,
  });

  @override
  String nuevoId(String prefijo) => _peticiones.doc().id;
}
