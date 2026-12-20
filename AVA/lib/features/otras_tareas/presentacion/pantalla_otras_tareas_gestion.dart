import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../../core/constantes/dimensiones.dart';
import '../../../core/constantes/paleta.dart';
import '../../../core/modelos/recurso_visual.dart';
import '../../../core/utilidades/formato_fecha.dart';
import '../../../core/widgets/dialogo_confirmacion.dart';
import '../../../core/widgets/pantalla_gestion.dart';
import '../../../core/widgets/pictograma.dart';
import '../../../core/widgets/selector_recurso_visual.dart';
import '../../../core/widgets/vista_carga.dart';
import '../../autenticacion/dominio/cuenta.dart';
import '../../aulas/dominio/repositorio_aulas.dart';
import '../../comedor/logica/listado_cocina.dart';
import '../../perfil/dominio/repositorio_estudiantes.dart';
import '../dominio/repositorio_tareas_centro.dart';
import '../dominio/tarea_centro.dart';
import '../logica/otras_tareas_controladores.dart';
import 'pantallas_otras_tareas_estudiante.dart' show paraElDia;

/// «Otras tareas» para el tutor del centro y la administración (HU-33,
/// HU-35): crear, cambiar y quitar tareas (T-150, T-151), nombrar a su
/// encargado (T-142, T-152), revisar y corregir quién va cada día (T-153) y
/// hacer peticiones, como las de reprografía (T-143).
class PantallaOtrasTareasGestion extends StatefulWidget {
  const PantallaOtrasTareasGestion({super.key, required this.cuenta});

  final Cuenta cuenta;

  @override
  State<PantallaOtrasTareasGestion> createState() =>
      _PantallaOtrasTareasGestionState();
}

