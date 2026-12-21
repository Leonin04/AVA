/// Aviso push recibido. [idNotificacion] es su registro en el servidor
/// (RI06), para marcarlo como leído.
typedef MensajePush = ({String titulo, String cuerpo, String? idNotificacion});

/// Notificaciones push de Firebase Cloud Messaging (RF-35, RF-38). Las
/// envía el servidor a los dispositivos del profesorado; con la app cerrada
/// las muestra el sistema y, con la app abierta, llegan por
/// [enPrimerPlano].
///
/// Implementaciones: `PushFirebase` (Android e iOS con Firebase) y
/// [PushDesactivado] (web, modo sin conexión y pruebas).
abstract interface class ServicioPush {
  /// Pide permiso y devuelve el identificador del dispositivo para enviarle
  /// avisos, o `null` si no se puede.
  Future<String?> registrar();

  /// Avisos que llegan con la aplicación abierta.
  Stream<MensajePush> get enPrimerPlano;

  /// Avisos que el usuario ha tocado para abrir la aplicación.
  Stream<MensajePush> get abiertos;
}

/// Sin push: la web, el modo sin conexión y las pruebas.
class PushDesactivado implements ServicioPush {
  const PushDesactivado();

  @override
  Future<String?> registrar() async => null;

  @override
  Stream<MensajePush> get enPrimerPlano => const Stream.empty();

  @override
  Stream<MensajePush> get abiertos => const Stream.empty();
}
