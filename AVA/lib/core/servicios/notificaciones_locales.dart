import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;

import 'servicio_notificaciones.dart';

/// Notificaciones del dispositivo en Android e iOS (RF-25, RNF-07, T-130).
///
/// Los avisos se programan en el sistema, así que suenan aunque la
/// aplicación esté en segundo plano o cerrada, y siguen tras reiniciar la
/// tableta.
class NotificacionesLocales implements ServicioNotificaciones {
  NotificacionesLocales({FlutterLocalNotificationsPlugin? plugin})
    : _plugin = plugin ?? FlutterLocalNotificationsPlugin();

  final FlutterLocalNotificationsPlugin _plugin;
  bool _exactos = false;
  bool _iniciado = false;

  /// Canal de Android de los avisos de AVA. El servidor usa el mismo para
  /// los avisos push.
  static const canal = AndroidNotificationChannel(
    'avisos',
    'Avisos de AVA',
    description: 'Avisos antes de cada tarea y avisos para el profesorado',
    importance: Importance.high,
  );

  static const _detalles = NotificationDetails(
    android: AndroidNotificationDetails(
      'avisos',
      'Avisos de AVA',
      channelDescription:
          'Avisos antes de cada tarea y avisos para el profesorado',
      importance: Importance.high,
      priority: Priority.high,
      category: AndroidNotificationCategory.reminder,
      styleInformation: BigTextStyleInformation(''),
    ),
    iOS: DarwinNotificationDetails(),
  );

  @override
  Future<void> iniciar() async {
    if (!_iniciado) {
      await _plugin.initialize(
        settings: const InitializationSettings(
          android: AndroidInitializationSettings('@drawable/ic_notificacion'),
          iOS: DarwinInitializationSettings(),
        ),
      );
      final android = _plugin
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >();
      if (android != null) {
        await android.createNotificationChannel(canal);
        await android.requestNotificationsPermission();
        _exactos = await android.canScheduleExactNotifications() ?? false;
      }
      _iniciado = true;
    }
  }

  @override
  Future<void> programar(List<AvisoProgramado> avisos) async {
    await iniciar();
    await _plugin.cancelAllPendingNotifications();
    for (final aviso in avisos) {
      await _plugin.zonedSchedule(
        id: aviso.id,
        title: aviso.titulo,
        body: aviso.cuerpo,
        // El momento exacto no depende de la zona horaria: se pasa en UTC.
        scheduledDate: tz.TZDateTime.from(aviso.momento.toUtc(), tz.UTC),
        notificationDetails: _detalles,
        // Sin permiso de alarmas exactas, Android puede retrasarlo unos
        // minutos para ahorrar batería.
        androidScheduleMode: _exactos
            ? AndroidScheduleMode.exactAllowWhileIdle
            : AndroidScheduleMode.inexactAllowWhileIdle,
      );
    }
  }

  @override
  Future<void> cancelarTodos() async {
    await iniciar();
    await _plugin.cancelAllPendingNotifications();
  }

  @override
  Future<void> mostrar({required String titulo, required String cuerpo}) async {
    await iniciar();
    await _plugin.show(
      id: DateTime.now().millisecondsSinceEpoch & 0x7fffffff,
      title: titulo,
      body: cuerpo,
      notificationDetails: _detalles,
    );
  }
}

/// Hay notificaciones del dispositivo en Android e iOS; en la web no se
/// pueden programar avisos con la aplicación cerrada.
bool get hayNotificacionesDelDispositivo =>
    !kIsWeb &&
    (defaultTargetPlatform == TargetPlatform.android ||
        defaultTargetPlatform == TargetPlatform.iOS);
