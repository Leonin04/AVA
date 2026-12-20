import 'package:flutter/material.dart';

import '../constantes/dimensiones.dart';
import '../constantes/paleta.dart';
import '../tema/ajustes_interfaz.dart';
import 'boton_accesible.dart';

/// Contenido repartido en páginas, con una flecha a cada lado para pasar de
/// una a otra dentro del mismo menú o vista (HU-14, T-158).
///
/// Las dos flechas miden lo mismo y van centradas en vertical. Una flecha
/// solo aparece si hay otra página en esa dirección, pero su hueco se
/// mantiene para que el contenido no cambie de sitio (WCAG 3.2.3). Para
/// avanzar a otro paso u otra pantalla se usa «Siguiente», abajo a la
/// derecha; estas flechas no lo sustituyen.
class ConFlechasLaterales extends StatelessWidget {
  const ConFlechasLaterales({
    super.key,
    required this.pagina,
    required this.totalPaginas,
    required this.alCambiar,
    required this.child,
  });

  /// Página actual, empezando en 0.
  final int pagina;
  final int totalPaginas;
  final ValueChanged<int> alCambiar;
  final Widget child;

  /// Ancho que ocupan las dos flechas con su separación, para descontarlo
  /// al repartir el contenido.
  static const double anchoReservado =
      2 * (Dimensiones.anchoFlechaPagina + Dimensiones.espaciadoPequeno);

  Widget _flecha(
    BuildContext context, {
    required bool hacia,
    required bool visible,
  }) {
    final destino = hacia ? pagina + 1 : pagina - 1;
    final icono = hacia
        ? Icons.arrow_forward_ios_rounded
        : Icons.arrow_back_ios_new_rounded;
    final color = AjustesInterfaz.of(
      context,
    ).estiloDe(ColorPastel.lavanda).acento;
    return SizedBox(
      width: Dimensiones.anchoFlechaPagina,
      child: Center(
        child: SizedBox(
          width: Dimensiones.anchoFlechaPagina,
          height: Dimensiones.altoFlechaPagina,
          child: visible
              ? BotonAccesible(
                  texto: hacia ? 'Siguiente página' : 'Página anterior',
                  etiquetaSemantica:
                      '${hacia ? 'Página siguiente' : 'Página anterior'}, '
                      '${destino + 1} de $totalPaginas',
                  ocultarTexto: true,
                  icono: icono,
                  // La flecha ocupa todo el botón para que se vea bien.
                  imagen: (lado) => Icon(icono, size: lado, color: color),
                  color: ColorPastel.lavanda,
                  alPulsar: () => alCambiar(destino),
                )
              : const SizedBox.shrink(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _flecha(context, hacia: false, visible: pagina > 0),
        const SizedBox(width: Dimensiones.espaciadoPequeno),
        Expanded(
          child: Semantics(
            liveRegion: true,
            label: 'Página ${pagina + 1} de $totalPaginas',
            child: child,
          ),
        ),
        const SizedBox(width: Dimensiones.espaciadoPequeno),
        _flecha(context, hacia: true, visible: pagina < totalPaginas - 1),
      ],
    );
  }
}
