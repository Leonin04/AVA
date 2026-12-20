import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../core/constantes/dimensiones.dart';
import '../../../core/constantes/paleta.dart';
import '../../../core/constantes/pictogramas.dart';
import '../../../core/utilidades/formato_fecha.dart';
import '../../../core/utilidades/medida_texto.dart';
import '../../../core/widgets/barra_paginas.dart';
import '../../../core/widgets/boton_accesible.dart';
import '../../../core/widgets/mensaje_informativo.dart';
import '../../../core/widgets/pantalla_estudiante.dart';
import '../../../core/widgets/vista_carga.dart';
import '../../perfil/dominio/perfil_estudiante.dart';
import '../../tareas/dominio/tarea_agenda.dart';
import '../logica/calculos_agenda.dart';
import 'widgets/boton_tarea.dart';
import 'widgets/estado_agenda_mixin.dart';

/// Agenda de un día (HU-09, T-156): las tareas en fila, de izquierda a
/// derecha y por orden de hora, igual que cada día de la vista semanal. Se
/// distinguen la tarea de ahora y la de después (HU-10). Si no caben con un
/// tamaño legible, se pasa a las siguientes con las flechas laterales.
class PantallaAgendaDiaria extends StatefulWidget {
  const PantallaAgendaDiaria({super.key, required this.estudiante, this.dia});

  final Estudiante estudiante;

  /// Día a mostrar. Si es `null`, hoy.
  final DateTime? dia;

  /// Cuántas tareas caben por página en [ancho] con la letra a escala
  /// [escalaTexto], sin pasar de [total].
  static int tareasPorPagina({
    required int total,
    required double ancho,
    required double escalaTexto,
  }) {
    final anchoMinimo = 220 * escalaTexto.clamp(1.0, 2.0);
    return ((ancho + _separacion) / (anchoMinimo + _separacion)).floor().clamp(
      1,
      math.max(1, total),
    );
  }

  static const _separacion = Dimensiones.espaciadoPequeno;

  @override
  State<PantallaAgendaDiaria> createState() => _PantallaAgendaDiariaState();
}

class _PantallaAgendaDiariaState extends State<PantallaAgendaDiaria>
    with EstadoAgendaMixin {
  int _pagina = 0;

  @override
  String get idEstudiante => widget.estudiante.id;

  @override
  DateTime? get diaReferencia => widget.dia;

  DateTime get _dia => widget.dia ?? agenda.ahora;

  DestacadoTarea _destacado(Tarea tarea) => switch (tarea.id) {
    final id when id == agenda.tareaActual?.id => DestacadoTarea.ahora,
    final id when id == agenda.siguienteTarea?.id => DestacadoTarea.despues,
    _ => DestacadoTarea.ninguno,
  };

  Widget _fila(BuildContext context, List<Tarea> tareas) {
    final area = PantallaEstudiante.areaCuerpo(context);
    final escala = MediaQuery.textScalerOf(context);
    int porPaginaEn(double ancho) => PantallaAgendaDiaria.tareasPorPagina(
      total: tareas.length,
      ancho: ancho,
      escalaTexto: escala.scale(1),
    );
    final completo = porPaginaEn(area.width);
    final paginar = tareas.length > completo;
    final ancho = paginar
        ? area.width - ConFlechasLaterales.anchoReservado
        : area.width;
    final porPagina = paginar ? porPaginaEn(ancho) : completo;
    final totalPaginas = (tareas.length / porPagina).ceil();
    final pagina = _pagina.clamp(0, totalPaginas - 1);
    const separacion = PantallaAgendaDiaria._separacion;
    final anchoTarjeta = (ancho - separacion * (porPagina - 1)) / porPagina;
    final altoTarjeta = math.min(area.height, 420 * escala.scale(1));

    final estilo = Theme.of(context).textTheme.titleLarge ?? const TextStyle();
    const relleno = 2 * Dimensiones.rellenoCompacto;
    final tamanoTexto = MedidaTexto.tamanoComun(
      tarjetas: [
        for (final tarea in tareas)
          BotonTarea.textos(tarea, destacado: _destacado(tarea)),
      ],
      estilo: estilo,
      escala: escala,
      ancho: anchoTarjeta - relleno,
      alto: altoTarjeta / 2 - relleno,
      maximo: estilo.fontSize ?? 22,
    );
    final visibles = tareas.skip(pagina * porPagina).take(porPagina).toList();

    // Los huecos se mantienen en la última página para que las tarjetas no
    // cambien de tamaño.
    final fila = Center(
      child: SizedBox(
        height: altoTarjeta,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (var hueco = 0; hueco < porPagina; hueco++) ...[
              if (hueco > 0) const SizedBox(width: separacion),
              Expanded(
                child: hueco < visibles.length
                    ? BotonTarea(
                        tarea: visibles[hueco],
                        tamanoTexto: tamanoTexto,
                        disposicion: DisposicionBoton.vertical,
                        destacado: _destacado(visibles[hueco]),
                        alPulsar: () => abrirTarea(visibles[hueco]),
                      )
                    : const SizedBox.shrink(),
              ),
            ],
          ],
        ),
      ),
    );
    return paginar
        ? ConFlechasLaterales(
            pagina: pagina,
            totalPaginas: totalPaginas,
            alCambiar: (nueva) => setState(() => _pagina = nueva),
            child: fila,
          )
        : fila;
  }

  @override
  Widget build(BuildContext context) {
    final esHoy = CalculosAgenda.esMismoDia(_dia, agenda.ahora);
    final nombreDia = FormatoFecha.diaCompleto(_dia);

    return PantallaEstudiante(
      titulo: esHoy ? 'Hoy, $nombreDia' : nombreDia,
      pictograma: Pictogramas.calendario,
      icono: Icons.today_rounded,
      color: ColorPastel.paraIndice(_dia.weekday - 1),
      textoVoz: _textoVoz(esHoy, nombreDia),
      cuerpo: VistaCarga<List<Tarea>>(
        controlador: agenda,
        constructor: (context, _) {
          final tareas = agenda.tareasDelDia(_dia);
          return tareas.isEmpty
              ? const MensajeInformativo(
                  icono: Icons.event_available_rounded,
                  pictograma: Pictogramas.descansar,
                  texto: 'Este día no tienes tareas.',
                )
              : _fila(context, tareas);
        },
      ),
    );
  }

  String _textoVoz(bool esHoy, String nombreDia) {
    final tareas = agenda.tareasDelDia(_dia);
    final inicio = esHoy ? 'Hoy es $nombreDia.' : '$nombreDia.';
    final lista = tareas
        .map(
          (t) =>
              '${t.titulo} a las ${t.inicio.hour}:'
              '${t.inicio.minute.toString().padLeft(2, '0')}',
        )
        .join('. ');
    return tareas.isEmpty
        ? '$inicio No tienes tareas.'
        : '$inicio Tus tareas son: $lista.';
  }
}
