import '../../../core/constantes/paleta.dart';
import '../../../core/constantes/pictogramas.dart';
import '../../../core/modelos/recurso_visual.dart';

/// Pictogramas disponibles para el inicio de sesión con imágenes (HU-09).
///
/// Son las mismas palabras que guarda la base de datos
/// (`Autenticacion.pictogramasClave`): el nombre de cada valor es la palabra.
/// Cada uno tiene además un color distinto, para reconocerlos también por el
/// color (sin depender solo de él).
enum PictogramaClave {
  sol('Sol', Pictogramas.sol, ColorPastel.amarillo),
  casa('Casa', Pictogramas.casa, ColorPastel.rosa),
  perro('Perro', Pictogramas.perro, ColorPastel.melocoton),
  coche('Coche', Pictogramas.coche, ColorPastel.cielo),
  flor('Flor', Pictogramas.flor, ColorPastel.menta),
  pelota('Pelota', Pictogramas.pelota, ColorPastel.lavanda);

  const PictogramaClave(this.nombre, this.pictograma, this.color);

  final String nombre;
  final RecursoVisual pictograma;
  final ColorPastel color;

  static PictogramaClave porNombre(String nombre) =>
      values.firstWhere((p) => p.name == nombre);

  static PictogramaClave? intentarPorNombre(String nombre) {
    for (final valor in values) {
      if (valor.name == nombre) return valor;
    }
    return null;
  }

  /// Nombre visible para el estudiante en este hueco.
  String nombrePara(Map<PictogramaClave, PictogramaPersonalizado> personalizados) =>
      personalizados[this]?.nombre ?? nombre;

  /// Pictograma visible para el estudiante en este hueco.
  RecursoVisual pictogramaPara(
    Map<PictogramaClave, PictogramaPersonalizado> personalizados,
  ) => personalizados[this]?.recurso ?? pictograma;

  static Map<PictogramaClave, PictogramaPersonalizado> mapaDesde(
    Object? datos,
  ) {
    if (datos is! Map) return const {};
    final resultado = <PictogramaClave, PictogramaPersonalizado>{};
    for (final entrada in datos.entries) {
      final clave = entrada.key is String
          ? intentarPorNombre(entrada.key as String)
          : null;
      final valor = PictogramaPersonalizado.fromMap(entrada.value);
      if (clave != null && valor != null) {
        resultado[clave] = valor;
      }
    }
    return Map.unmodifiable(resultado);
  }

  static Map<String, Map<String, Object?>> mapaA(
    Map<PictogramaClave, PictogramaPersonalizado> mapa,
  ) => {
    for (final entrada in mapa.entries)
      entrada.key.name: entrada.value.toMap(),
  };

  static bool mapasIguales(
    Map<PictogramaClave, PictogramaPersonalizado> a,
    Map<PictogramaClave, PictogramaPersonalizado> b,
  ) {
    if (a.length != b.length) return false;
    for (final entrada in a.entries) {
      if (b[entrada.key] != entrada.value) return false;
    }
    return true;
  }
}

/// Pictograma de ARASAAC elegido para sustituir un hueco de la clave de acceso.
class PictogramaPersonalizado {
  const PictogramaPersonalizado({
    required this.nombre,
    required this.idArasaac,
  });

  final String nombre;
  final int idArasaac;

  PictogramaArasaac get recurso => PictogramaArasaac(idArasaac);

  Map<String, Object?> toMap() => {'nombre': nombre, 'idArasaac': idArasaac};

  static PictogramaPersonalizado? fromMap(Object? datos) {
    if (datos is! Map) return null;
    final id = datos['idArasaac'];
    final nombre = datos['nombre'];
    if (id is! int || nombre is! String) return null;
    final limpio = nombre.trim();
    if (limpio.isEmpty) return null;
    return PictogramaPersonalizado(nombre: limpio, idArasaac: id);
  }

  @override
  bool operator ==(Object other) =>
      other is PictogramaPersonalizado &&
      other.nombre == nombre &&
      other.idArasaac == idArasaac;

  @override
  int get hashCode => Object.hash(nombre, idArasaac);
}
