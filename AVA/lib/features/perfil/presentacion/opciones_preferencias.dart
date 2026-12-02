import 'package:flutter/material.dart';

import '../../../core/constantes/paleta.dart';
import '../../../core/constantes/pictogramas.dart';
import '../../../core/modelos/recurso_visual.dart';
import '../dominio/preferencias_accesibilidad.dart';

/// Apartados de las preferencias. El estudiante ve cada uno como un botón
/// de su perfil, con su propio color, que abre un submenú.
enum GrupoPreferencias {
  letra(
    'Tamaño de letra',
    Icons.format_size_rounded,
    Pictogramas.letra,
    ColorPastel.amarillo,
  ),
  colores(
    'Color de la app',
    Icons.palette_rounded,
    Pictogramas.colores,
    ColorPastel.lavanda,
  ),
  ver(
    'Dibujos y palabras',
    Icons.image_rounded,
    Pictogramas.ojo,
    ColorPastel.cielo,
  ),
  voz('Voz', Icons.volume_up_rounded, Pictogramas.escuchar, ColorPastel.rosa),

  /// Solo los cambia el tutor desde la ficha del alumno.
  soloTutor(
    'Solo el profesor',
    Icons.school_rounded,
    Pictogramas.maestro,
    ColorPastel.menta,
  );

  const GrupoPreferencias(this.nombre, this.icono, this.pictograma, this.color);

  final String nombre;
  final IconData icono;
  final RecursoVisual pictograma;
  final ColorPastel color;

  /// Apartados que el estudiante puede abrir desde su perfil.
  static const delEstudiante = [letra, colores, ver, voz];
}

/// Una opción de accesibilidad que se puede activar con un botón.
///
/// La misma lista sirve para el perfil del estudiante y para la ficha que
/// rellena el tutor, de modo que ambos ven las mismas opciones.
class OpcionPreferencia {
  const OpcionPreferencia({
    required this.grupo,
    required this.texto,
    required this.icono,
    required this.color,
    required this.activa,
    required this.aplicar,
    this.pictograma,
    this.iconoInactivo,
    this.pictogramaInactivo,
    this.esInterruptor = true,
  });

  final GrupoPreferencias grupo;
  final String texto;
  final IconData icono;
  final RecursoVisual? pictograma;
  final IconData? iconoInactivo;
  final RecursoVisual? pictogramaInactivo;

  /// Cada opción tiene su propio color dentro de su apartado.
  final ColorPastel color;

  /// Si está activa con las preferencias dadas.
  final bool Function(PreferenciasAccesibilidad p) activa;

  /// Preferencias resultantes de pulsar la opción.
  final PreferenciasAccesibilidad Function(PreferenciasAccesibilidad p) aplicar;

  /// `true` si se activa y desactiva; `false` si es una elección entre
  /// varias (tamaño, color).
  final bool esInterruptor;

  /// Icono acorde al estado actual del interruptor.
  IconData iconoPara(PreferenciasAccesibilidad p) =>
      esInterruptor && !activa(p) ? (iconoInactivo ?? icono) : icono;

  /// Pictograma acorde al estado actual del interruptor.
  RecursoVisual? pictogramaPara(PreferenciasAccesibilidad p) =>
      esInterruptor && !activa(p)
          ? (pictogramaInactivo ?? pictograma)
          : pictograma;

  /// Texto del estado, para no depender solo del borde o del color.
  String estado(PreferenciasAccesibilidad p) =>
      esInterruptor ? (activa(p) ? 'Sí' : 'No') : (activa(p) ? 'Elegido' : '');

  static const _coloresLetra = {
    TamanoTexto.normal: ColorPastel.amarillo,
    TamanoTexto.grande: ColorPastel.melocoton,
    TamanoTexto.muyGrande: ColorPastel.lima,
  };

