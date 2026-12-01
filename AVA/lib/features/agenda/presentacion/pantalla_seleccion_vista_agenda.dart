import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../app/rutas.dart';
import '../../../core/constantes/paleta.dart';
import '../../../core/constantes/pictogramas.dart';
import '../../../core/modelos/recurso_visual.dart';
import '../../../core/widgets/boton_accesible.dart';
import '../../../core/widgets/cuadricula_ajustada.dart';
import '../../../core/widgets/pantalla_estudiante.dart';
import '../../perfil/dominio/perfil_estudiante.dart';
import '../../perfil/logica/preferencias_controlador.dart';
import '../dominio/vista_agenda.dart';

/// Un botón de «Mi agenda».
typedef OpcionAgenda = ({
  String nombre,
  RecursoVisual pictograma,
  IconData icono,
  ColorPastel color,
  String ruta,
});

/// Elección de cómo ver la agenda: semana, fin de semana, hoy o «ahora y
/// después». Solo aparecen las vistas que el tutor ha habilitado (HU-10);
/// la semana y el fin de semana van juntos en la vista semanal.
class PantallaSeleccionVistaAgenda extends StatelessWidget {
  const PantallaSeleccionVistaAgenda({super.key, required this.estudiante});

  final Estudiante estudiante;

  static List<OpcionAgenda> _opciones(VistaAgenda vista) => switch (vista) {
    VistaAgenda.semanal => [
      (
        nombre: vista.nombre,
        pictograma: vista.pictograma,
        icono: Icons.view_week_rounded,
        color: vista.color,
        ruta: Rutas.agendaSemanal,
      ),
      (
        nombre: 'Fin de semana',
        pictograma: Pictogramas.finDeSemana,
        icono: Icons.weekend_rounded,
        color: ColorPastel.lavanda,
        ruta: Rutas.agendaFinDeSemana,
      ),
    ],
    VistaAgenda.diaria => [
      (
        nombre: vista.nombre,
        pictograma: vista.pictograma,
        icono: Icons.today_rounded,
        color: vista.color,
        ruta: Rutas.agendaDiaria,
      ),
    ],
    VistaAgenda.siguienteTarea => [
      (
        nombre: vista.nombre,
        pictograma: vista.pictograma,
        icono: Icons.skip_next_rounded,
        color: vista.color,
        ruta: Rutas.siguienteTarea,
      ),
    ],
  };

  @override
  Widget build(BuildContext context) {
    final habilitadas = context
        .watch<PreferenciasControlador>()
        .preferencias
        .vistasAgenda;
    final opciones = [
      for (final vista in VistaAgenda.values)
        if (habilitadas.contains(vista)) ..._opciones(vista),
    ];

    return PantallaEstudiante(
      titulo: 'Mi agenda',
      pictograma: Pictogramas.agenda,
      icono: Icons.calendar_month_rounded,
      textoVoz:
          'Mi agenda. ¿Cómo la quieres ver? '
          '${opciones.map((o) => o.nombre).join(', ')}.',
      cuerpo: CuadriculaAjustada<OpcionAgenda>(
        elementos: opciones,
        maxColumnas: 4,
        anchoMinimoCelda: 240,
        altoMinimoCelda: 220,
        altoMaximoCelda: 380,
        constructor: (context, opcion) => BotonAccesible(
          texto: opcion.nombre,
          pictograma: opcion.pictograma,
          icono: opcion.icono,
          color: opcion.color,
          textoGrande: true,
          alPulsar: () => Navigator.pushNamed(context, opcion.ruta),
        ),
      ),
    );
  }
}
