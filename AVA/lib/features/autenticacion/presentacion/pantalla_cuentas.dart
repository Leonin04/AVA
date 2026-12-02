import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/constantes/dimensiones.dart';
import '../../../core/widgets/dialogo_confirmacion.dart';
import '../../../core/widgets/pantalla_gestion.dart';
import '../../../core/widgets/vista_carga.dart';
import '../../aulas/dominio/ficha_aula.dart';
import '../../aulas/dominio/repositorio_aulas.dart';
import '../../perfil/dominio/repositorio_estudiantes.dart';
import '../dominio/clave_acceso.dart';
import '../dominio/cuenta.dart';
import '../dominio/pictograma_clave.dart';
import '../dominio/repositorio_autenticacion.dart';
import '../dominio/repositorio_cuentas.dart';
import '../dominio/rol.dart';
import '../logica/gestion_cuentas_controlador.dart';
import '../logica/sesion_controlador.dart';
import 'widgets/aviso_error.dart';
import 'widgets/editor_clave.dart';
import 'widgets/editor_pictogramas_acceso.dart';

/// Lista de cuentas con su rol, para crearlas y editarlas (HU-01 a HU-03).
/// Solo para la administración.
class PantallaCuentas extends StatefulWidget {
  const PantallaCuentas({super.key});

  @override
  State<PantallaCuentas> createState() => _PantallaCuentasState();
}

class _PantallaCuentasState extends State<PantallaCuentas> {
  late final GestionCuentasControlador _controlador;

  @override
  void initState() {
    super.initState();
    _controlador = GestionCuentasControlador(
      cuentas: context.read<RepositorioCuentas>(),
      autenticacion: context.read<RepositorioAutenticacion>(),
      estudiantes: context.read<RepositorioEstudiantes>(),
      aulas: context.read<RepositorioAulas>(),
    );
    unawaited(_controlador.cargar());
  }

  @override
  void dispose() {
    _controlador.dispose();
    super.dispose();
  }