  static const _pictogramasLetra = {
    TamanoTexto.normal: Pictogramas.pequeno,
    TamanoTexto.grande: Pictogramas.mediano,
    TamanoTexto.muyGrande: Pictogramas.grande,
  };

  /// Opciones de un apartado.
  static List<OpcionPreferencia> de(GrupoPreferencias grupo) =>
      todas().where((opcion) => opcion.grupo == grupo).toList();

  static List<OpcionPreferencia> todas() => [
    for (final tamano in TamanoTexto.values)
      OpcionPreferencia(
        grupo: GrupoPreferencias.letra,
        texto: tamano.nombre,
        icono: Icons.format_size_rounded,
        pictograma: _pictogramasLetra[tamano],
        color: _coloresLetra[tamano]!,
        esInterruptor: false,
        activa: (p) => p.tamanoTexto == tamano,
        aplicar: (p) => p.copyWith(tamanoTexto: tamano),
      ),
    for (final color in ColorPastel.values)
      OpcionPreferencia(
        grupo: GrupoPreferencias.colores,
        texto: color.nombre,
        icono: Icons.palette_rounded,
        pictograma: Pictogramas.colores,
        color: color,
        esInterruptor: false,
        activa: (p) => p.color == color,
        aplicar: (p) => p.copyWith(color: color),
      ),
    OpcionPreferencia(
      grupo: GrupoPreferencias.ver,
      texto: 'Ver dibujos',
      icono: Icons.image_rounded,
      pictograma: Pictogramas.ojo,
      color: ColorPastel.cielo,
      activa: (p) => p.mostrarPictogramas,
      aplicar: (p) => p.copyWith(mostrarPictogramas: !p.mostrarPictogramas),
    ),
    OpcionPreferencia(
      grupo: GrupoPreferencias.ver,
      texto: 'Ver palabras',
      icono: Icons.text_fields_rounded,
      pictograma: Pictogramas.leer,
      color: ColorPastel.turquesa,
      activa: (p) => p.mostrarTexto,
      aplicar: (p) => p.copyWith(mostrarTexto: !p.mostrarTexto),
    ),
    OpcionPreferencia(
      grupo: GrupoPreferencias.voz,
      texto: 'Leer en voz alta',
      icono: Icons.volume_up_rounded,
      iconoInactivo: Icons.volume_off_rounded,
      pictograma: Pictogramas.escuchar,
      pictogramaInactivo: Pictogramas.silencio,
      color: ColorPastel.rosa,
      activa: (p) => p.leerEnVoz,
      aplicar: (p) => p.copyWith(leerEnVoz: !p.leerEnVoz),
    ),
    OpcionPreferencia(
      grupo: GrupoPreferencias.voz,
      texto: 'Botón Escuchar',
      icono: Icons.record_voice_over_rounded,
      iconoInactivo: Icons.volume_off_rounded,
      pictograma: Pictogramas.escuchar,
      pictogramaInactivo: Pictogramas.silencio,
      color: ColorPastel.lavanda,
      activa: (p) => p.botonEscuchar,
      aplicar: (p) => p.copyWith(botonEscuchar: !p.botonEscuchar),
    ),
    OpcionPreferencia(
      grupo: GrupoPreferencias.soloTutor,
      texto: 'Alto contraste',
      icono: Icons.contrast_rounded,
      pictograma: Pictogramas.contraste,
      color: ColorPastel.lima,
      activa: (p) => p.altoContraste,
      aplicar: (p) => p.copyWith(altoContraste: !p.altoContraste),
    ),
    OpcionPreferencia(
      grupo: GrupoPreferencias.soloTutor,
      texto: 'Evitar toques dobles',
      icono: Icons.touch_app_rounded,
      pictograma: Pictogramas.pulsar,
      color: ColorPastel.menta,
      activa: (p) => p.filtroAntitemblor,
      aplicar: (p) => p.copyWith(filtroAntitemblor: !p.filtroAntitemblor),
    ),
  ];
}
