import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../app/rutas.dart';
import '../../../core/constantes/dimensiones.dart';
import '../../../core/utilidades/formato_fecha.dart';
import '../../../core/widgets/pantalla_gestion.dart';
import '../../../core/widgets/pictograma.dart';
import '../../../core/widgets/vista_carga.dart';
import '../../autenticacion/dominio/cuenta.dart';
import '../../aulas/dominio/repositorio_aulas.dart';
import '../../perfil/dominio/perfil_estudiante.dart';
import '../../perfil/dominio/repositorio_estudiantes.dart';
import '../../tareas/dominio/repositorio_tareas.dart';
import '../../tareas/dominio/tarea_agenda.dart';
import '../../tareas/presentacion/pantalla_editar_tarea.dart';
import '../logica/familia_controladores.dart';

/// Elección del alumno cuando la cuenta tiene más de uno.
class _ElegirAlumno extends StatelessWidget {
  const _ElegirAlumno({
    required this.alumnos,
    required this.elegido,
    required this.alElegir,
  });

  final List<Estudiante> alumnos;
  final Estudiante? elegido;
  final ValueChanged<Estudiante> alElegir;

  @override
  Widget build(BuildContext context) => alumnos.length < 2
      ? const SizedBox.shrink()
      : Padding(
          padding: const EdgeInsets.only(bottom: Dimensiones.espaciadoPequeno),
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final alumno in alumnos)
                ChoiceChip(
                  label: Text(alumno.nombre),
                  selected: alumno.id == elegido?.id,
                  onSelected: (_) => alElegir(alumno),
                ),
            ],
          ),
        );
}

/// Rutinas para casa (HU-31): el familiar autorizado crea una rutina
/// doméstica con pasos para su hijo. Aparece en su agenda y la hace paso a
/// paso, como las demás tareas (T-139 a T-141).
class PantallaRutinasCasa extends StatefulWidget {
  const PantallaRutinasCasa({super.key, required this.cuenta});

  final Cuenta cuenta;

  @override
  State<PantallaRutinasCasa> createState() => _PantallaRutinasCasaState();
}

class _PantallaRutinasCasaState extends State<PantallaRutinasCasa> {
  late final RutinasCasaControlador _controlador;

  @override
  void initState() {
    super.initState();
    _controlador = RutinasCasaControlador(
      cuenta: widget.cuenta,
      estudiantes: context.read<RepositorioEstudiantes>(),
      aulas: context.read<RepositorioAulas>(),
      tareas: context.read<RepositorioTareas>(),
    );
    unawaited(_controlador.cargar());
  }

  @override
  void dispose() {
    _controlador.dispose();
    super.dispose();
  }

  Future<void> _abrir([Tarea? rutina]) async {
    final alumno = _controlador.elegido;
    if (alumno == null) return;
    await Navigator.pushNamed(
      context,
      Rutas.formularioTarea,
      arguments: ArgumentosFormularioTarea(
        idEstudiante: alumno.id,
        dia: rutina?.inicio ?? _controlador.hoy,
        tarea: rutina,
        tipoInicial: TipoTarea.domestica,
      ),
    );
    if (mounted) await _controlador.cargar();
  }

