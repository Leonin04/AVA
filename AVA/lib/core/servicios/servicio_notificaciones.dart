/// Aviso que el dispositivo muestra a su hora, aunque la aplicación esté en
/// segundo plano o cerrada (RNF-07, T-130).
class AvisoProgramado {
  const AvisoProgramado({
    required this.id,
    required this.momento,
    required this.titulo,
    required this.cuerpo,
  });

  /// Identificador numérico del aviso en el dispositivo.
  final int id;
  final DateTime momento;
  final String titulo;
  final String cuerpo;
}

/// Notificaciones del dispositivo (RF-25, RNF-07).
///
/// Implementaciones: `NotificacionesLocales` (Android e iOS) y
/// [NotificacionesEnMemoria] (web, donde no hay avisos con la app cerrada,
/// y pruebas automáticas).
abstract interface class ServicioNotificaciones {
  /// Prepara el servicio y pide permiso para mostrar avisos.
  Future<void> iniciar();

  /// Sustituye los avisos programados por [avisos].
  Future<void> programar(List<AvisoProgramado> avisos);

  /// Quita todos los avisos programados (por ejemplo, al cerrar sesión).
  Future<void> cancelarTodos();

  /// Muestra un aviso ahora (por ejemplo, un mensaje que llega con la app
  /// abierta).
  Future<void> mostrar({required String titulo, required String cuerpo});
}

/// Notificaciones que solo se guardan en memoria: en la web y en las
/// pruebas. Permite comprobar qué se habría programado.
class NotificacionesEnMemoria implements ServicioNotificaciones {
  /// Avisos programados ahora mismo.
  final List<AvisoProgramado> programados = [];

  /// Avisos mostrados al momento.
  final List<({String titulo, String cuerpo})> mostrados = [];

  @override
  Future<void> iniciar() async {}

  @override
  Future<void> programar(List<AvisoProgramado> avisos) async {
    programados
      ..clear()
      ..addAll(avisos);
  }

  @override
  Future<void> cancelarTodos() async => programados.clear();

  @override
  Future<void> mostrar({
    required String titulo,
    required String cuerpo,
  }) async => mostrados.add((titulo: titulo, cuerpo: cuerpo));
}
