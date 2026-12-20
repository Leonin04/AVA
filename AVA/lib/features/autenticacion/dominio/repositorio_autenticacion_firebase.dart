import 'package:cloud_functions/cloud_functions.dart';

import '../../../core/servicios/autenticacion.dart';
import '../../../core/utilidades/controlador_carga.dart';
import '../../perfil/dominio/conversion_firestore.dart';
import '../../perfil/dominio/perfil_estudiante.dart';
import '../../perfil/dominio/repositorio_estudiantes.dart';
import 'acceso.dart';
import 'clave_acceso.dart';
import 'cuenta.dart';
import 'repositorio_autenticacion.dart';
import 'rol.dart';
import 'usuario.dart' as bd;

/// Inicio de sesión con Firebase Authentication, a través del servicio
/// `Autenticacion`.
class RepositorioAutenticacionFirebase implements RepositorioAutenticacion {
  RepositorioAutenticacionFirebase({
    required RepositorioEstudiantes estudiantes,
    Autenticacion? autenticacion,
    FirebaseFunctions? funciones,
  }) : _estudiantes = estudiantes,
       _auth = autenticacion ?? Autenticacion(),
       _funciones = funciones ?? FirebaseFunctions.instance;

  final RepositorioEstudiantes _estudiantes;
  final Autenticacion _auth;
  final FirebaseFunctions _funciones;

  /// Cuenta de la interfaz a partir de un admin o tutor de la base de datos.
  static Cuenta cuentaDesde(bd.Usuario usuario) => Cuenta(
    id: usuario.id,
    nombre: usuario.nombre,
    rol: usuario.esAdmin ? Rol.administrador : Rol.tutor,
    email: usuario.email,
    esFamiliar: usuario.tipoTutor == bd.TipoTutor.familiar,
    activa: usuario.activa,
    desactivadaEn: usuario.desactivadaEn,
  );

  /// Lo que hay que pasar a `Autenticacion` según el tipo de clave.
  static Object entradaDe(ClaveAcceso clave) => switch (clave) {
    ClavePin(:final digitos) => digitos,
    ClavePictogramas(:final secuencia) => [for (final p in secuencia) p.name],
    ClaveContrasena(:final texto) => texto,
  };

  @override
  Future<void> prepararDispositivo() => _auth.prepararTableta();

  @override
  Future<Cuenta?> iniciarSesionGestion({
    required String usuario,
    required String contrasena,
  }) async {
    try {
      final sesion = await _auth.entrarPersonal(usuario, contrasena);
      final cuenta = sesion.usuario;
      return cuenta == null ? null : cuentaDesde(cuenta);
    } on ErrorAcceso catch (error) {
      throw ErrorConMensaje(error.mensaje);
    }
  }

  @override
  Future<Estudiante?> entrarEstudiante({
    required Estudiante estudiante,
    required ClaveAcceso clave,
  }) async {
    final acceso = Acceso(
      id: estudiante.id,
      nombre: estudiante.nombre,
      usuario: estudiante.usuario,
      aulaId: estudiante.idAula,
      fotoUrl: estudiante.avatar?.url ?? '',
      metodoLogin: ConversionFirestore.metodoA(estudiante.metodoAcceso),
    );
    try {
      final sesion = await _auth.entrarEstudiante(acceso, entradaDe(clave));
      final id = sesion.estudiante?.id;
      return id == null ? null : _estudiantes.obtener(id);
    } on ErrorAcceso catch (error) {
      if (error.mensaje.startsWith('Clave incorrecta')) return null;
      throw ErrorConMensaje(error.mensaje);
    }
  }

  @override
  Future<void> guardarClave(String idCuenta, ClaveAcceso clave) async {
    // Firebase solo deja cambiar la contraseña de otra cuenta desde un
    // servidor con el Admin SDK (HU-34, T-144). La función comprueba que
    // quien la llama es la administración o un profesor del alumno; la
    // clave no se guarda en Firestore ni en ningún registro (T-145).
    try {
      await _funciones.httpsCallable(funcionCambiarClave).call<void>({
        'idEstudiante': idCuenta,
        'contrasena': Autenticacion.claveDe(
          ConversionFirestore.metodoA(clave.metodo),
          entradaDe(clave),
        ),
      });
    } on FirebaseFunctionsException catch (error) {
      throw ErrorConMensaje(mensajeCambioClave(error.code));
    }
  }

  /// Nombre de la función de Cloud Functions que cambia la clave.
  static const funcionCambiarClave = 'cambiarClaveAlumno';

  /// Mensaje claro para cada error del servidor al cambiar la clave.
  static String mensajeCambioClave(String codigo) => switch (codigo) {
    'permission-denied' || 'unauthenticated' =>
      'Solo la administración o su profesor pueden cambiar la clave.',
    'invalid-argument' => 'La clave nueva no es válida.',
    'not-found' => 'No se ha encontrado al alumno.',
    'unavailable' || 'deadline-exceeded' => 'No hay conexión. Prueba otra vez.',
    _ =>
      'No se ha podido cambiar la clave. Comprueba que el servicio de '
          'claves está activado.',
  };

  @override
  Future<void> solicitarRecuperacion(String email) async {
    try {
      await _auth.recuperarContrasena(email);
    } on ErrorAcceso {
      // Por seguridad no se dice si el correo existe o no.
    }
  }

  @override
  Future<void> cerrarSesion() async {
    await _auth.salir();
    await _auth.prepararTableta();
  }
}
