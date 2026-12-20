import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/constantes/dimensiones.dart';
import '../../../core/constantes/paleta.dart';
import '../../../core/constantes/pictogramas.dart';
import '../../../core/modelos/recurso_visual.dart';
import '../../../core/tema/ajustes_interfaz.dart';
import '../../../core/utilidades/formato_fecha.dart';
import '../../../core/widgets/avatar_usuario.dart';
import '../../../core/widgets/boton_accesible.dart';
import '../../../core/widgets/cuadricula_ajustada.dart';
import '../../../core/widgets/dialogo_confirmacion.dart';
import '../../../core/widgets/mensaje_informativo.dart';
import '../../../core/widgets/pantalla_estudiante.dart';
import '../../../core/widgets/pictograma.dart';
import '../../../core/widgets/vista_carga.dart';
import '../../aulas/dominio/repositorio_aulas.dart';
import '../../comedor/logica/listado_cocina.dart';
import '../../perfil/dominio/perfil_estudiante.dart';
import '../../perfil/dominio/repositorio_estudiantes.dart';
import '../dominio/repositorio_tareas_centro.dart';
import '../dominio/tarea_centro.dart';
import '../logica/otras_tareas_controladores.dart';

/// «Para hoy», «Para mañana, viernes 18» o «Para el lunes 21».
String paraElDia(DateTime dia, DateTime hoy) {
  final d = DateTime(dia.year, dia.month, dia.day);
  final h = DateTime(hoy.year, hoy.month, hoy.day);
  final diferencia = d.difference(h).inDays;
  final nombre = '${FormatoFecha.nombreDia(d).toLowerCase()} ${d.day}';
  return switch (diferencia) {
    0 => 'Para hoy, $nombre',
    1 => 'Para mañana, $nombre',
    _ => 'Para el $nombre',
  };
}

/// Menú «Otras tareas» del alumno (HU-07 › T-155): las tareas del centro.
/// Las que reciben encargos, como reprografía, solo las ve su encargado.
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
      idEstudiante: widget.estudiante.id,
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
        builder: (_) => tarea.conPeticiones
            ? PantallaEncargosEstudiante(
                encargado: widget.estudiante,
                tarea: tarea,
              )
            : PantallaTareaCentro(estudiante: widget.estudiante, tarea: tarea),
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
      textoVoz: 'Otras tareas. Toca una tarea.',
      cuerpo: VistaCarga<List<TareaCentro>>(
        controlador: _controlador,
        constructor: (context, tareas) => tareas.isEmpty
            ? const MensajeInformativo(
                icono: Icons.work_off_rounded,
                pictograma: Pictogramas.descansar,
                texto: 'Ahora no tienes otras tareas.',
              )
            : CuadriculaAjustada<TareaCentro>(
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

/// Una tarea del centro sin encargos: los días de lunes a viernes y, en cada
/// uno, si va (como en el comedor). Si es el encargado, puede ver quién va
/// hoy.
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
                child: BotonAccesible(
                  texto: 'Quién va hoy',
                  etiquetaSemantica: 'Ver quién va hoy a ${tarea.nombre}',
                  pictograma: Pictogramas.alumno,
                  icono: Icons.checklist_rounded,
                  color: ColorPastel.cielo,
                  disposicion: DisposicionBoton.horizontal,
                  alPulsar: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => PantallaListaTareaCentro(
                        encargado: widget.estudiante,
                        tarea: tarea,
                      ),
                    ),
                  ),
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

/// Encargos pendientes del encargado (por ejemplo, de reprografía), por el
/// día para el que hacen falta (HU-33, T-143). Al tocar uno se abren sus
/// pasos.
class PantallaEncargosEstudiante extends StatefulWidget {
  const PantallaEncargosEstudiante({
    super.key,
    required this.encargado,
    required this.tarea,
  });

  final Estudiante encargado;
  final TareaCentro tarea;

  @override
  State<PantallaEncargosEstudiante> createState() =>
      _PantallaEncargosEstudianteState();
}

class _PantallaEncargosEstudianteState
    extends State<PantallaEncargosEstudiante> {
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

  Future<void> _abrir(PeticionTareaCentro encargo) async {
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => PantallaEncargoPasos(
          tarea: widget.tarea,
          encargo: encargo,
          controlador: _controlador,
        ),
      ),
    );
    if (mounted) await _controlador.cargar();
  }

  @override
  Widget build(BuildContext context) =>
      ListenableBuilder(listenable: _controlador, builder: _construir);

  Widget _construir(BuildContext context, Widget? _) {
    final pendientes = _controlador.pendientes;
    final hoy = DateTime.now();
    String cuando(PeticionTareaCentro p) {
      final dia = p.paraDia;
      return dia == null ? p.resumen : paraElDia(dia, hoy);
    }

    return PantallaEstudiante(
      titulo: widget.tarea.nombre,
      pictograma: widget.tarea.pictograma,
      icono: Icons.work_rounded,
      color: widget.tarea.color,
      textoVoz: pendientes.isEmpty
          ? '${widget.tarea.nombre}. No hay encargos pendientes.'
          : '${widget.tarea.nombre}. Tienes ${pendientes.length} '
                '${pendientes.length == 1 ? 'encargo' : 'encargos'}: '
                '${pendientes.map((p) => '${p.texto}, ${cuando(p)}').join('. ')}.',
      cuerpo: VistaCarga<List<PeticionTareaCentro>>(
        controlador: _controlador,
        constructor: (context, _) => pendientes.isEmpty
            ? const MensajeInformativo(
                icono: Icons.inbox_rounded,
                pictograma: Pictogramas.exito,
                texto: 'No hay encargos pendientes.',
              )
            : CuadriculaAjustada<PeticionTareaCentro>(
                elementos: pendientes,
                maxColumnas: 3,
                anchoMinimoCelda: 280,
                altoMinimoCelda: 200,
                altoMaximoCelda: 380,
                permitirPaginas: true,
                constructor: (context, encargo) => BotonAccesible(
                  texto: encargo.texto,
                  textoSecundario: cuando(encargo),
                  pictograma: widget.tarea.pictograma,
                  icono: Icons.description_rounded,
                  color: ColorPastel.paraIndice(pendientes.indexOf(encargo)),
                  alPulsar: () => _abrir(encargo),
                ),
              ),
      ),
    );
  }
}