class _PantallaOtrasTareasGestionState
    extends State<PantallaOtrasTareasGestion> {
  late final GestionTareasCentroControlador _panel;
  ListaTareaCentroControlador? _lista;
  PeticionesControlador? _peticiones;
  DateTime _fecha = CalculosComedor.proximoDiaDeComedor(DateTime.now());

  @override
  void initState() {
    super.initState();
    _panel = GestionTareasCentroControlador(
      repositorio: context.read<RepositorioTareasCentro>(),
      estudiantes: context.read<RepositorioEstudiantes>(),
      aulas: context.read<RepositorioAulas>(),
    );
    unawaited(_cargar());
  }

  Future<void> _cargar() async {
    await _panel.cargar();
    _crearDetalle();
  }

  /// Vuelve a crear la lista y las peticiones al cambiar de tarea o de día.
  void _crearDetalle() {
    final tarea = _panel.elegida;
    _lista?.dispose();
    _peticiones?.dispose();
    _lista = tarea == null
        ? null
        : ListaTareaCentroControlador(
            repositorio: context.read<RepositorioTareasCentro>(),
            estudiantes: context.read<RepositorioEstudiantes>(),
            aulas: context.read<RepositorioAulas>(),
            tarea: tarea,
            fecha: _fecha,
            idActor: widget.cuenta.id,
          );
    _peticiones = tarea == null || !tarea.conPeticiones
        ? null
        : PeticionesControlador(
            repositorio: context.read<RepositorioTareasCentro>(),
            tarea: tarea,
            idActor: widget.cuenta.id,
            nombreActor: widget.cuenta.nombre,
          );
    unawaited(_lista?.cargar());
    unawaited(_peticiones?.cargar());
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _lista?.dispose();
    _peticiones?.dispose();
    _panel.dispose();
    super.dispose();
  }

  void _avisar(String? mensaje) {
    if (mensaje != null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(mensaje)));
    }
  }

  Future<void> _editar([TareaCentro? tarea]) async {
    final resultado = await showDialog<_DatosTarea>(
      context: context,
      builder: (_) => _DialogoTarea(tarea: tarea),
    );
    if (resultado != null) {
      final error = tarea == null
          ? await _panel.crear(
              nombre: resultado.nombre,
              pictograma: resultado.pictograma,
              color: resultado.color,
              conPeticiones: resultado.conPeticiones,
            )
          : await _panel.actualizar(
              tarea.copyWith(
                nombre: resultado.nombre.trim(),
                pictograma: resultado.pictograma,
                color: resultado.color,
                conPeticiones: resultado.conPeticiones,
              ),
            );
      _avisar(error);
      if (error == null) _crearDetalle();
    }
  }

  Future<void> _eliminar(TareaCentro tarea) async {
    final confirmado = await mostrarDialogoConfirmacion(
      context,
      titulo: '¿Quitar «${tarea.nombre}»?',
      mensaje: 'Los alumnos dejarán de verla en «Otras tareas».',
      textoConfirmar: 'Sí, quitar',
    );
    if (confirmado) {
      _avisar(await _panel.eliminar(tarea));
      _crearDetalle();
    }
  }

  Future<void> _elegirFecha() async {
    final elegida = await showDatePicker(
      context: context,
      initialDate: _fecha,
      firstDate: DateTime(2026),
      lastDate: DateTime(2030),
      selectableDayPredicate: CalculosComedor.esDiaDeComedor,
    );
    if (elegida != null) {
      _fecha = elegida;
      _crearDetalle();
    }
  }

  @override
  Widget build(BuildContext context) {
    return PantallaGestion(
      titulo: 'Otras tareas',
      acciones: [
        Padding(
          padding: const EdgeInsets.only(right: 12),
          child: FilledButton.icon(
            onPressed: _editar,
            icon: const Icon(Icons.add_rounded),
            label: const Text('Nueva tarea'),
          ),
        ),
      ],
      cuerpo: VistaCarga<List<TareaCentro>>(
        controlador: _panel,
        constructor: (context, tareas) {
          final elegida = _panel.elegida;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final tarea in tareas)
                    ChoiceChip(
                      avatar: Pictograma(recurso: tarea.pictograma, tamano: 28),
                      label: Text(tarea.nombre),
                      selected: tarea.id == elegida?.id,
                      onSelected: (_) {
                        _panel.elegir(tarea);
                        _crearDetalle();
                      },
                    ),
                ],
              ),
              if (elegida != null) ...[
                const SizedBox(height: Dimensiones.espaciadoPequeno),
                Wrap(
                  spacing: 8,
                  children: [
                    OutlinedButton.icon(
                      onPressed: () => _editar(elegida),
                      icon: const Icon(Icons.edit_rounded),
                      label: const Text('Cambiar nombre o dibujo'),
                    ),
                    if (!elegida.esReprografia)
                      OutlinedButton.icon(
                        onPressed: () => _eliminar(elegida),
                        icon: const Icon(Icons.delete_rounded),
                        label: const Text('Quitar tarea'),
                      ),
                  ],
                ),
                TituloSeccion(
                  'Encargado de ${elegida.nombre}',
                  descripcion: elegida.conPeticiones
                      ? 'Un alumno para todo el centro: hace los encargos.'
                      : 'Un alumno para todo el centro: consulta quién va '
                            'cada día.',
                ),
                DropdownButton<String?>(
                  value:
                      _panel.estudiantesCentro.any(
                        (e) => e.id == elegida.idEncargado,
                      )
                      ? elegida.idEncargado
                      : null,
                  isExpanded: true,
                  items: [
                    const DropdownMenuItem(value: null, child: Text('Nadie')),
                    for (final estudiante in _panel.estudiantesCentro)
                      DropdownMenuItem(
                        value: estudiante.id,
                        child: Text(estudiante.nombre),
                      ),
                  ],
                  onChanged: (id) async {
                    await _panel.elegirEncargado(id);
                    _crearDetalle();
                  },
                ),
                if (_peticiones case final peticiones?)
                  _Peticiones(controlador: peticiones, cuenta: widget.cuenta),
                // Las tareas con encargos (reprografía) las hace solo el
                // encargado: no hay lista de quién va.
                if (!elegida.conPeticiones) ...[
                  Row(
                    children: [
                      Expanded(
                        child: TituloSeccion(
                          'Quién va',
                          descripcion: FormatoFecha.diaCompleto(_fecha),
                        ),
                      ),
                      OutlinedButton.icon(
                        onPressed: _elegirFecha,
                        icon: const Icon(Icons.event_rounded),
                        label: const Text('Cambiar día'),
                      ),
                    ],
                  ),
                  if (_lista case final lista?) _ListaTutor(lista: lista),
                ],
              ],
            ],
          );
        },
      ),
    );
  }
}

