import '../../../core/utilidades/controlador_carga.dart';
import '../../aulas/dominio/ficha_aula.dart';
import '../../aulas/dominio/repositorio_aulas.dart';
import '../../perfil/dominio/perfil_estudiante.dart';
import '../../perfil/dominio/repositorio_estudiantes.dart';
import '../dominio/clave_acceso.dart';
import '../dominio/cuenta.dart';
import '../dominio/pictograma_clave.dart';
import '../dominio/repositorio_autenticacion.dart';
import '../dominio/repositorio_cuentas.dart';
import '../dominio/rol.dart';

/// Creación y edición de cuentas y roles (HU-01 a HU-03).
class GestionCuentasControlador extends ControladorCarga<List<Cuenta>> {
  GestionCuentasControlador({
    required RepositorioCuentas cuentas,
    required RepositorioAutenticacion autenticacion,
    required RepositorioEstudiantes estudiantes,
    required RepositorioAulas aulas,
  }) : _cuentas = cuentas,
       _autenticacion = autenticacion,
       _estudiantes = estudiantes,
       _aulas = aulas;

  static final _formatoUsuario = RegExp(r'^[a-z0-9._-]{3,}$');
  static final _formatoEmail = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
  // Firebase Authentication exige al menos 6 caracteres.
  static const longitudMinimaContrasena = 6;

  final RepositorioCuentas _cuentas;
  final RepositorioAutenticacion _autenticacion;
  final RepositorioEstudiantes _estudiantes;
  final RepositorioAulas _aulas;

  @override
  Future<List<Cuenta>> obtenerDatos() => _cuentas.listar();

  @override
  String get mensajeErrorCarga => 'No se han podido cargar las cuentas.';

  Future<List<Aula>> aulas() => _aulas.obtenerAulas();

  Future<Estudiante?> obtenerEstudiante(String id) => _estudiantes.obtener(id);

  String? validarUsuario(String? valor) {
    final usuario = valor?.trim() ?? '';
    if (usuario.isEmpty) return 'Escribe un nombre de usuario.';
    if (!_formatoUsuario.hasMatch(usuario)) {
      return 'Usa al menos 3 letras minúsculas o números, sin espacios.';
    }
    return null;
  }

  String? validarNombre(String? valor) =>
      (valor == null || valor.trim().isEmpty) ? 'Escribe el nombre.' : null;

  String? validarEmail(String? valor, {required Rol rol}) {
    final email = valor?.trim() ?? '';
    if (email.isEmpty) {
      return rol == Rol.estudiante
          ? null
          : 'Escribe un correo para poder recuperar la contraseña.';
    }
    return _formatoEmail.hasMatch(email) ? null : 'Escribe un correo válido.';
  }

  String? validarContrasena(String? valor, {required bool obligatoria}) {
    final contrasena = valor ?? '';
    if (contrasena.isEmpty) {
      return obligatoria ? 'Escribe una contraseña.' : null;
    }
    return contrasena.length < longitudMinimaContrasena
        ? 'Usa al menos $longitudMinimaContrasena caracteres.'
        : null;
  }

  /// Crea una cuenta con su clave. Si es de estudiante se crea también su
  /// perfil en [idAula]. Devuelve un mensaje de error o `null` si todo va
  /// bien.
  Future<String?> crear({
    required Cuenta cuenta,
    required ClaveAcceso clave,
    String? idAula,
    Map<PictogramaClave, PictogramaPersonalizado> pictogramasAcceso = const {},
  }) async {
    try {
      await _cuentas.crear(
        cuenta,
        clave,
        idAula: idAula,
        pictogramasAcceso: pictogramasAcceso,
      );
    } on CuentaDuplicada catch (error) {
      return error.toString();
    } on ErrorConMensaje catch (error) {
      return error.mensaje;
    }
    await cargar();
    return null;
  }

  /// Activa o desactiva [cuenta] (HU-13). La administración no puede
  /// desactivar su propia cuenta ([idCuentaActual]), para no quedarse sin
  /// acceso. Devuelve un mensaje de error o `null`.
  Future<String?> cambiarActivacion(
    Cuenta cuenta, {
    required bool activa,
    required String idCuentaActual,
  }) async {
    String? error;
    if (!activa && cuenta.id == idCuentaActual) {
      error = 'No puedes desactivar tu propia cuenta.';
    } else {
      try {
        await _cuentas.cambiarActivacion(cuenta, activa: activa);
        await cargar();
      } on ErrorConMensaje catch (e) {
        error = e.mensaje;
      } on Exception {
        error = 'No se ha podido cambiar la cuenta. Prueba otra vez.';
      }
    }
    return error;
  }

  /// Actualiza nombre, rol y correo. Si [nuevaClave] no es `null`, cambia
  /// también la clave. Si [pictogramasAcceso] no es `null`, actualiza los
  /// pictogramas de inicio de sesión del estudiante. Devuelve un mensaje de
  /// error o `null`.
  Future<String?> actualizar(
    Cuenta cuenta, {
    ClaveAcceso? nuevaClave,
    Map<PictogramaClave, PictogramaPersonalizado>? pictogramasAcceso,
  }) async {
    try {
      await _cuentas.actualizar(cuenta);
      if (nuevaClave != null) {
        await _autenticacion.guardarClave(cuenta.id, nuevaClave);
      }
      if (cuenta.rol == Rol.estudiante) {
        final perfil = await _estudiantes.obtener(cuenta.id);
        if (perfil != null) {
          await _estudiantes.guardar(
            perfil.copyWith(
              nombre: cuenta.nombre,
              metodoAcceso: nuevaClave?.metodo,
              pictogramasAcceso: pictogramasAcceso,
            ),
          );
        }
      }
    } on ErrorConMensaje catch (error) {
      return error.mensaje;
    }
    await cargar();
    return null;
  }
}