  @override
  Widget build(BuildContext context) {
    return PantallaGestion(
      titulo: 'Rutinas para casa',
      botonFlotante: FloatingActionButton.extended(
        onPressed: _abrir,
        icon: const Icon(Icons.add_rounded),
        label: const Text('Nueva rutina'),
      ),
      cuerpo: VistaCarga<List<Tarea>>(
        controlador: _controlador,
        constructor: (context, rutinas) => Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _ElegirAlumno(
              alumnos: _controlador.alumnos,
              elegido: _controlador.elegido,
              alElegir: _controlador.elegir,
            ),
            TituloSeccion(
              _controlador.elegido == null
                  ? (widget.cuenta.esFamiliar
                        ? 'No tienes hijos vinculados'
                        : 'No tienes alumnos vinculados')
                  : 'Rutinas de ${_controlador.elegido!.nombre}',
              descripcion:
                  'Actividades de casa con sus pasos (por ejemplo, lavarse '
                  'los dientes). Las ve en «Hoy» y las hace paso a paso. '
                  'Elige «Repetir cada semana» para que salgan siempre.',
            ),
            if (rutinas.isEmpty)
              const Text('Todavía no hay rutinas para los próximos días.'),
            for (final rutina in rutinas)
              Card(
                child: ListTile(
                  leading: Pictograma(recurso: rutina.pictograma, tamano: 48),
                  title: Text(rutina.titulo),
                  subtitle: Text(
                    [
                      FormatoFecha.intervalo(rutina.inicio, rutina.fin),
                      rutina.seRepite
                          ? 'Se repite: ${rutina.diasSemana.map(FormatoFecha.nombreDiaSemana).join(', ')}'
                          : FormatoFecha.diaCompleto(rutina.inicio),
                      '${rutina.pasos.length} pasos',
                    ].join(' · '),
                  ),
                  trailing: const Icon(Icons.edit_rounded),
                  onTap: () => _abrir(rutina),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Progreso desde casa (HU-32): las tareas del colegio que su hijo ha
/// terminado y un resumen de cada día de la semana. Solo ve a los alumnos
/// vinculados a su cuenta (T-137) y se actualiza solo (T-138).
class PantallaProgresoFamilia extends StatefulWidget {
  const PantallaProgresoFamilia({super.key, required this.cuenta});

  final Cuenta cuenta;

  @override
  State<PantallaProgresoFamilia> createState() =>
      _PantallaProgresoFamiliaState();
}

class _PantallaProgresoFamiliaState extends State<PantallaProgresoFamilia> {
  late final ProgresoFamiliaControlador _controlador;

  @override
  void initState() {
    super.initState();
    _controlador = ProgresoFamiliaControlador(
      cuenta: widget.cuenta,
      estudiantes: context.read<RepositorioEstudiantes>(),
      aulas: context.read<RepositorioAulas>(),
      tareas: context.read<RepositorioTareas>(),
    );
    unawaited(_controlador.cargar());
  }

  @override
  void dispose() {
    _controlador.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textos = Theme.of(context).textTheme;
    return PantallaGestion(
      titulo: 'Progreso en el colegio',
      acciones: [
        IconButton(
          tooltip: 'Actualizar',
          onPressed: _controlador.cargar,
          icon: const Icon(Icons.refresh_rounded),
        ),
      ],
      cuerpo: VistaCarga<List<Tarea>>(
        controlador: _controlador,
        constructor: (context, _) {
          final alumno = _controlador.elegido;
          final terminadas = _controlador.terminadas;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _ElegirAlumno(
                alumnos: _controlador.alumnos,
                elegido: alumno,
                alElegir: _controlador.elegir,
              ),
              TituloSeccion(
                alumno == null
                    ? (widget.cuenta.esFamiliar
                          ? 'No tienes hijos vinculados'
                          : 'No tienes alumnos vinculados')
                    : 'Semana de ${alumno.nombre}',
                descripcion: 'Toca un día para ver lo que terminó.',
              ),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final resumen in _controlador.resumen)
                    ChoiceChip(
                      selected: resumen.dia == _controlador.dia,
                      onSelected: (_) => _controlador.elegirDia(resumen.dia),
                      label: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(FormatoFecha.nombreDia(resumen.dia)),
                          Text(
                            resumen.total == 0
                                ? 'Sin tareas'
                                : '${resumen.terminadas} de ${resumen.total}',
                            style: textos.bodySmall,
                          ),
                        ],
                      ),
                    ),
                ],
              ),
              TituloSeccion(
                'Terminadas el ${FormatoFecha.diaCompleto(_controlador.dia).toLowerCase()}',
              ),
              if (terminadas.isEmpty)
                const Text('Ese día todavía no ha terminado ninguna tarea.'),
              for (final tarea in terminadas)
                Card(
                  child: ListTile(
                    leading: Pictograma(recurso: tarea.pictograma, tamano: 48),
                    title: Text(tarea.titulo),
                    subtitle: Text(
                      FormatoFecha.intervalo(tarea.inicio, tarea.fin),
                    ),
                    trailing: const Icon(Icons.check_circle_rounded),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
