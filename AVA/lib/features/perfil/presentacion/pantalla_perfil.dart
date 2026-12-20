import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/constantes/dimensiones.dart';
import '../../../core/constantes/pictogramas.dart';
import '../../../core/tema/ajustes_interfaz.dart';
import '../../../core/utilidades/controlador_carga.dart';
import '../../../core/widgets/avatar_usuario.dart';
import '../../../core/widgets/boton_accesible.dart';
import '../../../core/widgets/cuadricula_ajustada.dart';
import '../../../core/widgets/mensaje_informativo.dart';
import '../../../core/widgets/pantalla_estudiante.dart';
import '../../autenticacion/logica/sesion_controlador.dart';
import '../dominio/perfil_estudiante.dart';
import '../dominio/preferencias_accesibilidad.dart';
import '../logica/preferencias_controlador.dart';
import 'opciones_preferencias.dart';

/// Perfil del estudiante (HU-15): su foto, su nombre y un botón de color
/// por apartado (tamaño de letra, color de la app, dibujos y palabras y
/// voz). Cada apartado abre un submenú con sus opciones. Solo puede
/// cambiarlas si su tutor se lo permite; el alto contraste y evitar toques
/// dobles los elige siempre el tutor.
class PantallaPerfil extends StatelessWidget {
  const PantallaPerfil({super.key, required this.estudiante});

  final Estudiante estudiante;

  /// Lo elegido en un apartado, para verlo sin tener que abrirlo.
  static String? _resumen(
    GrupoPreferencias grupo,
    PreferenciasAccesibilidad preferencias,
  ) => switch (grupo) {
    GrupoPreferencias.letra => preferencias.tamanoTexto.nombre,
    GrupoPreferencias.colores => preferencias.color.nombre,
    GrupoPreferencias.ver ||
    GrupoPreferencias.voz ||
    GrupoPreferencias.soloTutor => null,
  };

  void _abrir(BuildContext context, GrupoPreferencias grupo) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) =>
            PantallaOpcionesPerfil(estudiante: estudiante, grupo: grupo),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final preferencias = context.watch<PreferenciasControlador>().preferencias;

    return PantallaEstudiante(
      titulo: 'Mi perfil',
      pictograma: Pictogramas.perfil,
      icono: Icons.person_rounded,
      color: estudiante.color,
      textoVoz: estudiante.puedeModificarPreferencias
          ? 'Mi perfil. Elige qué quieres cambiar.'
          : 'Mi perfil. Tu profesor elige cómo ves la agenda.',
      cuerpo: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 220,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Column(
                children: [
                  AvatarUsuario(
                    nombre: estudiante.nombre,
                    imagen: estudiante.avatar,
                    color: estudiante.color,
                    tamano: Dimensiones.avatarGrande,
                  ),
                  const SizedBox(height: Dimensiones.espaciadoPequeno),
                  Text(
                    estudiante.nombre,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: Dimensiones.espaciado),
          Expanded(
            child: estudiante.puedeModificarPreferencias
                ? CuadriculaAjustada<GrupoPreferencias>(
                    elementos: GrupoPreferencias.delEstudiante,
                    maxColumnas: 2,
                    anchoMinimoCelda: 220,
                    altoMinimoCelda: 150,
                    textosDe: (grupo) => (
                      etiqueta: null,
                      texto: grupo.nombre,
                      secundario: _resumen(grupo, preferencias),
                    ),
                    constructor: (context, grupo) => BotonAccesible(
                      texto: grupo.nombre,
                      textoSecundario: _resumen(grupo, preferencias),
                      tamanoTexto: CuadriculaAjustada.letraDe(context),
                      pictograma: grupo.pictograma,
                      icono: grupo.icono,
                      color: grupo.color,
                      alPulsar: () => _abrir(context, grupo),
                    ),
                  )
                : const MensajeInformativo(
                    icono: Icons.school_rounded,
                    pictograma: Pictogramas.maestro,
                    texto: 'Tu profesor elige cómo ves la agenda.',
                  ),
          ),
        ],
      ),
    );
  }
}

/// Submenú de un apartado del perfil: sus opciones, cada una con su color.
/// Los cambios se ven y se guardan al momento.
class PantallaOpcionesPerfil extends StatelessWidget {
  const PantallaOpcionesPerfil({
    super.key,
    required this.estudiante,
    required this.grupo,
  });

  final Estudiante estudiante;
  final GrupoPreferencias grupo;

  /// Estado de la opción («Sí», «No», «Elegido») o `null` si no tiene, para
  /// no reservar una línea vacía.
  static String? _estado(
    OpcionPreferencia opcion,
    PreferenciasAccesibilidad preferencias,
  ) {
    final estado = opcion.estado(preferencias);
    return estado.isEmpty ? null : estado;
  }

  Future<void> _aplicar(BuildContext context, OpcionPreferencia opcion) async {
    final preferencias = context.read<PreferenciasControlador>();
    final sesion = context.read<SesionControlador>();
    final ajustes = AjustesInterfaz.of(context);
    final avisos = ScaffoldMessenger.of(context);

    String? mensaje;
    try {
      final actualizado = await preferencias.cambiar(
        opcion.aplicar(preferencias.preferencias),
      );
      if (actualizado != null) sesion.actualizarEstudiante(actualizado);
    } on ArgumentError catch (error) {
      mensaje = '${error.message}';
    } on ErrorConMensaje catch (error) {
      mensaje = error.mensaje;
    }
    if (mensaje != null) {
      if (ajustes.leerEnVoz) await ajustes.voz.decir(mensaje);
      avisos.showSnackBar(SnackBar(content: Text(mensaje)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final preferencias = context.watch<PreferenciasControlador>().preferencias;

    return PantallaEstudiante(
      titulo: grupo.nombre,
      pictograma: grupo.pictograma,
      icono: grupo.icono,
      color: grupo.color,
      textoVoz: '${grupo.nombre}. Toca la opción que quieras.',
      cuerpo: CuadriculaAjustada<OpcionPreferencia>(
        elementos: OpcionPreferencia.de(grupo),
        maxColumnas: 4,
        anchoMinimoCelda: 180,
        altoMinimoCelda: 150,
        espaciado: Dimensiones.espaciadoPequeno,
        permitirPaginas: true,
        textosDe: (opcion) => (
          etiqueta: null,
          texto: opcion.texto,
          secundario: _estado(opcion, preferencias),
        ),
        constructor: (context, opcion) => BotonAccesible(
          texto: opcion.texto,
          textoSecundario: _estado(opcion, preferencias),
          tamanoTexto: CuadriculaAjustada.letraDe(context),
          pictograma: opcion.pictogramaPara(preferencias),
          icono: opcion.iconoPara(preferencias),
          color: opcion.color,
          seleccionado: opcion.activa(preferencias),
          alPulsar: () => _aplicar(context, opcion),
        ),
      ),
    );
  }
}
