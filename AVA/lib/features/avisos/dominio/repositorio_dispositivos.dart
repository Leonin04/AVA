import 'package:cloud_firestore/cloud_firestore.dart';

/// Dispositivos en los que cada cuenta del personal recibe avisos push
/// (RF-35, RF-38) y registro de esos avisos (RI06). El servidor lee los
/// dispositivos para saber a dónde enviarlos y guarda cada aviso como
/// «enviada»; la app lo marca como «leida».
abstract interface class RepositorioDispositivos {
  /// Apunta que la cuenta [idCuenta] recibe avisos en el dispositivo
  /// [token].
  Future<void> registrar(String idCuenta, String token);

  /// Deja de enviar avisos de [idCuenta] a [token] (al cerrar sesión).
  Future<void> quitar(String idCuenta, String token);

  /// Marca como leído el aviso [idNotificacion] de [idCuenta] (RI06).
  Future<void> marcarLeida(String idCuenta, String idNotificacion);
}

/// Dispositivos en memoria: modo sin conexión y pruebas.
class RepositorioDispositivosEnMemoria implements RepositorioDispositivos {
  /// Dispositivos registrados por cuenta.
  final Map<String, Set<String>> registrados = {};

  @override
  Future<void> registrar(String idCuenta, String token) async =>
      registrados.putIfAbsent(idCuenta, () => {}).add(token);

  @override
  Future<void> quitar(String idCuenta, String token) async =>
      registrados[idCuenta]?.remove(token);

  /// Avisos leídos por cuenta.
  final Map<String, Set<String>> leidas = {};

  @override
  Future<void> marcarLeida(String idCuenta, String idNotificacion) async =>
      leidas.putIfAbsent(idCuenta, () => {}).add(idNotificacion);
}

/// Dispositivos en Firestore: `usuarios/{uid}/dispositivos/{token}`. Cada
/// cuenta solo puede escribir los suyos.
class RepositorioDispositivosFirebase implements RepositorioDispositivos {
  RepositorioDispositivosFirebase({FirebaseFirestore? firestore})
    : _db = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _db;

  DocumentReference<Map<String, dynamic>> _doc(String id, String token) =>
      _db.collection('usuarios').doc(id).collection('dispositivos').doc(token);

  @override
  Future<void> registrar(String idCuenta, String token) => _doc(
    idCuenta,
    token,
  ).set({'token': token, 'actualizadoEn': FieldValue.serverTimestamp()});

  @override
  Future<void> quitar(String idCuenta, String token) =>
      _doc(idCuenta, token).delete();

  @override
  Future<void> marcarLeida(String idCuenta, String idNotificacion) => _db
      .collection('usuarios')
      .doc(idCuenta)
      .collection('notificaciones')
      .doc(idNotificacion)
      .update({'estado': 'leida', 'leidaEn': FieldValue.serverTimestamp()});
}
