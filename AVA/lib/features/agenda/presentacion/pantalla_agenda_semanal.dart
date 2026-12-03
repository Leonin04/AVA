import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../app/rutas.dart';
import '../../../core/constantes/dimensiones.dart';
import '../../../core/constantes/paleta.dart';
import '../../../core/constantes/pictogramas.dart';
import '../../../core/tema/ajustes_interfaz.dart';
import '../../../core/utilidades/formato_fecha.dart';
import '../../../core/utilidades/medida_texto.dart';
import '../../../core/widgets/boton_accesible.dart';
import '../../../core/widgets/pantalla_estudiante.dart';
import '../../../core/widgets/vista_carga.dart';
import '../../perfil/dominio/perfil_estudiante.dart';
import '../../tareas/dominio/tarea_agenda.dart';
import '../logica/calculos_agenda.dart';
import 'widgets/boton_tarea.dart';
import 'widgets/estado_agenda_mixin.dart';

/// Cuántos días y tareas caben en una página de la semana y cuántas
/// páginas hacen falta para verlo todo.
typedef RepartoSemana = ({
  int filas,
  int columnas,
  int paginasDias,
  int paginasTareas,
  double anchoDia,
  double altoFila,
  double anchoTarjeta,
});

/// Agenda de la semana (HU-10): un día por fila, empezando por hoy, y sus
/// tareas en columnas, por orden de hora.
///
/// [finDeSemana] separa la semana en dos vistas: de lunes a viernes, o
/// sábado y domingo. Si todo no cabe con un tamaño legible, abajo a la
/// derecha aparece «Siguiente», que pasa a las tareas siguientes (y luego a
/// los días siguientes). Nunca hay que desplazarse.
class PantallaAgendaSemanal extends StatefulWidget {
  const PantallaAgendaSemanal({
    super.key,
    required this.estudiante,
    this.finDeSemana = false,
  });

  final Estudiante estudiante;
  final bool finDeSemana;

  /// Reparte [dias] con [maxTareas] tareas como mucho en un hueco de
  /// [ancho] × [alto], con la letra a escala [escalaTexto]. Si no cabe
  /// todo con un tamaño legible, se reparte en páginas.
  static RepartoSemana repartir({
    required int dias,
    required int maxTareas,
    required double ancho,
    required double alto,
    required double escalaTexto,
  }) {
    const separacion = _PantallaAgendaSemanalState.separacion;
    final anchoDia = 170 * escalaTexto.clamp(1.0, 1.5);
    final anchoMinimoTarea = 190 * escalaTexto.clamp(1.0, 2.0);
    final altoMinimoFila = 96 * escalaTexto.clamp(1.0, 1.6);
    final totalDias = math.max(1, dias);
    final totalTareas = math.max(1, maxTareas);

    final capacidadColumnas =
        ((ancho - anchoDia) / (anchoMinimoTarea + separacion)).floor().clamp(
          1,
          5,
        );
    // Mantiene un mínimo de columnas estable al pasar de 1 a 3 tareas para
    // que añadir tareas no encoja las existentes de golpe.
    final columnas = math.min(capacidadColumnas, math.max(3, totalTareas));
    final filas = ((alto + separacion) / (altoMinimoFila + separacion))
        .floor()
        .clamp(1, totalDias);
    return (
      filas: filas,
      columnas: columnas,
      paginasDias: (totalDias / filas).ceil(),
      paginasTareas: (totalTareas / columnas).ceil(),
      anchoDia: anchoDia,
      altoFila: math.min(
        (alto - separacion * (filas - 1)) / filas,
        170 * escalaTexto.clamp(1.0, 2.0),
      ),
      anchoTarjeta: (ancho - anchoDia - separacion * columnas) / columnas,
    );
  }

  /// Páginas reales de la semana: cada grupo de [filas] días solo tiene las
  /// tandas de [columnas] tareas que necesitan los días de ese grupo (como
  /// mínimo una). Así los días sin tareas no generan páginas vacías extra.
  static List<({int grupo, int tanda})> paginasPorGrupo({
    required List<int> tareasPorDia,
    required int filas,
    required int columnas,
  }) {
    if (tareasPorDia.isEmpty) return const [(grupo: 0, tanda: 0)];
    final filasValidas = math.max(1, filas);
    final columnasValidas = math.max(1, columnas);
    final totalGrupos = (tareasPorDia.length / filasValidas).ceil();
    return [
      for (var grupo = 0; grupo < totalGrupos; grupo++)
        for (
          var tanda = 0;
          tanda <
              math.max(
                1,
                (tareasPorDia
                            .skip(grupo * filasValidas)
                            .take(filasValidas)
                            .fold(0, math.max) /
                        columnasValidas)
                    .ceil(),
              );
          tanda++
        )
          (grupo: grupo, tanda: tanda),
    ];
  }

  @override
  State<PantallaAgendaSemanal> createState() => _PantallaAgendaSemanalState();
}

