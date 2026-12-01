import 'dart:async';

import 'package:flutter/material.dart';

import '../../../../core/constantes/dimensiones.dart';
import '../../../../core/constantes/paleta.dart';
import '../../../../core/tema/ajustes_interfaz.dart';
import '../../dominio/tarea_agenda.dart';
import '../../logica/tiempo_restante.dart';

/// Progreso de una tarea mientras se hace: una barra que se va llenando en
/// tiempo real durante lo que dura la tarea, desde que se empieza ([desde])
/// o, si no se sabe, desde su hora de inicio. Con el temporizador
/// del tutor (HU-22, [conTiempo]) también dice el tiempo que queda. Se
/// actualiza cada segundo y, al acabar el tiempo, lo dice sin alarmas ni
/// sonidos bruscos (RNF-11).
class TemporizadorTarea extends StatefulWidget {
  const TemporizadorTarea({
    super.key,
    required this.tarea,
    this.desde,
    this.conTiempo = true,
    this.reloj,
  });

  final Tarea tarea;

  /// Momento en que el estudiante la ha empezado, o `null` si no se sabe.
  final DateTime? desde;

  /// Muestra también el tiempo que queda en palabras (HU-22).
  final bool conTiempo;

  /// Permite fijar la hora en las pruebas.
  final DateTime Function()? reloj;

  @override
  State<TemporizadorTarea> createState() => _TemporizadorTareaState();
}

class _TemporizadorTareaState extends State<TemporizadorTarea> {
  Timer? _cada1s;

  DateTime _ahora() => (widget.reloj ?? DateTime.now)();

  @override
  void initState() {
    super.initState();
    _cada1s = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _cada1s?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tarea = widget.tarea;
    final inicio = widget.desde ?? tarea.inicio;
    final tiempo = TiempoRestante.en(
      _ahora(),
      inicio,
      inicio.add(tarea.fin.difference(tarea.inicio)),
    );
    final estilo = AjustesInterfaz.of(context).estiloDe(ColorPastel.amarillo);
    final progreso = 1 - tiempo.fraccion;
    final porcentaje = (progreso * 100).round();

    return Semantics(
      label: widget.conTiempo
          ? 'Progreso de la tarea: $porcentaje por ciento. ${tiempo.texto}'
          : 'Progreso de la tarea: $porcentaje por ciento',
      excludeSemantics: true,
      child: Container(
        padding: const EdgeInsets.all(Dimensiones.espaciadoPequeno),
        decoration: BoxDecoration(
          color: estilo.fondo,
          borderRadius: BorderRadius.circular(Dimensiones.radioBordePequeno),
          border: Border.all(
            color: estilo.borde,
            width: Dimensiones.grosorBorde,
          ),
        ),
        child: Row(
          children: [
            Icon(
              Icons.hourglass_bottom_rounded,
              color: estilo.acento,
              size: 36,
            ),
            const SizedBox(width: Dimensiones.espaciadoPequeno),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (widget.conTiempo) ...[
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        tiempo.texto,
                        style: Theme.of(
                          context,
                        ).textTheme.titleLarge?.copyWith(color: estilo.texto),
                      ),
                    ),
                    const SizedBox(height: 6),
                  ],
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(
                      value: progreso,
                      minHeight: 24,
                      color: estilo.acento,
                      // Fondo blanco para que se vea lo que falta.
                      backgroundColor: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
