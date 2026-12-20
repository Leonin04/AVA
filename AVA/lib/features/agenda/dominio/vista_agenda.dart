import '../../../core/constantes/paleta.dart';
import '../../../core/constantes/pictogramas.dart';
import '../../../core/modelos/recurso_visual.dart';

/// Formas de consultar la agenda en «Mi agenda» (HU-09), en el orden en que
/// aparecen: primero «Hoy», después «Semana» y «Fin de semana». El tutor elige
/// cuáles ve cada alumno (HU-14, T-158).
///
/// La vista «Ahora y después» se quitó en la iteración 3 (HU-10, T-157):
/// la tarea actual y la siguiente se siguen marcando en «Hoy» y «Semana».
enum VistaAgenda {
  diaria('Hoy', Pictogramas.dia, ColorPastel.menta),
  semanal('Semana', Pictogramas.semana, ColorPastel.cielo),
  finDeSemana('Fin de semana', Pictogramas.finDeSemana, ColorPastel.lavanda);

  const VistaAgenda(this.nombre, this.pictograma, this.color);

  final String nombre;
  final PictogramaArasaac pictograma;
  final ColorPastel color;

  /// Versión del formato guardado. Antes de la 3, «Semana» incluía el fin de
  /// semana y existía «Ahora y después».
  static const versionGuardada = 3;

  static VistaAgenda? porNombre(String nombre) =>
      values.where((vista) => vista.name == nombre).firstOrNull;

  /// Vistas a partir de los nombres guardados. Con datos de una versión
  /// anterior, «semanal» activa también el fin de semana (antes iban juntos)
  /// y «siguienteTarea», que ya no existe, se ignora.
  static Set<VistaAgenda> desdeGuardadas(Object? nombres, Object? version) {
    final actual = version is int && version >= versionGuardada;
    return {
      for (final nombre in nombres is List ? nombres : const [])
        if (porNombre('$nombre') case final vista?) ...[
          vista,
          if (!actual && vista == VistaAgenda.semanal) VistaAgenda.finDeSemana,
        ],
    };
  }
}