class _PantallaAgendaSemanalState extends State<PantallaAgendaSemanal>
    with EstadoAgendaMixin {
  static const separacion = 8.0;

  static const _estiloAnterior = EstiloTarjeta(
    fondo: Color(0xFFFFA8A8),
    borde: Color(0xFFB71C1C),
    texto: Paleta.tinta,
    acento: Color(0xFFB71C1C),
  );

  /// Página que se ve (0 = la primera).
  int _pagina = 0;

  @override
  String get idEstudiante => widget.estudiante.id;

  String get _titulo => widget.finDeSemana ? 'Mi fin de semana' : 'Mi semana';

  /// Días de esta vista, de los siete que empiezan hoy.
  List<DateTime> get _dias => [
    for (final dia in agenda.diasSemana)
      if (CalculosAgenda.esFinDeSemana(dia) == widget.finDeSemana) dia,
  ];

  RepartoSemana _reparto(BuildContext context) {
    final area = PantallaEstudiante.areaCuerpo(context);
    final dias = _dias;
    return PantallaAgendaSemanal.repartir(
      dias: dias.length,
      maxTareas: dias
          .map((dia) => agenda.tareasDelDia(dia).length)
          .fold(0, math.max),
      ancho: area.width,
      alto: area.height,
      escalaTexto: MediaQuery.textScalerOf(context).scale(1),
    );
  }

  /// Letra común a todas las tarjetas: la mayor con la que caben todas, para
  /// que ninguna se vea más pequeña por tener un nombre más largo.
  double _tamanoTexto(
    BuildContext context,
    RepartoSemana reparto, {
    required String? idActual,
    required String? idSiguiente,
  }) {
    final escala = MediaQuery.textScalerOf(context);
    final estilo = Theme.of(context).textTheme.titleLarge ?? const TextStyle();
    const relleno = 2 * Dimensiones.rellenoCompacto;
    final conImagen = AjustesInterfaz.of(context).mostrarPictogramas;
    final medidas = BotonAccesible.medidasHorizontales(
      ancho: reparto.anchoTarjeta - relleno,
      alto: reparto.altoFila - relleno,
      conImagen: conImagen,
      compacto: true,
    );
    return MedidaTexto.tamanoComun(
      tarjetas: [
        for (final dia in _dias)
          for (final tarea in agenda.tareasDelDia(dia))
            BotonTarea.textos(
              tarea,
              destacado: _FilaDia.destacadoDe(tarea, idActual, idSiguiente),
              compacta: true,
            ),
      ],
      estilo: estilo,
      escala: escala,
      ancho: medidas.anchoTexto,
      alto: reparto.altoFila - relleno,
      maximo: estilo.fontSize ?? 22,
    );
  }

  Future<void> _abrirDia(DateTime dia) async {
    await Navigator.pushNamed(context, Rutas.agendaDiaria, arguments: dia);
    if (mounted) await agenda.cargar();
  }

  Widget? _accionPaginacion(
    BuildContext context, {
    required int pagina,
    required int total,
  }) {
    if (total <= 1) return null;
    final esUltima = pagina == total - 1;
    final siguiente = BotonAccesible(
      texto: esUltima ? 'Al principio' : 'Siguiente',
      textoSecundario: '${pagina + 1} de $total',
      etiquetaSemantica: esUltima
          ? 'Volver a la primera página, ${pagina + 1} de $total'
          : 'Ver la página siguiente, ${pagina + 1} de $total',
      icono: esUltima ? Icons.first_page_rounded : Icons.arrow_forward_rounded,
      color: esUltima ? ColorPastel.rosa : ColorPastel.menta,
      estiloPersonalizado: esUltima ? _estiloAnterior : null,
      disposicion: DisposicionBoton.horizontal,
      alPulsar: () => setState(() => _pagina = esUltima ? 0 : pagina + 1),
    );
    if (pagina == 0 || esUltima) return siguiente;

    final ajustes = AjustesInterfaz.of(context);
    return Row(
      children: [
        Expanded(
          flex: 1,
          child: BotonAccesible(
            texto: 'Anterior',
            ocultarTexto: true,
            etiquetaSemantica: 'Ver la página anterior, ${pagina + 1} de $total',
            color: ColorPastel.rosa,
            estiloPersonalizado: _estiloAnterior,
            disposicion: DisposicionBoton.vertical,
            imagen: (lado) => Icon(
              Icons.arrow_back_rounded,
              size: lado * 0.85,
              color: ajustes.altoContraste ? null : const Color(0xFFB71C1C),
            ),
            alPulsar: () => setState(() => _pagina = pagina - 1),
          ),
        ),
        const SizedBox(width: separacion),
        Expanded(flex: 2, child: siguiente),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final dias = _dias;
    final reparto = _reparto(context);
    final paginas = PantallaAgendaSemanal.paginasPorGrupo(
      tareasPorDia: [for (final dia in dias) agenda.tareasDelDia(dia).length],
      filas: reparto.filas,
      columnas: reparto.columnas,
    );
    final total = paginas.length;
    final pagina = _pagina.clamp(0, total - 1);
    final actual = paginas[pagina];

    return PantallaEstudiante(
      titulo: _titulo,
      pictograma: widget.finDeSemana
          ? Pictogramas.finDeSemana
          : Pictogramas.semana,
      icono: widget.finDeSemana
          ? Icons.weekend_rounded
          : Icons.view_week_rounded,
      color: widget.finDeSemana ? ColorPastel.lavanda : ColorPastel.cielo,
      textoVoz: '$_titulo. Toca un día para ver sus tareas.',
      // «Siguiente» abajo a la derecha, como en todas las pantallas, solo si
      // no cabe todo; a partir de la segunda página incluye botón rojo atrás.
      accion: _accionPaginacion(context, pagina: pagina, total: total),
      cuerpo: VistaCarga<List<Tarea>>(
        controlador: agenda,
        constructor: (context, _) {
          final idActual = agenda.tareaActual?.id;
          final idSiguiente = agenda.siguienteTarea?.id;
          final tamanoTexto = _tamanoTexto(
            context,
            reparto,
            idActual: idActual,
            idSiguiente: idSiguiente,
          );
          final grupo = actual.grupo;
          final tanda = actual.tanda;
          final visibles = dias
              .skip(grupo * reparto.filas)
              .take(reparto.filas)
              .toList();

          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final (indice, dia) in visibles.indexed) ...[
                if (indice > 0) const SizedBox(height: separacion),
                SizedBox(
                  height: reparto.altoFila,
                  child: _FilaDia(
                    dia: dia,
                    esHoy: CalculosAgenda.esMismoDia(dia, agenda.ahora),
                    tareas: agenda
                        .tareasDelDia(dia)
                        .skip(tanda * reparto.columnas)
                        .take(reparto.columnas)
                        .toList(),
                    sinTareas: agenda.tareasDelDia(dia).isEmpty,
                    columnas: reparto.columnas,
                    anchoDia: reparto.anchoDia,
                    idActual: idActual,
                    idSiguiente: idSiguiente,
                    tamanoTexto: tamanoTexto,
                    alPulsarDia: () => _abrirDia(dia),
                    alPulsarTarea: abrirTarea,
                  ),
                ),
              ],
            ],
          );
        },
      ),
    );
  }
}

