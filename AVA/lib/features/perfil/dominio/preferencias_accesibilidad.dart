import '../../../core/constantes/paleta.dart';
import '../../agenda/dominio/vista_agenda.dart';

/// Tamaño de la letra (RNF-05).
enum TamanoTexto {
  normal('Letra normal', 1.0),
  grande('Letra grande', 1.25),
  muyGrande('Letra muy grande', 1.5);

  const TamanoTexto(this.nombre, this.escala);

  final String nombre;
  final double escala;
}

/// Preferencias visuales y de comunicación del estudiante (HU-15,
/// RNF-05). Cambian el aspecto de toda la aplicación.
///
/// La letra es siempre la clara en negrita (Atkinson Hyperlegible), el
/// fondo siempre claro y la barra de botones siempre abajo: no se pueden
/// cambiar, para que la app sea igual de legible y predecible para todos.
class PreferenciasAccesibilidad {
  const PreferenciasAccesibilidad({
    this.tamanoTexto = TamanoTexto.normal,
    this.color = ColorPastel.cielo,
    this.altoContraste = false,
    this.mostrarPictogramas = true,
    this.mostrarTexto = true,
    this.leerEnVoz = false,
    this.botonEscuchar = true,
    this.filtroAntitemblor = false,
    this.vistasAgenda = const {
      VistaAgenda.semanal,
      VistaAgenda.finDeSemana,
      VistaAgenda.diaria,
    },
  });

  final TamanoTexto tamanoTexto;
  final ColorPastel color;

  /// Solo lo cambia el tutor desde la ficha del alumno.
  final bool altoContraste;

  // Apoyos de comunicación.
  final bool mostrarPictogramas;
  final bool mostrarTexto;
  final bool leerEnVoz;

  /// Botón «Escuchar» en la cabecera de cada pantalla.
  final bool botonEscuchar;

  /// Ignora pulsaciones repetidas (temblores o espasmos). Solo lo cambia
  /// el tutor desde la ficha del alumno.
  final bool filtroAntitemblor;

  /// Vistas de la agenda habilitadas para el estudiante (HU-10).
  final Set<VistaAgenda> vistasAgenda;

  PreferenciasAccesibilidad copyWith({
    TamanoTexto? tamanoTexto,
    ColorPastel? color,
    bool? altoContraste,
    bool? mostrarPictogramas,
    bool? mostrarTexto,
    bool? leerEnVoz,
    bool? botonEscuchar,
    bool? filtroAntitemblor,
    Set<VistaAgenda>? vistasAgenda,
  }) {
    return PreferenciasAccesibilidad(
      tamanoTexto: tamanoTexto ?? this.tamanoTexto,
      color: color ?? this.color,
      altoContraste: altoContraste ?? this.altoContraste,
      mostrarPictogramas: mostrarPictogramas ?? this.mostrarPictogramas,
      mostrarTexto: mostrarTexto ?? this.mostrarTexto,
      leerEnVoz: leerEnVoz ?? this.leerEnVoz,
      botonEscuchar: botonEscuchar ?? this.botonEscuchar,
      filtroAntitemblor: filtroAntitemblor ?? this.filtroAntitemblor,
      vistasAgenda: vistasAgenda ?? this.vistasAgenda,
    );
  }

  Map<String, Object?> toMap() => {
    'tamanoTexto': tamanoTexto.name,
    'color': color.name,
    'altoContraste': altoContraste,
    'mostrarPictogramas': mostrarPictogramas,
    'mostrarTexto': mostrarTexto,
    'leerEnVoz': leerEnVoz,
    'botonEscuchar': botonEscuchar,
    'filtroAntitemblor': filtroAntitemblor,
    'vistasAgenda': [for (final vista in vistasAgenda) vista.name],
    'vistasAgendaVersion': VistaAgenda.versionGuardada,
  };

  factory PreferenciasAccesibilidad.fromMap(Object? datos) {
    const porDefecto = PreferenciasAccesibilidad();
    if (datos is! Map) return porDefecto;

    final vistas = VistaAgenda.desdeGuardadas(
      datos['vistasAgenda'],
      datos['vistasAgendaVersion'],
    );
    return PreferenciasAccesibilidad(
      tamanoTexto: TamanoTexto.values.firstWhere(
        (t) => t.name == datos['tamanoTexto'],
        orElse: () => TamanoTexto.normal,
      ),
      color: ColorPastel.porNombre(datos['color'] as String?),
      altoContraste: datos['altoContraste'] as bool? ?? false,
      mostrarPictogramas: datos['mostrarPictogramas'] as bool? ?? true,
      mostrarTexto: datos['mostrarTexto'] as bool? ?? true,
      leerEnVoz: datos['leerEnVoz'] as bool? ?? false,
      botonEscuchar: datos['botonEscuchar'] as bool? ?? true,
      filtroAntitemblor: datos['filtroAntitemblor'] as bool? ?? false,
      vistasAgenda: vistas.isEmpty ? porDefecto.vistasAgenda : vistas,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is PreferenciasAccesibilidad &&
      other.tamanoTexto == tamanoTexto &&
      other.color == color &&
      other.altoContraste == altoContraste &&
      other.mostrarPictogramas == mostrarPictogramas &&
      other.mostrarTexto == mostrarTexto &&
      other.leerEnVoz == leerEnVoz &&
      other.botonEscuchar == botonEscuchar &&
      other.filtroAntitemblor == filtroAntitemblor &&
      other.vistasAgenda.length == vistasAgenda.length &&
      other.vistasAgenda.containsAll(vistasAgenda);

  @override
  int get hashCode => Object.hash(
    tamanoTexto,
    color,
    altoContraste,
    mostrarPictogramas,
    mostrarTexto,
    leerEnVoz,
    botonEscuchar,
    filtroAntitemblor,
    Object.hashAllUnordered(vistasAgenda),
  );
}
