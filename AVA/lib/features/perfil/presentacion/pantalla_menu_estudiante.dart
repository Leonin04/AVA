import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../app/rutas.dart';
import '../../../core/constantes/dimensiones.dart';
import '../../../core/constantes/paleta.dart';
import '../../../core/constantes/pictogramas.dart';
import '../../../core/modelos/recurso_visual.dart';
import '../../../core/tema/ajustes_interfaz.dart';
import '../../../core/widgets/boton_accesible.dart';
import '../../../core/widgets/cuadricula_ajustada.dart';
import '../../../core/widgets/dialogo_confirmacion.dart';
import '../../../core/widgets/pantalla_estudiante.dart';
import '../../autenticacion/presentacion/widgets/boton_cerrar_sesion.dart';
import '../../chat/dominio/repositorio_chat.dart';
import '../dominio/perfil_estudiante.dart';

/// Pantalla principal del estudiante tras iniciar sesión: agenda, perfil,
/// comedor y otras tareas del centro. «Crear tarea» está dentro de «Mi
/// agenda» (T-154). Pocas opciones, grandes y de colores distintos.
class PantallaMenuEstudiante extends StatelessWidget {
  const PantallaMenuEstudiante({super.key, required this.estudiante});

  final Estudiante estudiante;

  Future<void> _salir(BuildContext context) async {
    final confirmado = await mostrarDialogoConfirmacion(
      context,
      titulo: '¿Quieres salir?',
      mensaje: 'Volverás a la pantalla de las clases.',
      pictograma: Pictogramas.salir,
      textoConfirmar: 'Sí, salir',
    );
    if (confirmado && context.mounted) await cerrarSesion(context);
  }

  @override
  Widget build(BuildContext context) {
    final opciones = <_OpcionMenu>[
      _OpcionMenu(
        'Mi agenda',
        Pictogramas.agenda,
        Icons.calendar_month_rounded,
        ColorPastel.cielo,
        () => Navigator.pushNamed(context, Rutas.seleccionVistaAgenda),
      ),
      _OpcionMenu(
        'Mi perfil',
        Pictogramas.perfil,
        Icons.person_rounded,
        ColorPastel.lavanda,
        () => Navigator.pushNamed(context, Rutas.perfil),
      ),
      // Boceto de la pantalla de inicio remodelada (figura 2): acceso al
      // comedor (HU-23).
      _OpcionMenu(
        'Comedor',
        Pictogramas.comer,
        Icons.restaurant_rounded,
        ColorPastel.melocoton,
        () => Navigator.pushNamed(context, Rutas.comedor),
      ),
      // Otras tareas del centro, como reprografía (HU-07 › T-155).
      _OpcionMenu(
        'Otras tareas',
        Pictogramas.colegio,
        Icons.work_rounded,
        ColorPastel.amarillo,
        () => Navigator.pushNamed(context, Rutas.otrasTareas),
      ),
    ];

    return PantallaEstudiante(
      titulo: 'Hola, ${estudiante.nombre}',
      pictograma: estudiante.avatar ?? Pictogramas.hola,
      icono: Icons.waving_hand_rounded,
      color: estudiante.color,
      textoVoz: 'Hola, ${estudiante.nombre}. ¿Qué quieres hacer?',
      alSalir: () => _salir(context),
      // Chat con su profesor (HU-30): un icono pequeño abajo en el centro,
      // solo en el inicio.
      centro: BotonMensajes(estudiante: estudiante),
      cuerpo: CuadriculaAjustada<_OpcionMenu>(
        elementos: opciones,
        maxColumnas: 4,
        anchoMinimoCelda: 220,
        altoMinimoCelda: 220,
        altoMaximoCelda: 380,
        constructor: (context, opcion) => BotonAccesible(
          texto: opcion.texto,
          pictograma: opcion.pictograma,
          icono: opcion.icono,
          color: opcion.color,
          textoGrande: true,
          alPulsar: opcion.alPulsar,
        ),
      ),
    );
  }
}

class _OpcionMenu {
  const _OpcionMenu(
    this.texto,
    this.pictograma,
    this.icono,
    this.color,
    this.alPulsar,
  );

  final String texto;
  final RecursoVisual pictograma;
  final IconData icono;
  final ColorPastel color;
  final VoidCallback alPulsar;
}

/// Botón pequeño de «Mensajes» abajo en el centro del inicio del alumno
/// (HU-30). Si su profesor le ha escrito algo que no ha leído, lo indica con
/// un número.
class BotonMensajes extends StatefulWidget {
  const BotonMensajes({super.key, required this.estudiante});

  final Estudiante estudiante;

  @override
  State<BotonMensajes> createState() => _BotonMensajesState();
}

class _BotonMensajesState extends State<BotonMensajes> {
  int _sinLeer = 0;

  @override
  void initState() {
    super.initState();
    unawaited(_contar());
  }

  Future<void> _contar() async {
    try {
      final mensajes = await context.read<RepositorioChat>().mensajes(
        widget.estudiante.id,
      );
      if (mounted) {
        setState(() => _sinLeer = sinLeer(mensajes, paraEstudiante: true));
      }
    } on Exception {
      // Sin conexión, el botón sigue funcionando sin el número.
    }
  }

  Future<void> _abrir() async {
    await Navigator.pushNamed(context, Rutas.mensajes);
    if (mounted) await _contar();
  }

  @override
  Widget build(BuildContext context) {
    final color = AjustesInterfaz.of(
      context,
    ).estiloDe(ColorPastel.turquesa).acento;
    return Center(
      child: SizedBox(
        width: 120,
        height: Dimensiones.objetivoTactilMinimo + 8,
        child: BotonAccesible(
          texto: 'Mensajes',
          etiquetaSemantica: _sinLeer == 0
              ? 'Mensajes'
              : 'Mensajes, $_sinLeer sin leer',
          ocultarTexto: true,
          icono: Icons.chat_rounded,
          imagen: (lado) => Badge(
            isLabelVisible: _sinLeer > 0,
            label: Text('$_sinLeer'),
            child: Icon(Icons.chat_rounded, size: lado, color: color),
          ),
          color: ColorPastel.turquesa,
          alPulsar: _abrir,
        ),
      ),
    );
  }
}
