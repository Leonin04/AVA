import 'package:flutter/material.dart';

import '../../../../core/constantes/dimensiones.dart';
import '../../../../core/utilidades/controlador_carga.dart';
import '../../../../core/widgets/dialogo_confirmacion.dart';
import '../../../../core/widgets/pantalla_gestion.dart';
import '../../../autenticacion/dominio/clave_acceso.dart';
import '../../../autenticacion/dominio/metodo_acceso.dart';
import '../../../autenticacion/dominio/pictograma_clave.dart';
import '../../../autenticacion/presentacion/widgets/editor_clave.dart';
import '../../../autenticacion/presentacion/widgets/editor_pictogramas_acceso.dart';
import '../../logica/ficha_estudiante_controlador.dart';

/// Método de acceso del alumno y su clave (HU-09). Solo la administración
/// o su profesor del centro pueden ponerle una clave nueva (HU-34, T-145).
/// La clave no se guarda en la base de datos ni en ningún registro.
class PestanaAcceso extends StatefulWidget {
  const PestanaAcceso({super.key, required this.controlador});

  final FichaEstudianteControlador controlador;

  @override
  State<PestanaAcceso> createState() => _PestanaAccesoState();
}

class _PestanaAccesoState extends State<PestanaAcceso> {
  ClaveAcceso? _clave;
  bool _guardando = false;
  late Map<PictogramaClave, PictogramaPersonalizado> _pictogramasAcceso =
      Map.of(widget.controlador.datos!.pictogramasAcceso);
  bool _guardandoPictogramas = false;

  Future<void> _guardarPictogramas() async {
    final avisos = ScaffoldMessenger.of(context);
    setState(() => _guardandoPictogramas = true);
    try {
      await widget.controlador.guardarPictogramasAcceso(_pictogramasAcceso);
      avisos.showSnackBar(
        const SnackBar(content: Text('Pictogramas de acceso guardados.')),
      );
    } on ErrorConMensaje catch (error) {
      avisos.showSnackBar(SnackBar(content: Text(error.mensaje)));
    } finally {
      if (mounted) setState(() => _guardandoPictogramas = false);
    }
  }

  Future<void> _guardar() async {
    final clave = _clave;
    final avisos = ScaffoldMessenger.of(context);
    if (clave == null) {
      avisos.showSnackBar(
        const SnackBar(content: Text('La clave todavía no está completa.')),
      );
      return;
    }

    final nombre = widget.controlador.datos?.nombre ?? 'el alumno';
    final confirmado = await mostrarDialogoConfirmacion(
      context,
      titulo: '¿Cambiar la clave de $nombre?',
      mensaje: 'A partir de ahora entrará con la clave nueva.',
      textoConfirmar: 'Sí, cambiar',
    );
    if (!confirmado) return;

    setState(() => _guardando = true);
    try {
      await widget.controlador.guardarAcceso(clave);
      avisos.showSnackBar(
        SnackBar(content: Text('Clave cambiada. $nombre ya puede entrar.')),
      );
    } on ErrorConMensaje catch (error) {
      avisos.showSnackBar(SnackBar(content: Text(error.mensaje)));
    } finally {
      if (mounted) setState(() => _guardando = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final estudiante = widget.controlador.datos!;

    if (!widget.controlador.puedeCambiarClave) {
      return TituloSeccion(
        'Método actual: ${estudiante.metodoAcceso.nombre}',
        descripcion:
            'Solo la administración o su profesor del centro pueden '
            'cambiar la clave del alumno.',
      );
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: Dimensiones.espaciado * 2),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (estudiante.metodoAcceso is AccesoConPictogramas) ...[
            const TituloSeccion(
              'Pictogramas de inicio de sesión',
              descripcion:
                  'Cambia cualquiera de los 6 dibujos que ve el alumno al '
                  'entrar por otro de ARASAAC. Su orden secreto se mantiene '
                  'igual.',
            ),
            EditorPictogramasAcceso(
              pictogramas: _pictogramasAcceso,
              alCambiar: (p) => setState(() => _pictogramasAcceso = p),
            ),
            const SizedBox(height: Dimensiones.espaciado),
            Align(
              alignment: Alignment.centerRight,
              child: FilledButton.icon(
                onPressed: _guardandoPictogramas ? null : _guardarPictogramas,
                icon: const Icon(Icons.save_rounded),
                label: const Text('Guardar pictogramas'),
              ),
            ),
            const SizedBox(height: Dimensiones.espaciado),
            const Divider(),
          ],
          TituloSeccion(
            'Método actual: ${estudiante.metodoAcceso.nombre}',
            descripcion:
                'Elige el método que mejor se adapta al alumno y '
                'escribe o toca su clave nueva.',
          ),
          EditorClave(
            metodoInicial: estudiante.metodoAcceso,
            pictogramasAcceso: _pictogramasAcceso,
            alCambiar: (clave) => _clave = clave,
          ),
          const SizedBox(height: Dimensiones.espaciado),
          Align(
            alignment: Alignment.centerRight,
            child: FilledButton.icon(
              onPressed: _guardando ? null : _guardar,
              icon: const Icon(Icons.save_rounded),
              label: const Text('Cambiar la clave'),
            ),
          ),
        ],
      ),
    );
  }
}
