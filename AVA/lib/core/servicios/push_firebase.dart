import 'dart:async';

import 'package:firebase_messaging/firebase_messaging.dart';

import 'servicio_push.dart';

/// Push con Firebase Cloud Messaging en Android e iOS (RF-35, RF-38).
///
/// Con la aplicación cerrada, el sistema muestra el aviso solo. Con la
/// aplicación abierta llega por [enPrimerPlano] y AVA lo muestra como
/// notificación del dispositivo.
class PushFirebase implements ServicioPush {
  PushFirebase({FirebaseMessaging? messaging})
    : _messaging = messaging ?? FirebaseMessaging.instance;

  final FirebaseMessaging _messaging;

  @override
  Future<String?> registrar() async {
    final permiso = await _messaging.requestPermission();
    final permitido =
        permiso.authorizationStatus == AuthorizationStatus.authorized ||
        permiso.authorizationStatus == AuthorizationStatus.provisional;
    // register() solo funciona con el registro por FID activado en el
    // proyecto; mientras no lo esté, getToken() sigue siendo la vía válida.
    // ignore: deprecated_member_use
    return permitido ? _messaging.getToken() : null;
  }

  @override
  Stream<MensajePush> get enPrimerPlano => FirebaseMessaging.onMessage
      .where((m) => m.notification != null)
      .map(_convertir);

  @override
  Stream<MensajePush> get abiertos {
    final controlador = StreamController<MensajePush>();
    // El aviso que abrió la app estando cerrada y los que se tocan después.
    unawaited(
      _messaging.getInitialMessage().then((m) {
        if (m != null) controlador.add(_convertir(m));
      }),
    );
    controlador.addStream(FirebaseMessaging.onMessageOpenedApp.map(_convertir));
    return controlador.stream;
  }

  static MensajePush _convertir(RemoteMessage m) => (
    titulo: m.notification?.title ?? 'AVA',
    cuerpo: m.notification?.body ?? '',
    idNotificacion: m.data['idNotificacion'] as String?,
  );
}
