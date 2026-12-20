import 'package:flutter/material.dart';

import '../constantes/dimensiones.dart';
import '../constantes/paleta.dart';
import '../constantes/pictogramas.dart';
import '../modelos/recurso_visual.dart';
import '../tema/ajustes_interfaz.dart';
import 'boton_accesible.dart';
import 'pictograma.dart';

/// Estructura común de todas las pantallas del estudiante.
///
/// - Ocupa exactamente la pantalla: el contenido se adapta al espacio y
///   nunca hay que desplazarse.
/// - Los botones están siempre en el mismo sitio (WCAG 3.2.3 navegación
///   consistente, RNF-11): abajo, «Atrás» a la izquierda, «Inicio» en medio
///   y el botón para seguir ([accion]: continuar, empezar, guardar...) a la
///   derecha.
/// - El botón «Ayuda» está siempre disponible (personas Álex y Diego), más
///   pequeño y arriba en el centro, lejos del botón para seguir: así no se
///   pulsa por error en su lugar.
class PantallaEstudiante extends StatelessWidget {
  const PantallaEstudiante({
    super.key,
    required this.titulo,
    required this.cuerpo,
    this.pictograma,
    this.icono,
    this.color = ColorPastel.cielo,
    this.textoVoz,
    this.alSalir,
    this.accion,
    this.centro,
  });

  final String titulo;
  final Widget cuerpo;
  final RecursoVisual? pictograma;
  final IconData? icono;
  final ColorPastel color;

  /// Texto que se lee al pulsar «Escuchar». Si es `null`, se lee el título.
  final String? textoVoz;

  /// Si se indica, la barra muestra «Salir» en el hueco de «Atrás» (menú
  /// principal), con la misma forma que «Ayuda» y aparte de las opciones.
  final VoidCallback? alSalir;

  /// Botón para seguir adelante en esta pantalla (continuar, empezar,
  /// guardar...). Va siempre abajo a la derecha.
  final Widget? accion;

  /// Botón pequeño en el centro de la barra de abajo, en el hueco de
  /// «Inicio» cuando ya se está en el inicio (por ejemplo, «Mensajes» en el
  /// menú principal del alumno).
  final Widget? centro;

