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

/// «Mi agenda»: las vistas que el tutor ha habilitado (semana, fin de
/// semana y hoy; HU-14, T-158) y, si el alumno puede gestionar sus tareas,
/// «Crear tarea» en el hueco que ocupaba «Ahora y después» (HU-03, T-154).
class PantallaSeleccionVistaAgenda extends StatelessWidget {
  const PantallaSeleccionVistaAgenda({super.key, required this.estudiante});

  final Estudiante estudiante;

  static OpcionAgenda _opcion(VistaAgenda vista) => (
    nombre: vista.nombre,
    pictograma: vista.pictograma,
    icono: switch (vista) {
      VistaAgenda.semanal => Icons.view_week_rounded,
      VistaAgenda.finDeSemana => Icons.weekend_rounded,
      VistaAgenda.diaria => Icons.today_rounded,
    },
    color: vista.color,
    ruta: switch (vista) {
      VistaAgenda.semanal => Rutas.agendaSemanal,
      VistaAgenda.finDeSemana => Rutas.agendaFinDeSemana,
      VistaAgenda.diaria => Rutas.agendaDiaria,
    },
  );

  static const OpcionAgenda _crearTarea = (
    nombre: 'Crear tarea',
    pictograma: Pictogramas.lapiz,
    icono: Icons.add_task_rounded,
    color: ColorPastel.amarillo,
    ruta: Rutas.nuevaTareaEstudiante,
  );

  @override
  Widget build(BuildContext context) {
    final habilitadas = context
        .watch<PreferenciasControlador>()
        .preferencias
        .vistasAgenda;
    final opciones = [
      for (final vista in VistaAgenda.values)
        if (habilitadas.contains(vista)) _opcion(vista),
      if (estudiante.puedeGestionarTareas) _crearTarea,
    ];

    return PantallaEstudiante(
      titulo: 'Mi agenda',
      pictograma: Pictogramas.agenda,
      icono: Icons.calendar_month_rounded,
      textoVoz:
          'Mi agenda. ¿Qué quieres hacer? '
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
