import 'dart:async';

import 'package:flutter/material.dart';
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
                  descripcion:
                      'Un alumno para todo el centro: consulta quién va cada '
                      'día${elegida.conPeticiones ? ' y hace las peticiones' : ''}.',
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
                  _Peticiones(controlador: peticiones),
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
  const _Peticiones({required this.controlador});

  final PeticionesControlador controlador;

  @override
  State<_Peticiones> createState() => _PeticionesState();
}

class _PeticionesState extends State<_Peticiones> {
  final _texto = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _texto.dispose();
    super.dispose();
  }

  Future<void> _enviar() async {
    final error = await widget.controlador.crear(_texto.text);
    if (!mounted) return;
    setState(() => _error = error);
    if (error == null) _texto.clear();
  }

  @override
  Widget build(BuildContext context) {
    final controlador = widget.controlador;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TituloSeccion(
          'Peticiones',
          descripcion:
              'Lo que hay que hacer en ${controlador.tarea.nombre}. El '
              'encargado las marca como hechas.',
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: TextField(
                controller: _texto,
                decoration: InputDecoration(
                  labelText: 'Nueva petición',
                  hintText: 'Por ejemplo: 20 copias de la ficha de mates',
                  errorText: _error,
                ),
                onSubmitted: (_) => _enviar(),
              ),
            ),
            const SizedBox(width: Dimensiones.espaciadoPequeno),
            FilledButton.icon(
              onPressed: _enviar,
              icon: const Icon(Icons.send_rounded),
              label: const Text('Pedir'),
            ),
          ],
        ),
        const SizedBox(height: Dimensiones.espaciadoPequeno),
        VistaCarga<List<PeticionTareaCentro>>(
          controlador: controlador,
          constructor: (context, peticiones) => peticiones.isEmpty
              ? const Text('Todavía no hay peticiones.')
              : Column(
                  children: [
                    for (final peticion in peticiones)
                      CheckboxListTile(
                        value: peticion.hecha,
                        title: Text(peticion.texto),
                        subtitle: Text(
                          [
                            if (peticion.nombreSolicitante.isNotEmpty)
                              'Pedida por ${peticion.nombreSolicitante}',
                            FormatoFecha.diaCompleto(peticion.creadaEn),
                            peticion.hecha ? 'Hecha' : 'Pendiente',
                          ].join(' · '),
                        ),
                        onChanged: (hecha) =>
                            controlador.marcar(peticion, hecha: hecha ?? false),
                      ),
                  ],
                ),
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