  /// Tamaño que le queda al cuerpo: la pantalla menos los márgenes, la
  /// cabecera y la barra de abajo. Sirve para decidir, antes de construir
  /// la pantalla, si el contenido necesita el botón «Siguiente».
  static Size areaCuerpo(BuildContext context) {
    final medios = MediaQuery.of(context);
    final tamano = medios.size;
    final relleno = medios.padding;
    return Size(
      tamano.width - relleno.horizontal - 2 * Dimensiones.espaciado,
      tamano.height -
          relleno.vertical -
          4 * Dimensiones.espaciado -
          Dimensiones.altoCabecera -
          Dimensiones.altoBarraNavegacion,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(Dimensiones.espaciado),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _Cabecera(
                titulo: titulo,
                pictograma: pictograma,
                icono: icono,
                color: color,
                textoVoz: textoVoz ?? titulo,
              ),
              const SizedBox(height: Dimensiones.espaciado),
              Expanded(child: cuerpo),
              const SizedBox(height: Dimensiones.espaciado),
              _BarraNavegacion(
                puedeVolver: Navigator.of(context).canPop(),
                esInicio: ModalRoute.of(context)?.isFirst ?? true,
                alSalir: alSalir,
                accion: accion,
                centro: centro,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Cabecera extends StatelessWidget {
  const _Cabecera({
    required this.titulo,
    required this.pictograma,
    required this.icono,
    required this.color,
    required this.textoVoz,
  });

  final String titulo;
  final RecursoVisual? pictograma;
  final IconData? icono;
  final ColorPastel color;
  final String textoVoz;

  @override
  Widget build(BuildContext context) {
    final ajustes = AjustesInterfaz.of(context);
    final estilo = ajustes.estiloDe(color);

    // Título a la izquierda, «Ayuda» en el centro y «Escuchar» a la
    // derecha. Los dos lados ocupan lo mismo para que «Ayuda» quede
    // siempre en el centro, aunque no esté «Escuchar».
    return SizedBox(
      height: Dimensiones.altoCabecera,
      child: Row(
        children: [
          Expanded(child: _titulo(context, ajustes, estilo)),
          const SizedBox(width: Dimensiones.espaciadoPequeno),
          Center(
            child: SizedBox(
              width: _anchoAyuda,
              height: Dimensiones.objetivoTactilMinimo,
              child: BotonAccesible(
                texto: 'Ayuda',
                etiquetaSemantica: 'Pedir ayuda',
                pictograma: Pictogramas.ayuda,
                icono: Icons.pan_tool_rounded,
                color: ColorPastel.rosa,
                disposicion: DisposicionBoton.horizontal,
                alPulsar: () => mostrarAyuda(context),
              ),
            ),
          ),
          const SizedBox(width: Dimensiones.espaciadoPequeno),
          Expanded(
            child: Align(
              alignment: Alignment.centerRight,
              child: ajustes.botonEscuchar
                  ? SizedBox(
                      width: 220,
                      child: BotonAccesible(
                        texto: 'Escuchar',
                        etiquetaSemantica: 'Escuchar en voz alta',
                        pictograma: Pictogramas.escuchar,
                        icono: Icons.volume_up_rounded,
                        color: ColorPastel.amarillo,
                        disposicion: DisposicionBoton.horizontal,
                        alPulsar: () => escuchar(context, textoVoz),
                      ),
                    )
                  : const SizedBox.shrink(),
            ),
          ),
        ],
      ),
    );
  }

  static const _anchoAyuda = 170.0;

  Widget _titulo(
    BuildContext context,
    AjustesInterfaz ajustes,
    EstiloTarjeta estilo,
  ) {
    return Row(
      children: [
        if (ajustes.mostrarPictogramas &&
            (pictograma != null || icono != null)) ...[
          Container(
            width: Dimensiones.altoCabecera,
            height: Dimensiones.altoCabecera,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: estilo.fondo,
              shape: BoxShape.circle,
              border: Border.all(
                color: estilo.borde,
                width: Dimensiones.grosorBorde,
              ),
            ),
            child: Pictograma(
              recurso: pictograma,
              tamano: Dimensiones.altoCabecera - 26,
              iconoRespaldo: icono ?? Icons.image_outlined,
              colorRespaldo: estilo.acento,
            ),
          ),
          const SizedBox(width: Dimensiones.espaciado),
        ],
        Expanded(
          child: Semantics(
            header: true,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text(
                titulo,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Lee [texto] en voz alta. Si el dispositivo no tiene ninguna voz
/// instalada, lo avisa en pantalla en lugar de no hacer nada.
Future<void> escuchar(BuildContext context, String texto) async {
  final voz = AjustesInterfaz.of(context).voz;
  final avisos = ScaffoldMessenger.maybeOf(context);
  final hablando = await voz.decir(texto);
  if (!hablando) {
    avisos?.showSnackBar(
      const SnackBar(
        content: Text(
          'Este dispositivo no tiene voz instalada. '
          'Actívala en los ajustes de accesibilidad del sistema.',
        ),
      ),
    );
  }
}

class _BarraNavegacion extends StatelessWidget {
  const _BarraNavegacion({
    required this.puedeVolver,
    required this.esInicio,
    required this.alSalir,
    required this.accion,
    required this.centro,
  });

  final bool puedeVolver;
  final bool esInicio;
  final VoidCallback? alSalir;
  final Widget? accion;
  final Widget? centro;

  /// «Salir» en rojo, para que se distinga de las opciones del menú.
  static const _estiloSalir = EstiloTarjeta(
    fondo: Color(0xFFFFA8A8),
    borde: Color(0xFFB71C1C),
    texto: Paleta.tinta,
    acento: Color(0xFFB71C1C),
  );

  @override
  Widget build(BuildContext context) {
    final salir = alSalir;
    final Widget primero;
    if (salir != null) {
      primero = BotonAccesible(
        texto: 'Salir',
        etiquetaSemantica: 'Salir de mi sesión',
        pictograma: Pictogramas.salir,
        icono: Icons.logout_rounded,
        color: ColorPastel.rosa,
        estiloPersonalizado: _estiloSalir,
        disposicion: DisposicionBoton.horizontal,
        alPulsar: salir,
      );
    } else if (puedeVolver) {
      primero = BotonAccesible(
        texto: 'Atrás',
        icono: Icons.arrow_back_rounded,
        color: ColorPastel.lavanda,
        disposicion: DisposicionBoton.horizontal,
        alPulsar: () => Navigator.of(context).maybePop(),
      );
    } else {
      primero = const SizedBox.shrink();
    }

    // Los tres huecos se mantienen aunque un botón no aparezca, para que
    // los demás no cambien de sitio.
    return SizedBox(
      height: Dimensiones.altoBarraNavegacion,
      child: Row(
        children: [
          Expanded(child: primero),
          const SizedBox(width: Dimensiones.espaciado),
          Expanded(
            child: esInicio
                ? (centro ?? const SizedBox.shrink())
                : BotonAccesible(
                    texto: 'Inicio',
                    icono: Icons.home_rounded,
                    color: ColorPastel.menta,
                    disposicion: DisposicionBoton.horizontal,
                    alPulsar: () =>
                        Navigator.of(context).popUntil((ruta) => ruta.isFirst),
                  ),
          ),
          const SizedBox(width: Dimensiones.espaciado),
          Expanded(child: accion ?? const SizedBox.shrink()),
        ],
      ),
    );
  }
}

/// Pantalla de ayuda: indica con pictograma, texto y voz que avise a su
/// profesor. No hace nada que no se pueda deshacer.
Future<void> mostrarAyuda(BuildContext context) {
  const mensaje = 'Levanta la mano. Tu profesor viene a ayudarte.';
  final ajustes = AjustesInterfaz.of(context);
  if (ajustes.leerEnVoz) ajustes.voz.decir(mensaje);

  return showDialog<void>(
    context: context,
    builder: (contexto) => Dialog(
      insetPadding: const EdgeInsets.all(48),
      child: Padding(
        padding: const EdgeInsets.all(Dimensiones.espaciado * 1.5),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Pictograma(
                recurso: Pictogramas.ayuda,
                tamano: 180,
                iconoRespaldo: Icons.pan_tool_rounded,
              ),
              const SizedBox(height: Dimensiones.espaciado),
              Text(
                'Levanta la mano.\nTu profesor viene a ayudarte.',
                textAlign: TextAlign.center,
                style: Theme.of(contexto).textTheme.headlineSmall,
              ),
              const SizedBox(height: Dimensiones.espaciado * 1.5),
              SizedBox(
                height: Dimensiones.altoBotonGrande,
                width: 320,
                child: BotonAccesible(
                  texto: 'Volver',
                  icono: Icons.check_rounded,
                  color: ColorPastel.menta,
                  disposicion: DisposicionBoton.horizontal,
                  autofoco: true,
                  alPulsar: () => Navigator.of(contexto).pop(),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
