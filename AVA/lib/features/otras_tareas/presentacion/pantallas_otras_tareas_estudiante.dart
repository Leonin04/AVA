import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/constantes/dimensiones.dart';
import '../../../core/constantes/paleta.dart';
import '../../../core/constantes/pictogramas.dart';
import '../../../core/utilidades/formato_fecha.dart';
import '../../../core/widgets/avatar_usuario.dart';
import '../../../core/widgets/boton_accesible.dart';
import '../../../core/widgets/cuadricula_ajustada.dart';
import '../../../core/widgets/dialogo_confirmacion.dart';
import '../../../core/widgets/mensaje_informativo.dart';
import '../../../core/widgets/pantalla_estudiante.dart';
import '../../../core/widgets/vista_carga.dart';
import '../../aulas/dominio/repositorio_aulas.dart';
import '../../comedor/logica/listado_cocina.dart';
import '../../perfil/dominio/perfil_estudiante.dart';
import '../../perfil/dominio/repositorio_estudiantes.dart';
import '../dominio/repositorio_tareas_centro.dart';
import '../dominio/tarea_centro.dart';
import '../logica/otras_tareas_controladores.dart';

/// Menú «Otras tareas» del alumno (HU-07 › T-155): las tareas del centro,
/// como reprografía. Está junto al comedor y funciona igual.
class PantallaOtrasTareas extends StatefulWidget {
  const PantallaOtrasTareas({super.key, required this.estudiante});

  final Estudiante estudiante;

  @override
  State<PantallaOtrasTareas> createState() => _PantallaOtrasTareasState();
}

class _PantallaOtrasTareasState extends State<PantallaOtrasTareas> {
  late final TareasCentroControlador _controlador;

  @override
  void initState() {
    super.initState();
    _controlador = TareasCentroControlador(
      context.read<RepositorioTareasCentro>(),
    );
    unawaited(_controlador.cargar());
  }

  @override
  void dispose() {
    _controlador.dispose();
    super.dispose();
  }

  Future<void> _abrir(TareaCentro tarea) async {
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) =>
            PantallaTareaCentro(estudiante: widget.estudiante, tarea: tarea),
      ),
    );
    if (mounted) await _controlador.cargar();
  }

  @override
  Widget build(BuildContext context) {
    return PantallaEstudiante(
      titulo: 'Otras tareas',
      pictograma: Pictogramas.colegio,
      icono: Icons.work_rounded,
      color: ColorPastel.amarillo,
      textoVoz: 'Otras tareas. Toca una tarea para decir qué días vas.',
      cuerpo: VistaCarga<List<TareaCentro>>(
        controlador: _controlador,
        constructor: (context, tareas) => CuadriculaAjustada<TareaCentro>(
          elementos: tareas,
          maxColumnas: 4,
          anchoMinimoCelda: 220,
          altoMinimoCelda: 200,
          altoMaximoCelda: 360,
          permitirPaginas: true,
          constructor: (context, tarea) => BotonAccesible(
            texto: tarea.nombre,
            textoSecundario: tarea.idEncargado == widget.estudiante.id
                ? 'Eres el encargado'
                : null,
            pictograma: tarea.pictograma,
            icono: Icons.work_rounded,
            color: tarea.color,
            alPulsar: () => _abrir(tarea),
          ),
        ),
      ),
    );
  }
}

/// Una tarea del centro: los días de lunes a viernes y, en cada uno, si va
/// (como en el comedor). Si es el encargado, puede ver quién va hoy y, si
/// la tarea recibe peticiones, las peticiones pendientes (HU-33).
class PantallaTareaCentro extends StatefulWidget {
  const PantallaTareaCentro({
    super.key,
    required this.estudiante,
    required this.tarea,
  });

  final Estudiante estudiante;
  final TareaCentro tarea;

  @override
  State<PantallaTareaCentro> createState() => _PantallaTareaCentroState();
}

class _PantallaTareaCentroState extends State<PantallaTareaCentro> {
  late final TareaCentroEstudianteControlador _controlador;

  @override
  void initState() {
    super.initState();
    _controlador = TareaCentroEstudianteControlador(
      repositorio: context.read<RepositorioTareasCentro>(),
      tarea: widget.tarea,
      estudiante: widget.estudiante,
    );
    unawaited(_controlador.cargar());
  }

  @override
  void dispose() {
    _controlador.dispose();
    super.dispose();
  }

  static String _respuesta(bool? va) => switch (va) {
    true => 'Voy',
    false => 'No voy',
    null => 'Toca para elegir',
  };