/// Lista del día: el tutor revisa y corrige quién va (T-153).
class _ListaTutor extends StatelessWidget {
  const _ListaTutor({required this.lista});

  final ListaTareaCentroControlador lista;

  @override
  Widget build(BuildContext context) {
    return VistaCarga<List<FilaTareaCentro>>(
      controlador: lista,
      constructor: (context, filas) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            lista.sinResponder == 0
                ? 'Han respondido todos. Van ${lista.van.length}.'
                : 'Van ${lista.van.length}. Faltan ${lista.sinResponder} '
                      'por responder.',
          ),
          const SizedBox(height: Dimensiones.espaciadoPequeno),
          for (final fila in filas)
            Card(
              child: ListTile(
                title: Text(fila.estudiante.nombre),
                subtitle: Text(
                  fila.respuesta == null
                      ? 'Sin responder'
                      : 'Registrado por: ${fila.respuesta!.origen.nombre}',
                ),
                trailing: SegmentedButton<bool>(
                  emptySelectionAllowed: true,
                  segments: const [
                    ButtonSegment(value: true, label: Text('Va')),
                    ButtonSegment(value: false, label: Text('No va')),
                  ],
                  selected: {?fila.respuesta?.va},
                  onSelectionChanged: (s) => s.isEmpty
                      ? null
                      : lista.marcar(fila.estudiante, va: s.first),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Peticiones a la tarea (por ejemplo, a reprografía): el personal las
/// escribe y ve si están hechas (HU-33, T-143).
class _Peticiones extends StatefulWidget {
  const _Peticiones({required this.controlador, required this.cuenta});

  final PeticionesControlador controlador;
  final Cuenta cuenta;

  @override
  State<_Peticiones> createState() => _PeticionesState();
}

class _PeticionesState extends State<_Peticiones> {
  bool _verHechas = false;

  Future<void> _nuevo() async {
    final aulas = await context.read<RepositorioAulas>().obtenerAulas();
    if (!mounted) return;
    await showDialog<void>(
      context: context,
      builder: (_) => _DialogoEncargo(
        controlador: widget.controlador,
        aulas: [for (final a in aulas) (id: a.id, nombre: a.nombre)],
        entregarA: widget.cuenta.nombre,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final controlador = widget.controlador;
    final hoy = DateTime.now();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            const Expanded(
              child: TituloSeccion(
                'Encargos',
                descripcion:
                    'El encargado los ve en la tableta como pasos: ir a la '
                    'clase, imprimir las copias y llevárselas.',
              ),
            ),
            FilledButton.icon(
              onPressed: _nuevo,
              icon: const Icon(Icons.add_rounded),
              label: const Text('Nuevo encargo'),
            ),
          ],
        ),
        VistaCarga<List<PeticionTareaCentro>>(
          controlador: controlador,
          constructor: (context, encargos) {
            final pendientes = [
              for (final e in encargos)
                if (!e.hecha) e,
            ];
            final hechas = [
              for (final e in encargos)
                if (e.hecha) e,
            ];
            final visibles = _verHechas ? hechas : pendientes;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Wrap(
                  spacing: 8,
                  children: [
                    ChoiceChip(
                      label: Text('Pendientes (${pendientes.length})'),
                      selected: !_verHechas,
                      onSelected: (_) => setState(() => _verHechas = false),
                    ),
                    ChoiceChip(
                      label: Text('Hechos (${hechas.length})'),
                      selected: _verHechas,
                      onSelected: (_) => setState(() => _verHechas = true),
                    ),
                  ],
                ),
                const SizedBox(height: Dimensiones.espaciadoPequeno),
                if (visibles.isEmpty)
                  Text(
                    _verHechas
                        ? 'Todavía no hay encargos hechos.'
                        : 'No hay encargos pendientes.',
                  ),
                for (final encargo in visibles)
                  Card(
                    child: ListTile(
                      title: Text(encargo.texto),
                      subtitle: Text(
                        [
                          if (encargo.resumen.isNotEmpty) encargo.resumen,
                          if (encargo.paraDia case final dia?)
                            paraElDia(dia, hoy),
                          if (encargo.observaciones.isNotEmpty)
                            encargo.observaciones,
                        ].join(' · '),
                      ),
                      trailing: Wrap(
                        spacing: 8,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Chip(
                            label: Text(encargo.hecha ? 'Hecho' : 'Pendiente'),
                          ),
                          TextButton(
                            onPressed: () => controlador.marcar(
                              encargo,
                              hecha: !encargo.hecha,
                            ),
                            child: Text(
                              encargo.hecha
                                  ? 'Volver a pendiente'
                                  : 'Marcar hecho',
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }
}

/// Nuevo encargo (boceto 09): qué hay que copiar, los tres pasos que verá
/// el encargado (clase, copias y a quién llevárselas), el día y
/// observaciones.
class _DialogoEncargo extends StatefulWidget {
  const _DialogoEncargo({
    required this.controlador,
    required this.aulas,
    required this.entregarA,
  });

  final PeticionesControlador controlador;
  final List<({String id, String nombre})> aulas;
  final String entregarA;

  @override
  State<_DialogoEncargo> createState() => _DialogoEncargoState();
}

class _DialogoEncargoState extends State<_DialogoEncargo> {
  final _texto = TextEditingController();
  final _copias = TextEditingController();
  late final _entregarA = TextEditingController(text: widget.entregarA);
  final _observaciones = TextEditingController();
  String? _idAula;
  DateTime? _dia;
  String? _error;
  bool _guardando = false;

  @override
  void dispose() {
    _texto.dispose();
    _copias.dispose();
    _entregarA.dispose();
    _observaciones.dispose();
    super.dispose();
  }

  Future<void> _elegirDia() async {
    final ahora = DateTime.now();
    final elegido = await showDatePicker(
      context: context,
      initialDate: _dia ?? CalculosComedor.proximoDiaDeComedor(ahora),
      firstDate: DateTime(ahora.year, ahora.month, ahora.day),
      lastDate: DateTime(ahora.year + 1),
    );
    if (elegido != null) setState(() => _dia = elegido);
  }

  Future<void> _guardar() async {
    setState(() => _guardando = true);
    final aula = widget.aulas.where((a) => a.id == _idAula).firstOrNull;
    final error = await widget.controlador.crear(
      texto: _texto.text,
      idAula: aula?.id,
      nombreAula: aula?.nombre ?? '',
      copias: int.tryParse(_copias.text.trim()) ?? 0,
      entregarA: _entregarA.text,
      paraDia: _dia,
      observaciones: _observaciones.text,
    );
    if (!mounted) return;
    setState(() {
      _guardando = false;
      _error = error;
    });
    if (error == null) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final dia = _dia;
    return AlertDialog(
      title: Text('Nuevo encargo de ${widget.controlador.tarea.nombre}'),
      content: SizedBox(
        width: 640,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextField(
                controller: _texto,
                autofocus: true,
                decoration: const InputDecoration(
                  labelText: '¿Qué hay que copiar?',
                  hintText: 'Por ejemplo: Ficha de sumas',
                ),
              ),
              const SizedBox(height: Dimensiones.espaciado),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      initialValue: _idAula,
                      decoration: const InputDecoration(
                        labelText: '1. Ve a la clase',
                      ),
                      items: [
                        for (final aula in widget.aulas)
                          DropdownMenuItem(
                            value: aula.id,
                            child: Text(aula.nombre),
                          ),
                      ],
                      onChanged: (id) => setState(() => _idAula = id),
                    ),
                  ),
                  const SizedBox(width: Dimensiones.espaciado),
                  Expanded(
                    child: TextField(
                      controller: _copias,
                      keyboardType: TextInputType.number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      decoration: const InputDecoration(
                        labelText: '2. Imprime (n.º de copias)',
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: Dimensiones.espaciado),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: TextField(
                      controller: _entregarA,
                      decoration: const InputDecoration(
                        labelText: '3. Llévaselas a',
                      ),
                    ),
                  ),
                  const SizedBox(width: Dimensiones.espaciado),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _elegirDia,
                      icon: const Icon(Icons.event_rounded),
                      label: Text(
                        dia == null
                            ? 'Para el día…'
                            : 'Para el ${FormatoFecha.diaCompleto(dia)}',
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: Dimensiones.espaciadoPequeno),
              const Text('El alumno encargado verá estos tres pasos.'),
              const SizedBox(height: Dimensiones.espaciado),
              TextField(
                controller: _observaciones,
                decoration: const InputDecoration(
                  labelText: 'Observaciones',
                  hintText: 'Escribe aquí (opcional)',
                ),
              ),
              if (_error case final error?) ...[
                const SizedBox(height: Dimensiones.espaciado),
                Text(
                  error,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              ],
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancelar'),
        ),
        FilledButton(
          onPressed: _guardando ? null : _guardar,
          child: const Text('Guardar'),
        ),
      ],
    );
  }
}

typedef _DatosTarea = ({
  String nombre,
  RecursoVisual? pictograma,
  ColorPastel color,
  bool conPeticiones,
});

/// Nombre, dibujo y color de una tarea del centro (T-150, T-151).
class _DialogoTarea extends StatefulWidget {
  const _DialogoTarea({this.tarea});

  final TareaCentro? tarea;

  @override
  State<_DialogoTarea> createState() => _DialogoTareaState();
}

class _DialogoTareaState extends State<_DialogoTarea> {
  late final _nombre = TextEditingController(text: widget.tarea?.nombre);
  late RecursoVisual? _pictograma = widget.tarea?.pictograma;
  late ColorPastel _color = widget.tarea?.color ?? ColorPastel.amarillo;
  late bool _conPeticiones = widget.tarea?.conPeticiones ?? false;

  @override
  void dispose() {
    _nombre.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.tarea == null ? 'Nueva tarea' : 'Cambiar tarea'),
      content: SizedBox(
        width: 520,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextField(
                controller: _nombre,
                autofocus: true,
                decoration: const InputDecoration(
                  labelText: 'Nombre',
                  hintText: 'Por ejemplo: Huerto',
                ),
              ),
              const SizedBox(height: Dimensiones.espaciado),
              SelectorRecursoVisual(
                recurso: _pictograma,
                textoBusquedaInicial: _nombre.text,
                alCambiar: (recurso) => setState(() => _pictograma = recurso),
              ),
              const SizedBox(height: Dimensiones.espaciado),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final color in ColorPastel.values)
                    ChoiceChip(
                      avatar: CircleAvatar(backgroundColor: color.acento),
                      label: Text(color.nombre),
                      selected: color == _color,
                      onSelected: (_) => setState(() => _color = color),
                    ),
                ],
              ),
              SwitchListTile(
                value: _conPeticiones,
                onChanged: (valor) => setState(() => _conPeticiones = valor),
                title: const Text('Recibe peticiones'),
                subtitle: const Text(
                  'El personal le pide cosas y el encargado las marca como '
                  'hechas (como reprografía).',
                ),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancelar'),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop<_DatosTarea>((
            nombre: _nombre.text,
            pictograma: _pictograma,
            color: _color,
            conPeticiones: _conPeticiones,
          )),
          child: const Text('Guardar'),
        ),
      ],
    );
  }
}
