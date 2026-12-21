import 'dart:async';

import 'package:flutter/foundation.dart';

import '../../../core/servicios/servicio_notificaciones.dart';
import '../../../core/servicios/servicio_push.dart';
import '../../autenticacion/logica/sesion_controlador.dart';
import '../dominio/repositorio_dispositivos.dart';

/// Avisos push del personal (RF-35, RF-38): cuando un tutor o la
/// administración entra, su dispositivo se apunta para recibir los avisos
/// que envía el servidor (tareas sin empezar o sin terminar a tiempo y
/// mensajes del chat). Al salir, se quita. Con la app abierta, los avisos
/// se muestran como notificación del dispositivo.
class AvisosPersonalControlador extends ChangeNotifier {
  AvisosPersonalControlador({
    required SesionControlador sesion,
    required ServicioPush push,
    required ServicioNotificaciones notificaciones,
    required RepositorioDispositivos dispositivos,
  }) : _sesion = sesion,
       _push = push,
       _notificaciones = notificaciones,
       _dispositivos = dispositivos {
    _suscripciones = [
      _push.enPrimerPlano.listen((m) {
        unawaited(_mostrar(m.titulo, m.cuerpo));
        unawaited(_marcarLeida(m));
      }),
      _push.abiertos.listen((m) => unawaited(_marcarLeida(m))),
    ];
    _sesion.addListener(_alCambiarSesion);
    _alCambiarSesion();
  }

  final SesionControlador _sesion;
  final ServicioPush _push;
  final ServicioNotificaciones _notificaciones;
  final RepositorioDispositivos _dispositivos;
  late final List<StreamSubscription<MensajePush>> _suscripciones;

  String? _idCuenta;
  String? _token;

  /// Dispositivo apuntado ahora, o `null`.
  String? get token => _token;

  Future<void> _mostrar(String titulo, String cuerpo) async {
    try {
      await _notificaciones.mostrar(titulo: titulo, cuerpo: cuerpo);
    } on Exception {
      // Si no se puede mostrar, el aviso sigue en «Seguimiento».
    }
  }

  /// RI06: el aviso que ve el tutor (con la app abierta o al tocarlo) queda
  /// como leído.
  /// Si aún no ha entrado nadie (la app se abrió tocando el aviso), se marca
  /// al entrar.
  Future<void> _marcarLeida(MensajePush m) async {
    final id = m.idNotificacion;
    if (id != null) {
      _pendientesDeLeer.add(id);
      await _marcarPendientes();
    }
  }

  final Set<String> _pendientesDeLeer = {};

  Future<void> _marcarPendientes() async {
    final cuenta = _sesion.cuenta;
    if (cuenta != null && cuenta.esGestion) {
      final ids = _pendientesDeLeer.toList();
      _pendientesDeLeer.clear();
      for (final id in ids) {
        try {
          await _dispositivos.marcarLeida(cuenta.id, id);
        } on Exception {
          // Sin conexión o aviso de otra cuenta: sigue como «enviada».
        }
      }
    }
  }

  void _alCambiarSesion() {
    final cuenta = _sesion.cuenta;
    final id = (cuenta?.esGestion ?? false) ? cuenta!.id : null;
    if (id != _idCuenta) {
      final anterior = _idCuenta;
      final tokenAnterior = _token;
      _idCuenta = id;
      _token = null;
      unawaited(_cambiar(anterior, tokenAnterior, id));
    }
  }

  Future<void> _cambiar(String? anterior, String? token, String? nueva) async {
    try {
      if (anterior != null && token != null) {
        await _dispositivos.quitar(anterior, token);
      }
      if (nueva != null) {
        await _marcarPendientes();
        final nuevo = await _push.registrar();
        if (nuevo != null && nueva == _idCuenta) {
          await _dispositivos.registrar(nueva, nuevo);
          _token = nuevo;
          notifyListeners();
        }
      }
    } on Exception {
      // Sin conexión o sin permiso: los avisos siguen en «Seguimiento».
    }
  }

  @override
  void dispose() {
    for (final s in _suscripciones) {
      unawaited(s.cancel());
    }
    _sesion.removeListener(_alCambiarSesion);
    super.dispose();
  }
}
