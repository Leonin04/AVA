import 'package:flutter/material.dart';

import '../app/aplicacion_ava.dart';
import '../core/servicios/notificaciones_locales.dart';

/// SOLO DESARROLLO: la app con los datos simulados de
/// `app/datos_iniciales.dart`, sin Firebase. Sirve para enseñarla o probarla
/// sin conexión:
///
/// `flutter run -t lib/dev/main_sin_conexion.dart`
// En Android e iOS los avisos previos también se programan en el dispositivo.
void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    AplicacionAva(
      notificaciones: hayNotificacionesDelDispositivo
          ? NotificacionesLocales()
          : null,
    ),
  );
}