  Future<void> _abrirFormulario([Cuenta? cuenta]) async {
    final aulas = await _controlador.aulas();
    if (!mounted) return;
    final guardada = await showDialog<bool>(
      context: context,
      builder: (_) => Dialog.fullscreen(
        child: _FormularioCuenta(
          controlador: _controlador,
          cuenta: cuenta,
          aulas: aulas,
        ),
      ),
    );
    if (guardada == true && mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Cuenta guardada.')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return PantallaGestion(
      titulo: 'Cuentas',
      desplazable: false,
      botonFlotante: FloatingActionButton.extended(
        onPressed: _abrirFormulario,
        icon: const Icon(Icons.person_add_rounded),
        label: const Text('Nueva cuenta'),
      ),
      cuerpo: VistaCarga<List<Cuenta>>(
        controlador: _controlador,
        constructor: (context, cuentas) => ListView.separated(
          padding: const EdgeInsets.only(bottom: 96),
          itemCount: cuentas.length,
          separatorBuilder: (_, __) => const SizedBox(height: 8),
          itemBuilder: (context, i) {
            final cuenta = cuentas[i];
            return Card(
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 8,
                ),
                leading: Icon(_icono(cuenta.rol), size: 36),
                title: Text(
                  cuenta.nombre,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                subtitle: Text(
                  [
                    cuenta.email ?? 'Usuario: ${cuenta.usuario ?? cuenta.id}',
                    if (!cuenta.activa) _textoDesactivada(cuenta),
                  ].join('\n'),
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Chip(label: Text(cuenta.rol.nombre)),
                    if (!cuenta.activa) ...[
                      const SizedBox(width: 8),
                      const Chip(
                        avatar: Icon(Icons.block_rounded),
                        label: Text('Desactivada'),
                      ),
                    ],
                    const SizedBox(width: 8),
                    IconButton(
                      tooltip: 'Editar ${cuenta.nombre}',
                      onPressed: () => _abrirFormulario(cuenta),
                      icon: const Icon(Icons.edit_rounded),
                    ),
                    TextButton.icon(
                      onPressed: () => _cambiarActivacion(cuenta),
                      icon: Icon(
                        cuenta.activa
                            ? Icons.person_off_rounded
                            : Icons.person_rounded,
                      ),
                      label: Text(cuenta.activa ? 'Desactivar' : 'Reactivar'),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  /// Desactiva o reactiva una cuenta tras confirmarlo (HU-13).
  Future<void> _cambiarActivacion(Cuenta cuenta) async {
    final activar = !cuenta.activa;
    final avisos = ScaffoldMessenger.of(context);
    final idCuentaActual = context.read<SesionControlador>().cuenta?.id ?? '';
    final confirmado = await mostrarDialogoConfirmacion(
      context,
      titulo: activar
          ? '¿Reactivar la cuenta de ${cuenta.nombre}?'
          : '¿Desactivar la cuenta de ${cuenta.nombre}?',
      mensaje: activar
          ? 'Podrá volver a entrar en AVA.'
          : 'No podrá entrar en AVA. Sus datos, tareas e historial se '
                'conservan y se puede reactivar cuando quieras.',
      textoConfirmar: activar ? 'Reactivar' : 'Desactivar',
      textoCancelar: 'Cancelar',
    );
    if (confirmado && mounted) {
      final error = await _controlador.cambiarActivacion(
        cuenta,
        activa: activar,
        idCuentaActual: idCuentaActual,
      );
      avisos.showSnackBar(
        SnackBar(
          content: Text(
            error ?? (activar ? 'Cuenta reactivada.' : 'Cuenta desactivada.'),
          ),
        ),
      );
    }
  }

  static String _textoDesactivada(Cuenta cuenta) {
    final fecha = cuenta.desactivadaEn;
    return fecha == null
        ? 'Desactivada'
        : 'Desactivada el ${fecha.day}/${fecha.month}/${fecha.year}';
  }

  static IconData _icono(Rol rol) => switch (rol) {
    Rol.administrador => Icons.admin_panel_settings_rounded,
    Rol.tutor => Icons.school_rounded,
    Rol.estudiante => Icons.face_rounded,
  };
}

class _FormularioCuenta extends StatefulWidget {
  const _FormularioCuenta({
    required this.controlador,
    required this.cuenta,
    required this.aulas,
  });

  final GestionCuentasControlador controlador;
  final Cuenta? cuenta;
  final List<Aula> aulas;

  @override
  State<_FormularioCuenta> createState() => _FormularioCuentaState();
}

class _FormularioCuentaState extends State<_FormularioCuenta> {
  final _formulario = GlobalKey<FormState>();
  late final _usuario = TextEditingController(
    text: widget.cuenta?.usuario ?? widget.cuenta?.id,
  );
  late final _nombre = TextEditingController(text: widget.cuenta?.nombre);
  late final _email = TextEditingController(text: widget.cuenta?.email);
  final _contrasena = TextEditingController();
  late Rol _rol = widget.cuenta?.rol ?? Rol.tutor;
  late bool _esFamiliar = widget.cuenta?.esFamiliar ?? false;
  String? _idAula;
  ClaveAcceso? _claveEstudiante;
  Map<PictogramaClave, PictogramaPersonalizado> _pictogramasAcceso = const {};
  String? _error;
  bool _guardando = false;

  bool get _esNueva => widget.cuenta == null;

  @override
  void initState() {
    super.initState();
    if (!_esNueva && _rol == Rol.estudiante) {
      unawaited(_cargarPictogramasEstudiante());
    }
  }

  Future<void> _cargarPictogramasEstudiante() async {
    final estudiante = await widget.controlador.obtenerEstudiante(
      widget.cuenta!.id,
    );
    if (!mounted || estudiante == null) return;
    setState(() => _pictogramasAcceso = estudiante.pictogramasAcceso);
  }

  @override
  void dispose() {
    _usuario.dispose();
    _nombre.dispose();
    _email.dispose();
    _contrasena.dispose();
    super.dispose();
  }

  /// Roles que se pueden elegir. Una cuenta de estudiante no cambia de rol,
  /// porque tiene un perfil y una agenda asociados; las de gestión pueden
  /// pasar de tutor a administrador y al revés.
  List<Rol> get _rolesPosibles {
    final cuenta = widget.cuenta;
    if (cuenta == null) return Rol.values;
    if (cuenta.rol == Rol.estudiante) return const [Rol.estudiante];
    return const [Rol.administrador, Rol.tutor];
  }

  Future<void> _guardar() async {
    if (!(_formulario.currentState?.validate() ?? false)) return;

    final clave = _rol == Rol.estudiante
        ? _claveEstudiante
        : (_contrasena.text.isEmpty ? null : ClaveContrasena(_contrasena.text));
    if (_esNueva && clave == null) {
      setState(
        () => _error = _rol == Rol.estudiante
            ? 'Elige la clave de acceso del alumno.'
            : 'Escribe una contraseña.',
      );
      return;
    }

    setState(() {
      _guardando = true;
      _error = null;
    });
    final esEstudiante = _rol == Rol.estudiante;
    final usuario = _usuario.text.trim().toLowerCase();
    final cuenta = Cuenta(
      // En las cuentas nuevas de tutores y administración el identificador
      // lo asigna el repositorio (en Firebase, el uid).
      id: widget.cuenta?.id ?? (esEstudiante ? usuario : ''),
      nombre: _nombre.text.trim(),
      rol: _rol,
      email: esEstudiante || _email.text.trim().isEmpty
          ? null
          : _email.text.trim(),
      usuario: esEstudiante ? usuario : null,
      esFamiliar: _rol == Rol.tutor && _esFamiliar,
    );

    final error = _esNueva
        ? await widget.controlador.crear(
            cuenta: cuenta,
            clave: clave!,
            idAula: _idAula,
            pictogramasAcceso: esEstudiante ? _pictogramasAcceso : const {},
          )
        : await widget.controlador.actualizar(
            cuenta,
            nuevaClave: clave,
            pictogramasAcceso: esEstudiante ? _pictogramasAcceso : null,
          );
    if (!mounted) return;
    setState(() {
      _guardando = false;
      _error = error;
    });
    if (error == null) Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.controlador;

    return Scaffold(
      appBar: AppBar(
        title: Text(_esNueva ? 'Nueva cuenta' : 'Editar cuenta'),
        leading: IconButton(
          tooltip: 'Cerrar sin guardar',
          onPressed: () => Navigator.of(context).pop(false),
          icon: const Icon(Icons.close_rounded),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: FilledButton.icon(
              onPressed: _guardando ? null : _guardar,
              icon: const Icon(Icons.save_rounded),
              label: const Text('Guardar'),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(Dimensiones.espaciado),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: Form(
              key: _formulario,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const TituloSeccion('Rol'),
                  SegmentedButton<Rol>(
                    segments: [
                      for (final rol in _rolesPosibles)
                        ButtonSegment(value: rol, label: Text(rol.nombre)),
                    ],
                    selected: {_rol},
                    onSelectionChanged: (s) => setState(() => _rol = s.first),
                  ),
                  if (_rol == Rol.tutor) ...[
                    const SizedBox(height: Dimensiones.espaciado),
                    SegmentedButton<bool>(
                      segments: const [
                        ButtonSegment(
                          value: false,
                          label: Text('Tutor del centro'),
                        ),
                        ButtonSegment(value: true, label: Text('Familiar')),
                      ],
                      selected: {_esFamiliar},
                      onSelectionChanged: (s) =>
                          setState(() => _esFamiliar = s.first),
                    ),
                  ],
                  const TituloSeccion('Datos'),
                  TextFormField(
                    controller: _nombre,
                    decoration: const InputDecoration(labelText: 'Nombre'),
                    validator: c.validarNombre,
                  ),
                  if (_rol == Rol.estudiante) ...[
                    const SizedBox(height: Dimensiones.espaciado),
                    TextFormField(
                      controller: _usuario,
                      enabled: _esNueva,
                      decoration: const InputDecoration(
                        labelText: 'Usuario (no se puede cambiar después)',
                        helperText:
                            'El alumno no lo escribe: sirve para '
                            'crear su cuenta.',
                      ),
                      validator: c.validarUsuario,
                    ),
                  ] else ...[
                    const SizedBox(height: Dimensiones.espaciado),
                    TextFormField(
                      controller: _email,
                      enabled: _esNueva,
                      keyboardType: TextInputType.emailAddress,
                      decoration: const InputDecoration(
                        labelText: 'Correo (con él se entra en AVA)',
                      ),
                      validator: (v) => c.validarEmail(v, rol: _rol),
                    ),
                    if (_esNueva) ...[
                      const SizedBox(height: Dimensiones.espaciado),
                      TextFormField(
                        controller: _contrasena,
                        obscureText: true,
                        decoration: const InputDecoration(
                          labelText: 'Contraseña inicial',
                          helperText:
                              'Después, cada persona puede cambiarla '
                              'con «¿Has olvidado la contraseña?».',
                        ),
                        validator: (v) =>
                            c.validarContrasena(v, obligatoria: true),
                      ),
                    ],
                  ],
                  if (_rol == Rol.estudiante && _esNueva) ...[
                    const TituloSeccion('Aula'),
                    DropdownButtonFormField<String?>(
                      initialValue: _idAula,
                      decoration: const InputDecoration(labelText: 'Aula'),
                      items: [
                        const DropdownMenuItem(
                          value: null,
                          child: Text('Sin aula'),
                        ),
                        for (final aula in widget.aulas)
                          DropdownMenuItem(
                            value: aula.id,
                            child: Text(aula.nombre),
                          ),
                      ],
                      onChanged: (id) => setState(() => _idAula = id),
                    ),
                  ],
                  if (_rol == Rol.estudiante) ...[
                    const TituloSeccion(
                      'Pictogramas de inicio de sesión',
                      descripcion:
                          'Opcional: sustituye cualquiera de los 6 dibujos '
                          'por otro de ARASAAC.',
                    ),
                    EditorPictogramasAcceso(
                      pictogramas: _pictogramasAcceso,
                      alCambiar: (p) => setState(() => _pictogramasAcceso = p),
                    ),
                    TituloSeccion(
                      'Clave de acceso',
                      descripcion: _esNueva
                          ? null
                          : 'Déjala vacía para no cambiarla. También se '
                                'puede cambiar desde la ficha del alumno.',
                    ),
                    EditorClave(
                      pictogramasAcceso: _pictogramasAcceso,
                      alCambiar: (clave) => _claveEstudiante = clave,
                    ),
                  ],
                  if (_error case final mensaje?) ...[
                    const SizedBox(height: Dimensiones.espaciado),
                    AvisoError(mensaje: mensaje),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