/// Un encargo como sucesión de pasos (boceto 03): ir a la clase, imprimir
/// las copias y llevárselas a quien las ha pedido. Se ven los tres a la vez,
/// con el paso actual destacado. Abajo a la derecha, «He terminado este
/// paso» y, en el último, «He terminado», que marca el encargo como hecho.
class PantallaEncargoPasos extends StatefulWidget {
  const PantallaEncargoPasos({
    super.key,
    required this.tarea,
    required this.encargo,
    required this.controlador,
  });

  final TareaCentro tarea;
  final PeticionTareaCentro encargo;
  final PeticionesControlador controlador;

  @override
  State<PantallaEncargoPasos> createState() => _PantallaEncargoPasosState();
}

class _PantallaEncargoPasosState extends State<PantallaEncargoPasos> {
  int _paso = 0;

  static const List<RecursoVisual> _pictogramas = [
    Pictogramas.aula,
    Pictogramas.fotocopiadora,
    Pictogramas.maestro,
  ];

  Future<void> _terminar() async {
    final navegador = Navigator.of(context);
    final avisos = ScaffoldMessenger.of(context);
    final confirmado = await mostrarDialogoConfirmacion(
      context,
      titulo: '¿Has terminado el encargo?',
      mensaje: widget.encargo.texto,
      pictograma: Pictogramas.terminar,
      textoConfirmar: 'Sí, he terminado',
      textoCancelar: 'Todavía no',
    );
    if (confirmado) {
      await widget.controlador.marcar(widget.encargo, hecha: true);
      avisos.showSnackBar(
        SnackBar(content: Text('¡Muy bien! ${widget.encargo.texto}: hecho.')),
      );
      navegador.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final encargo = widget.encargo;
    final pasos = encargo.pasos;
    final ultimo = pasos.isEmpty || _paso >= pasos.length - 1;
    final dia = encargo.paraDia;
    final textos = Theme.of(context).textTheme;

    return PantallaEstudiante(
      titulo: '${widget.tarea.nombre} · ${encargo.texto}',
      pictograma: widget.tarea.pictograma,
      icono: Icons.work_rounded,
      color: widget.tarea.color,
      textoVoz: [
        '${widget.tarea.nombre}: ${encargo.texto}',
        for (final (i, paso) in pasos.indexed)
          'Paso ${i + 1}: ${paso.antes} ${paso.dato}',
        if (dia != null) paraElDia(dia, DateTime.now()),
      ].join('. '),
      accion: BotonAccesible(
        texto: ultimo ? 'He terminado' : 'He terminado este paso',
        pictograma: Pictogramas.terminar,
        icono: Icons.check_rounded,
        color: ColorPastel.menta,
        disposicion: DisposicionBoton.horizontal,
        alPulsar: ultimo ? _terminar : () => setState(() => _paso++),
      ),
      cuerpo: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final (i, paso) in pasos.indexed) ...[
                  if (i > 0)
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 4),
                      child: Center(
                        child: Icon(Icons.chevron_right_rounded, size: 48),
                      ),
                    ),
                  Expanded(
                    child: _TarjetaPaso(
                      numero: i + 1,
                      antes: paso.antes,
                      dato: paso.dato,
                      pictograma: _pictogramas[i % _pictogramas.length],
                      actual: i == _paso,
                      hecho: i < _paso,
                      alPulsar: () => setState(() => _paso = i),
                    ),
                  ),
                ],
              ],
            ),
          ),
          if (dia != null || encargo.observaciones.isNotEmpty) ...[
            const SizedBox(height: Dimensiones.espaciadoPequeno),
            Text(
              [
                if (dia != null) paraElDia(dia, DateTime.now()),
                if (encargo.observaciones.isNotEmpty) encargo.observaciones,
              ].join(' · '),
              textAlign: TextAlign.center,
              style: textos.titleMedium,
            ),
          ],
        ],
      ),
    );
  }
}

