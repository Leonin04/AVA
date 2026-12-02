import 'package:flutter/material.dart';

import '../../../../core/constantes/dimensiones.dart';
import '../../../../core/modelos/recurso_visual.dart';
import '../../../../core/widgets/pictograma.dart';
import '../../../../core/widgets/selector_recurso_visual.dart';
import '../../dominio/pictograma_clave.dart';

/// Editor de los 6 pictogramas que ve un alumno al iniciar sesión (HU-09).
///
/// Permite cambiar cualquiera de los 6 huecos por otro pictograma de ARASAAC
/// manteniendo el orden secreto de su clave.
class EditorPictogramasAcceso extends StatelessWidget {
  const EditorPictogramasAcceso({
    super.key,
    required this.pictogramas,
    required this.alCambiar,
  });

  final Map<PictogramaClave, PictogramaPersonalizado> pictogramas;
  final ValueChanged<Map<PictogramaClave, PictogramaPersonalizado>> alCambiar;

  bool _enOtroHueco(PictogramaClave actual, int idArasaac) {
    for (final otro in PictogramaClave.values) {
      if (otro == actual) continue;
      final recurso = otro.pictogramaPara(pictogramas);
      if (recurso is PictogramaArasaac && recurso.id == idArasaac) {
        return true;
      }
    }
    return false;
  }

  static String _capitalizar(String texto) {
    final limpio = texto.trim();
    if (limpio.isEmpty) return '';
    return limpio[0].toUpperCase() + limpio.substring(1);
  }

  Future<void> _cambiar(BuildContext context, PictogramaClave hueco) async {
    final avisos = ScaffoldMessenger.of(context);
    final elegido = await mostrarBuscadorArasaac(
      context,
      textoInicial: hueco.nombrePara(pictogramas),
    );
    if (!context.mounted || elegido == null) return;

    final idNuevo = elegido.pictograma.id;
    if (_enOtroHueco(hueco, idNuevo)) {
      avisos.showSnackBar(
        const SnackBar(
          content: Text(
            'Ese pictograma ya está en otro hueco. Elige uno distinto.',
          ),
        ),
      );
      return;
    }

    final nombre = _capitalizar(elegido.palabra);
    alCambiar({
      ...pictogramas,
      hueco: PictogramaPersonalizado(
        nombre: nombre.isEmpty ? hueco.nombre : nombre,
        idArasaac: idNuevo,
      ),
    });
  }

  void _restaurar(PictogramaClave hueco) {
    final copia = Map<PictogramaClave, PictogramaPersonalizado>.of(pictogramas)
      ..remove(hueco);
    alCambiar(Map.unmodifiable(copia));
  }

  @override
  Widget build(BuildContext context) {
    final textos = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            for (final hueco in PictogramaClave.values)
              SizedBox(
                width: 170,
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Pictograma(
                          recurso: hueco.pictogramaPara(pictogramas),
                          tamano: 64,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          hueco.nombrePara(pictogramas),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: textos.titleMedium,
                        ),
                        const SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            OutlinedButton(
                              onPressed: () => _cambiar(context, hueco),
                              child: const Text('Cambiar'),
                            ),
                            if (pictogramas.containsKey(hueco))
                              IconButton(
                                tooltip: 'Volver a ${hueco.nombre}',
                                onPressed: () => _restaurar(hueco),
                                icon: const Icon(Icons.restore_rounded),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
        if (pictogramas.isNotEmpty) ...[
          const SizedBox(height: Dimensiones.espaciadoPequeno),
          TextButton.icon(
            onPressed: () => alCambiar(const {}),
            icon: const Icon(Icons.restore_rounded),
            label: const Text('Restaurar todos'),
          ),
        ],
      ],
    );
  }
}
