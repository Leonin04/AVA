import 'package:flutter/foundation.dart';

import '../../../core/utilidades/controlador_carga.dart';
import '../../perfil/dominio/perfil_estudiante.dart';
import '../dominio/clave_acceso.dart';
import '../dominio/metodo_acceso.dart';
import '../dominio/pictograma_clave.dart';
import '../dominio/repositorio_autenticacion.dart';

/// Lógica del inicio de sesión accesible del estudiante (HU-09) con
/// contraseña, número (PIN) o pictogramas.
class LoginEstudianteControlador extends ChangeNotifier {
  LoginEstudianteControlador({
    required RepositorioAutenticacion repositorio,
    required this.estudiante,
  }) : _repositorio = repositorio;

  static const mensajeIncorrecto = 'No es correcto. Prueba otra vez.';

  final RepositorioAutenticacion _repositorio;
  final Estudiante estudiante;

  final List<PictogramaClave> _pictogramas = [];
  String _digitos = '';
  bool _comprobando = false;
  bool _comprobandoSilencioso = false;
  Future<bool>? _comprobacionEnCurso;
  String? _mensajeError;
  Estudiante? _perfil;

  bool get comprobando => _comprobando;
  String? get mensajeError => _mensajeError;
  List<PictogramaClave> get pictogramas => List.unmodifiable(_pictogramas);
  String get digitos => _digitos;

  /// Perfil completo del estudiante una vez que ha entrado.
  Estudiante? get perfil => _perfil;

  /// Número de huecos de la clave (0 si usa contraseña). Si no se sabe
  /// cuántos pictogramas tiene, se muestran los huecos que se van llenando
  /// hasta el máximo.
  int get longitudClave => switch (estudiante.metodoAcceso) {
    AccesoConPictogramas(:final longitudClave) =>
      longitudClave ??
          (_pictogramas.length + 1).clamp(
            AccesoConPictogramas.longitudMinima,
            AccesoConPictogramas.longitudMaxima,
          ),
    AccesoConPin() => AccesoConPin.longitud,
    AccesoConContrasena() => 0,
  };

  /// La longitud de la clave de pictogramas no se conoce: el estudiante
  /// tiene que pulsar «Entrar» al terminar.
  bool get necesitaConfirmar => switch (estudiante.metodoAcceso) {
    AccesoConPictogramas(:final longitudClave) => longitudClave == null,
    _ => false,
  };

  bool get puedeConfirmar =>
      !_comprobando &&
      _pictogramas.length >= AccesoConPictogramas.longitudMinima;

  Future<bool> comprobarContrasena(String contrasena) async {
    if (_comprobacionEnCurso case final enCurso?) {
      await enCurso;
      if (_perfil != null) return true;
    }
    if (contrasena.isEmpty) {
      _mensajeError = 'Escribe tu contraseña.';
      notifyListeners();
      return false;
    }
    return _comprobar(ClaveContrasena(contrasena));
  }

  /// Comprueba la contraseña en silencio mientras el alumno escribe: si es
  /// correcta entra sin pulsar «Entrar»; si aún no coincide, no borra el
  /// campo ni muestra error.
  Future<bool> intentarContrasena(String contrasena) async {
    if (contrasena.length < 4 || _comprobando || _comprobandoSilencioso) {
      return false;
    }
    return _comprobar(
      ClaveContrasena(contrasena),
      silencioso: true,
      bloquearUi: false,
    );
  }

  /// Añade un pictograma. Si se sabe cuántos tiene la clave, al rellenar el
  /// último hueco se comprueba automáticamente; si no es correcta, los
  /// huecos se vacían. Si no se conoce la longitud, prueba en silencio a
  /// partir del mínimo y entra automáticamente en cuanto coincide.
  ///
  /// Devuelve `true` solo cuando la clave completa es correcta.
  Future<bool> anadirPictograma(PictogramaClave pictograma) async {
    final maximo = necesitaConfirmar
        ? AccesoConPictogramas.longitudMaxima
        : longitudClave;
    if (_comprobando || _pictogramas.length >= maximo) return false;

    _pictogramas.add(pictograma);
    _mensajeError = null;
    notifyListeners();

    if (!necesitaConfirmar) {
      if (_pictogramas.length < longitudClave) return false;
      return confirmarPictogramas();
    }
    if (_pictogramas.length < AccesoConPictogramas.longitudMinima) {
      return false;
    }
    if (_pictogramas.length == AccesoConPictogramas.longitudMaxima) {
      return confirmarPictogramas();
    }
    return _comprobar(
      ClavePictogramas(List.of(_pictogramas)),
      silencioso: true,
    );
  }

  /// Comprueba los pictogramas pulsados.
  Future<bool> confirmarPictogramas() async {
    final correcto = await _comprobar(ClavePictogramas(List.of(_pictogramas)));
    if (!correcto) {
      _pictogramas.clear();
      notifyListeners();
    }
    return correcto;
  }

  /// Igual que [anadirPictograma], para el teclado numérico.
  Future<bool> anadirDigito(int digito) async {
    if (_comprobando || _digitos.length >= longitudClave) return false;

    _digitos += '$digito';
    _mensajeError = null;
    notifyListeners();

    if (_digitos.length < longitudClave) return false;
    final correcto = await _comprobar(ClavePin(_digitos));
    if (!correcto) {
      _digitos = '';
      notifyListeners();
    }
    return correcto;
  }

  /// Borra el último pictograma o número.
  void borrarUltimo() {
    if (_comprobando) return;
    if (_pictogramas.isNotEmpty) _pictogramas.removeLast();
    if (_digitos.isNotEmpty) {
      _digitos = _digitos.substring(0, _digitos.length - 1);
    }
    notifyListeners();
  }

  Future<bool> _comprobar(
    ClaveAcceso clave, {
    bool silencioso = false,
    bool bloquearUi = true,
  }) async {
    if (_comprobando || _comprobandoSilencioso) return false;

    if (bloquearUi) {
      _comprobando = true;
      _mensajeError = null;
      notifyListeners();
    } else {
      _comprobandoSilencioso = true;
    }

    Future<bool> ejecutar() async {
      try {
        _perfil = await _repositorio.entrarEstudiante(
          estudiante: estudiante,
          clave: clave,
        );
        if (_perfil == null && !silencioso) {
          _mensajeError = mensajeIncorrecto;
        }
        return _perfil != null;
      } on ErrorConMensaje catch (error) {
        if (!silencioso) _mensajeError = error.mensaje;
        return false;
      } on Exception {
        if (!silencioso) {
          _mensajeError = 'No se ha podido comprobar. Prueba otra vez.';
        }
        return false;
      } finally {
        _comprobando = false;
        _comprobandoSilencioso = false;
        _comprobacionEnCurso = null;
        if (bloquearUi || _perfil != null) notifyListeners();
      }
    }

    final intento = ejecutar();
    _comprobacionEnCurso = intento;
    return await intento;
  }
}