/// Un paso del encargo: su número, su pictograma, lo que hay que hacer y el
/// dato importante en grande («3.º A», «25 copias», «Pepe»).
class _TarjetaPaso extends StatelessWidget {
  const _TarjetaPaso({
    required this.numero,
    required this.antes,
    required this.dato,
    required this.pictograma,
    required this.actual,
    required this.hecho,
    required this.alPulsar,
  });

  final int numero;
  final String antes;
  final String dato;
  final RecursoVisual pictograma;
  final bool actual;
  final bool hecho;
  final VoidCallback alPulsar;

  @override
  Widget build(BuildContext context) {
    final ajustes = AjustesInterfaz.of(context);
    final estilo = ajustes.estiloDe(
      actual ? ColorPastel.amarillo : ColorPastel.cielo,
    );
    final textos = Theme.of(context).textTheme;
    final esquema = Theme.of(context).colorScheme;

    return Semantics(
      button: true,
      selected: actual,
      label:
          'Paso $numero: $antes $dato'
          '${actual
              ? ', paso actual'
              : hecho
              ? ', hecho'
              : ''}',
      excludeSemantics: true,
      child: Material(
        color: estilo.fondo,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(Dimensiones.radioBorde),
          side: BorderSide(
            color: actual ? esquema.onSurface : estilo.borde,
            width: actual
                ? Dimensiones.grosorBordeFoco
                : Dimensiones.grosorBorde,
          ),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(Dimensiones.radioBorde),
          onTap: alPulsar,
          child: Padding(
            padding: const EdgeInsets.all(Dimensiones.espaciado),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: CircleAvatar(
                    radius: 24,
                    backgroundColor: actual || hecho
                        ? esquema.onSurface
                        : Colors.white,
                    foregroundColor: actual || hecho
                        ? Colors.white
                        : esquema.onSurface,
                    child: hecho
                        ? const Icon(Icons.check_rounded)
                        : Text(
                            '$numero',
                            style: textos.titleLarge?.copyWith(
                              color: actual ? Colors.white : esquema.onSurface,
                            ),
                          ),
                  ),
                ),
                if (ajustes.mostrarPictogramas)
                  Expanded(
                    child: LayoutBuilder(
                      builder: (context, r) => Center(
                        child: Pictograma(
                          recurso: pictograma,
                          tamano: r.biggest.shortestSide.clamp(48, 220),
                        ),
                      ),
                    ),
                  )
                else
                  const Spacer(),
                const SizedBox(height: Dimensiones.espaciadoPequeno),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(antes, style: textos.titleLarge),
                ),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(dato, style: textos.displaySmall),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