/// Un día: su nombre a la izquierda y sus tareas en columnas. Los huecos
/// de las columnas se mantienen aunque falten tareas, para que las de
/// todos los días queden alineadas.
class _FilaDia extends StatelessWidget {
  const _FilaDia({
    required this.dia,
    required this.esHoy,
    required this.tareas,
    required this.sinTareas,
    required this.columnas,
    required this.anchoDia,
    required this.idActual,
    required this.idSiguiente,
    required this.tamanoTexto,
    required this.alPulsarDia,
    required this.alPulsarTarea,
  });

  final DateTime dia;
  final bool esHoy;

  /// Tareas de este día que se ven en esta página.
  final List<Tarea> tareas;

  /// El día no tiene ninguna tarea (en ninguna página).
  final bool sinTareas;
  final int columnas;
  final double anchoDia;
  final String? idActual;
  final String? idSiguiente;
  final double tamanoTexto;
  final VoidCallback alPulsarDia;
  final void Function(Tarea tarea) alPulsarTarea;

  static DestacadoTarea destacadoDe(
    Tarea tarea,
    String? idActual,
    String? idSiguiente,
  ) => tarea.id == idActual
      ? DestacadoTarea.ahora
      : tarea.id == idSiguiente
      ? DestacadoTarea.despues
      : DestacadoTarea.ninguno;

  @override
  Widget build(BuildContext context) {
    const separacion = _PantallaAgendaSemanalState.separacion;
    final textos = Theme.of(context).textTheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(
          width: anchoDia,
          child: BotonAccesible(
            texto: FormatoFecha.nombreDia(dia),
            textoSecundario: esHoy ? 'Hoy' : '${dia.day}',
            etiquetaSemantica:
                'Ver ${esHoy ? 'hoy, ' : ''}${FormatoFecha.diaCompleto(dia)}',
            color: ColorPastel.paraIndice(dia.weekday - 1),
            seleccionado: esHoy,
            alPulsar: alPulsarDia,
          ),
        ),
        for (var columna = 0; columna < columnas; columna++) ...[
          const SizedBox(width: separacion),
          Expanded(
            child: columna < tareas.length
                ? BotonTarea(
                    tarea: tareas[columna],
                    compacta: true,
                    tamanoTexto: tamanoTexto,
                    disposicion: DisposicionBoton.horizontal,
                    destacado: destacadoDe(
                      tareas[columna],
                      idActual,
                      idSiguiente,
                    ),
                    alPulsar: () => alPulsarTarea(tareas[columna]),
                  )
                : columna == 0 && sinTareas
                ? Align(
                    alignment: Alignment.centerLeft,
                    child: Text('Sin tareas', style: textos.titleMedium),
                  )
                : const SizedBox.shrink(),
          ),
        ],
      ],
    );
  }
}