  void _abrir(Widget pantalla) => Navigator.of(
    context,
  ).push(MaterialPageRoute<void>(builder: (_) => pantalla));

  @override
  Widget build(BuildContext context) {
    final tarea = widget.tarea;
    return PantallaEstudiante(
      titulo: tarea.nombre,
      pictograma: tarea.pictograma,
      icono: Icons.work_rounded,
      color: tarea.color,
      textoVoz: '${tarea.nombre}. Toca cada día para decir si vas.',
      cuerpo: VistaCarga<List<DiaTareaCentro>>(
        controlador: _controlador,
        constructor: (context, dias) => Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (final (indice, dia) in dias.indexed) ...[
                    if (indice > 0)
                      const SizedBox(width: Dimensiones.espaciadoPequeno),
                    Expanded(
                      child: BotonAccesible(
                        texto: FormatoFecha.nombreDia(dia.dia),
                        textoSecundario: _respuesta(dia.va),
                        etiquetaSemantica:
                            '${FormatoFecha.diaCompleto(dia.dia)}: '
                            '${_respuesta(dia.va)}',
                        icono: dia.va == true
                            ? Icons.check_box_rounded
                            : Icons.check_box_outline_blank_rounded,
                        color: dia.va == true
                            ? ColorPastel.menta
                            : ColorPastel.paraIndice(dia.dia.weekday - 1),
                        seleccionado: dia.va == true,
                        alPulsar: () => _controlador.cambiar(dia),
                      ),
                    ),
                  ],
                ],
              ),
            ),
            if (_controlador.esEncargado) ...[
              const SizedBox(height: Dimensiones.espaciado),
              SizedBox(
                height: Dimensiones.altoBotonGrande,
                child: Row(
                  children: [
                    Expanded(
                      child: BotonAccesible(
                        texto: 'Quién va hoy',
                        etiquetaSemantica: 'Ver quién va hoy a ${tarea.nombre}',
                        pictograma: Pictogramas.alumno,
                        icono: Icons.checklist_rounded,
                        color: ColorPastel.cielo,
                        disposicion: DisposicionBoton.horizontal,
                        alPulsar: () => _abrir(
                          PantallaListaTareaCentro(
                            encargado: widget.estudiante,
                            tarea: tarea,
                          ),
                        ),
                      ),
                    ),
                    if (tarea.conPeticiones) ...[
                      const SizedBox(width: Dimensiones.espaciado),
                      Expanded(
                        child: BotonAccesible(
                          texto: 'Peticiones',
                          etiquetaSemantica:
                              'Ver las peticiones de ${tarea.nombre}',
                          pictograma: Pictogramas.correo,
                          icono: Icons.inbox_rounded,
                          color: ColorPastel.lavanda,
                          disposicion: DisposicionBoton.horizontal,
                          alPulsar: () => _abrir(
                            PantallaPeticionesEncargado(
                              encargado: widget.estudiante,
                              tarea: tarea,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// El encargado consulta quién va hoy a la tarea (T-155). Solo lo consulta:
/// quien corrige la lista es el tutor (T-153).
class PantallaListaTareaCentro extends StatefulWidget {
  const PantallaListaTareaCentro({
    super.key,
    required this.encargado,
    required this.tarea,
  });

  final Estudiante encargado;
  final TareaCentro tarea;

  @override
  State<PantallaListaTareaCentro> createState() =>
      _PantallaListaTareaCentroState();
}

class _PantallaListaTareaCentroState extends State<PantallaListaTareaCentro> {
  late final ListaTareaCentroControlador _controlador;

  @override
  void initState() {
    super.initState();
    _controlador = ListaTareaCentroControlador(
      repositorio: context.read<RepositorioTareasCentro>(),
      estudiantes: context.read<RepositorioEstudiantes>(),
      aulas: context.read<RepositorioAulas>(),
      tarea: widget.tarea,
      // Hoy, o el lunes si es fin de semana.
      fecha: CalculosComedor.proximoDiaDeComedor(DateTime.now()),
      idActor: widget.encargado.id,
    );
    unawaited(_controlador.cargar());
  }

  @override
  void dispose() {
    _controlador.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>
      ListenableBuilder(listenable: _controlador, builder: _construir);

  Widget _construir(BuildContext context, Widget? _) {
    final dia = FormatoFecha.diaCompleto(_controlador.fecha);
    return PantallaEstudiante(
      titulo: 'Quién va hoy',
      pictograma: widget.tarea.pictograma,
      icono: Icons.checklist_rounded,
      color: widget.tarea.color,
      textoVoz: _controlador.van.isEmpty
          ? '${widget.tarea.nombre}, $dia. Hoy no va nadie.'
          : '${widget.tarea.nombre}, $dia. Van: '
                '${_controlador.van.map((e) => e.nombre).join(', ')}.',
      cuerpo: VistaCarga<List<FilaTareaCentro>>(
        controlador: _controlador,
        constructor: (context, _) {
          final van = _controlador.van;
          return van.isEmpty
              ? const MensajeInformativo(
                  icono: Icons.event_busy_rounded,
                  pictograma: Pictogramas.descansar,
                  texto: 'Hoy no va nadie.',
                )
              : CuadriculaAjustada<Estudiante>(
                  elementos: van,
                  maxColumnas: 5,
                  anchoMinimoCelda: 200,
                  altoMinimoCelda: 170,
                  permitirPaginas: true,
                  constructor: (context, estudiante) => BotonAccesible(
                    texto: estudiante.nombre,
                    imagen: (lado) => AvatarUsuario(
                      nombre: estudiante.nombre,
                      imagen: estudiante.avatar,
                      color: estudiante.color,
                      tamano: lado,
                    ),
                    color: estudiante.color,
                    alPulsar: null,
                  ),
                );
        },
      ),
    );
  }
}

/// El encargado ve las peticiones pendientes (por ejemplo, de reprografía)
/// y marca como hecha cada una al terminarla (HU-33, T-143).
class PantallaPeticionesEncargado extends StatefulWidget {
  const PantallaPeticionesEncargado({
    super.key,
    required this.encargado,
    required this.tarea,
  });

  final Estudiante encargado;
  final TareaCentro tarea;

  @override
  State<PantallaPeticionesEncargado> createState() =>
      _PantallaPeticionesEncargadoState();
}

class _PantallaPeticionesEncargadoState
    extends State<PantallaPeticionesEncargado> {
  late final PeticionesControlador _controlador;

  @override
  void initState() {
    super.initState();
    _controlador = PeticionesControlador(
      repositorio: context.read<RepositorioTareasCentro>(),
      tarea: widget.tarea,
      idActor: widget.encargado.id,
      nombreActor: widget.encargado.nombre,
    );
    unawaited(_controlador.cargar());
  }

  @override
  void dispose() {
    _controlador.dispose();
    super.dispose();
  }

  Future<void> _hecha(PeticionTareaCentro peticion) async {
    final confirmado = await mostrarDialogoConfirmacion(
      context,
      titulo: '¿Está hecha?',
      mensaje: peticion.texto,
      pictograma: Pictogramas.terminar,
      textoConfirmar: 'Sí, está hecha',
      textoCancelar: 'Todavía no',
    );
    if (confirmado) await _controlador.marcar(peticion, hecha: true);
  }

  @override
  Widget build(BuildContext context) =>
      ListenableBuilder(listenable: _controlador, builder: _construir);

  Widget _construir(BuildContext context, Widget? _) {
    final pendientes = _controlador.pendientes;
    return PantallaEstudiante(
      titulo: 'Peticiones',
      pictograma: Pictogramas.correo,
      icono: Icons.inbox_rounded,
      color: widget.tarea.color,
      textoVoz: pendientes.isEmpty
          ? 'No hay peticiones pendientes.'
          : 'Peticiones pendientes: '
                '${pendientes.map((p) => p.texto).join('. ')}.',
      cuerpo: VistaCarga<List<PeticionTareaCentro>>(
        controlador: _controlador,
        constructor: (context, _) => pendientes.isEmpty
            ? const MensajeInformativo(
                icono: Icons.inbox_rounded,
                pictograma: Pictogramas.exito,
                texto: 'No hay peticiones pendientes.',
              )
            : CuadriculaAjustada<PeticionTareaCentro>(
                elementos: pendientes,
                maxColumnas: 3,
                anchoMinimoCelda: 280,
                altoMinimoCelda: 180,
                permitirPaginas: true,
                constructor: (context, peticion) => BotonAccesible(
                  texto: peticion.texto,
                  textoSecundario: peticion.nombreSolicitante.isEmpty
                      ? null
                      : 'Lo pide ${peticion.nombreSolicitante}',
                  icono: Icons.description_rounded,
                  color: ColorPastel.paraIndice(pendientes.indexOf(peticion)),
                  alPulsar: () => _hecha(peticion),
                ),
              ),
      ),
    );
  }
}
