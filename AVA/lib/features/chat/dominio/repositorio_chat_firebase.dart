import 'package:cloud_firestore/cloud_firestore.dart';

import 'mensaje.dart';
import 'repositorio_chat.dart';

/// Mensajes del chat en Cloud Firestore: `chats/{estudianteId}/mensajes/{id}`
/// (HU-30). Las reglas solo dejan leerlos y escribirlos al propio alumno,
/// a sus tutores y a la administración (T-149).
class RepositorioChatFirebase implements RepositorioChat {
  RepositorioChatFirebase({FirebaseFirestore? firestore})
    : _db = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _db;

  CollectionReference<Map<String, dynamic>> _mensajes(String idEstudiante) =>
      _db.collection('chats').doc(idEstudiante).collection('mensajes');

  @override
  Future<List<Mensaje>> mensajes(String idEstudiante) async {
    final resultado = await _mensajes(idEstudiante).orderBy('enviadoEn').get();
    return [
      for (final doc in resultado.docs) Mensaje.fromMap(doc.id, doc.data()),
    ];
  }

  @override
  Future<void> enviar(Mensaje mensaje) =>
      _mensajes(mensaje.idEstudiante).doc(mensaje.id).set(mensaje.toMap());

  @override
  Future<void> marcarLeidos(
    String idEstudiante, {
    required bool porEstudiante,
  }) async {
    final pendientes = await _mensajes(idEstudiante)
        .where('deEstudiante', isEqualTo: !porEstudiante)
        .where('leido', isEqualTo: false)
        .get();
    if (pendientes.docs.isNotEmpty) {
      final lote = _db.batch();
      for (final doc in pendientes.docs) {
        lote.update(doc.reference, {'leido': true});
      }
      await lote.commit();
    }
  }

  @override
  String nuevoId() => _db.collection('chats').doc().id;
}
