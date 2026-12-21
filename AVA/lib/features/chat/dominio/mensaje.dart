import '../../../core/constantes/pictogramas.dart';
import '../../../core/modelos/recurso_visual.dart';

/// Mensaje del chat accesible entre un alumno y sus profesores del centro
/// (HU-30, T-147, T-148). Cada alumno tiene una conversación con todos sus
/// profesores; la familia no tiene chat.
class Mensaje {
  const Mensaje({
    required this.id,
    required this.idEstudiante,
    required this.idAutor,
    required this.deEstudiante,
    required this.texto,
    required this.enviadoEn,
    this.nombreAutor = '',
    this.pictograma,
    this.leido = false,
  });

  final String id;

  /// Alumno de la conversación.
  final String idEstudiante;
  final String idAutor;
  final String nombreAutor;

  /// `true` si lo escribió el alumno; `false`, un tutor.
  final bool deEstudiante;
  final String texto;

  /// Pictograma de la frase, si el alumno la eligió de las frases rápidas.
  final RecursoVisual? pictograma;
  final DateTime enviadoEn;

  /// Si lo ha leído la otra parte.
  final bool leido;

  Map<String, Object?> toMap() => {
    'idEstudiante': idEstudiante,
    'idAutor': idAutor,
    'nombreAutor': nombreAutor,
    'deEstudiante': deEstudiante,
    'texto': texto,
    'pictograma': pictograma?.toMap(),
    // En UTC: el mismo momento se lee igual en cualquier dispositivo.
    'enviadoEn': enviadoEn.toUtc().toIso8601String(),
    'leido': leido,
  };

  factory Mensaje.fromMap(String id, Map<Object?, Object?> d) => Mensaje(
    id: id,
    idEstudiante: d['idEstudiante'] as String? ?? '',
    idAutor: d['idAutor'] as String? ?? '',
    nombreAutor: d['nombreAutor'] as String? ?? '',
    deEstudiante: d['deEstudiante'] as bool? ?? false,
    texto: d['texto'] as String? ?? '',
    pictograma: RecursoVisual.fromMap(d['pictograma']),
    enviadoEn:
        DateTime.tryParse(d['enviadoEn'] as String? ?? '')?.toLocal() ??
        DateTime(0),
    leido: d['leido'] as bool? ?? false,
  );
}

/// Orden de la conversación, como en WhatsApp: del más antiguo al más
/// reciente. Si dos mensajes tienen el mismo momento, decide el id para que
/// el orden no cambie entre una carga y otra.
List<Mensaje> enOrden(Iterable<Mensaje> mensajes) =>
    mensajes.toList()..sort((a, b) {
      final porMomento = a.enviadoEn.compareTo(b.enviadoEn);
      return porMomento != 0 ? porMomento : a.id.compareTo(b.id);
    });

/// Frase rápida que el alumno envía con un solo toque.
typedef FraseRapida = ({String texto, PictogramaArasaac pictograma});

/// Frases rápidas del alumno: sin escribir, con pictograma y voz (HU-30).
const List<FraseRapida> frasesRapidas = [
  (texto: 'Necesito ayuda', pictograma: Pictogramas.ayuda),
  (texto: 'Tengo una duda', pictograma: Pictogramas.pregunta),
  (texto: 'He terminado', pictograma: Pictogramas.terminar),
  (texto: 'Estoy bien', pictograma: Pictogramas.contento),
  (texto: 'No me encuentro bien', pictograma: Pictogramas.enfermo),
  (texto: 'Gracias', pictograma: Pictogramas.gracias),
];

/// Longitud máxima de un mensaje escrito por el tutor.
const int longitudMaximaMensaje = 500;
