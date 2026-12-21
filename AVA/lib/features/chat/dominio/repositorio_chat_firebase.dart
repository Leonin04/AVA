import 'package:cloud_firestore/cloud_firestore.dart';

import 'mensaje.dart';
import 'repositorio_chat.dart';

/// Mensajes del chat en Cloud Firestore: `chats/{estudianteId}/mensajes/{id}`
/// (HU-30). Las reglas solo dejan leerlos y escribirlos al propio alumno,
/// a sus tutores y a la administración (T-149).
///
/// Cada mensaje guarda también `momento`, la hora del servidor al recibirlo.
/// Es la que ordena la conversación: la hora de cada tableta o navegador
/// puede ir adelantada o atrasada y desordenaría los mensajes.
class RepositorioChatFirebase implements RepositorioChat {
  RepositorioChatFirebase({FirebaseFirestore? firestore})
    : _db = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _db;

  CollectionReference<Map<String, dynamic>> _mensajes(String idEstudiante) =>
      _db.collection('chats').doc(idEstudiante).collection('mensajes');

  /// Mensaje con la hora del servidor. Mientras el mensaje propio aún no ha
  /// llegado al servidor, `momento` está vacío y se usa la hora del
  /// dispositivo, para que salga ya, al final; al confirmarse, se corrige.
  static Mensaje _deDocumento(DocumentSnapshot<Map<String, dynamic>> doc) {
    final datos = doc.data()!;
    final mensaje = Mensaje.fromMap(doc.id, datos);
    final momento = datos['momento'];
    return momento is Timestamp
        ? Mensaje(
            id: mensaje.id,
            idEstudiante: mensaje.idEstudiante,
            idAutor: mensaje.idAutor,
            nombreAutor: mensaje.nombreAutor,
            deEstudiante: mensaje.deEstudiante,
            texto: mensaje.texto,
            pictograma: mensaje.pictograma,
            enviadoEn: momento.toDate(),
            leido: mensaje.leido,
          )
        : mensaje;
  }

  // Sin orderBy: Firestore dejaría fuera los mensajes antiguos que no
  // tienen `momento`. Se ordenan aquí con [enOrden].
  @override
  Future<List<Mensaje>> mensajes(String idEstudiante) async {
    final resultado = await _mensajes(idEstudiante).get();
    return enOrden(resultado.docs.map(_deDocumento));
  }

  @override
  Stream<List<Mensaje>> escuchar(String idEstudiante) => _mensajes(
    idEstudiante,
  ).snapshots().map((s) => enOrden(s.docs.map(_deDocumento)));

  @override
  Future<void> enviar(Mensaje mensaje) => _mensajes(mensaje.idEstudiante)
      .doc(mensaje.id)
      .set({...mensaje.toMap(), 'momento': FieldValue.serverTimestamp()});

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
