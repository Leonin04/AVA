import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/constantes/dimensiones.dart';
import '../../../core/constantes/paleta.dart';
import '../../../core/constantes/pictogramas.dart';
import '../../../core/tema/ajustes_interfaz.dart';
import '../../../core/utilidades/formato_fecha.dart';
import '../../../core/widgets/boton_accesible.dart';
import '../../../core/widgets/cuadricula_ajustada.dart';
import '../../../core/widgets/mensaje_informativo.dart';
import '../../../core/widgets/pantalla_estudiante.dart';
import '../../../core/widgets/pantalla_gestion.dart';
import '../../../core/widgets/vista_carga.dart';
import '../../autenticacion/dominio/cuenta.dart';
import '../../aulas/dominio/repositorio_aulas.dart';
import '../../perfil/dominio/perfil_estudiante.dart';
import '../../perfil/dominio/repositorio_estudiantes.dart';
import '../dominio/mensaje.dart';
import '../dominio/repositorio_chat.dart';
import '../logica/chat_controladores.dart';

String _cuando(DateTime momento) =>
    '${FormatoFecha.nombreDia(momento)} ${FormatoFecha.hora(momento)}';

/// Chat accesible del alumno con su profesor o tutor (HU-30): arriba, los
/// últimos mensajes en orden, el más reciente abajo (se oyen al tocarlos);
/// abajo, frases rápidas con pictograma que se envían con un toque, sin
/// escribir. Los mensajes anteriores se ven con las flechas laterales.
class PantallaChatEstudiante extends StatefulWidget {
  const PantallaChatEstudiante({super.key, required this.estudiante});

  final Estudiante estudiante;

  @override
  State<PantallaChatEstudiante> createState() => _PantallaChatEstudianteState();
}

class _PantallaChatEstudianteState extends State<PantallaChatEstudiante> {
  late final ConversacionControlador _controlador;

  @override
  void initState() {
    super.initState();
    _controlador = ConversacionControlador(
      repositorio: context.read<RepositorioChat>(),
      idEstudiante: widget.estudiante.id,
      idAutor: widget.estudiante.id,
      nombreAutor: widget.estudiante.nombre,
      esEstudiante: true,
    );
    unawaited(_controlador.cargar());
  }

  @override
  void dispose() {
    _controlador.dispose();
    super.dispose();
  }

  Future<void> _enviar(FraseRapida frase) async {
    final ajustes = AjustesInterfaz.of(context);
    final avisos = ScaffoldMessenger.of(context);
    final error = await _controlador.enviar(
      frase.texto,
      pictograma: frase.pictograma,
    );
    final aviso = error ?? 'Mensaje enviado: ${frase.texto}';
    if (ajustes.leerEnVoz) await ajustes.voz.decir(aviso);
    avisos.showSnackBar(SnackBar(content: Text(aviso)));
  }

  static String _textoMensaje(Mensaje mensaje) => mensaje.deEstudiante
      ? 'Tú: ${mensaje.texto}'
      : '${mensaje.nombreAutor}: ${mensaje.texto}';

  @override
  Widget build(BuildContext context) =>
      ListenableBuilder(listenable: _controlador, builder: _construir);

  Widget _construir(BuildContext context, Widget? _) {
    final ultimo = _controlador.ultimo;
    return PantallaEstudiante(
      titulo: 'Mensajes',
      pictograma: Pictogramas.hablar,
      icono: Icons.chat_rounded,
      color: ColorPastel.turquesa,
      textoVoz: ultimo == null
          ? 'Mensajes. Toca una frase para enviársela a tu profesor.'
          : 'Mensajes. El último: ${_textoMensaje(ultimo)}. '
                'Toca una frase para responder.',
      cuerpo: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            flex: 3,
            child: VistaCarga<List<Mensaje>>(
              controlador: _controlador,
              constructor: (context, _) {
                final mensajes = _controlador.enOrdenDeLlegada;
                return mensajes.isEmpty
                    ? const MensajeInformativo(
                        icono: Icons.chat_bubble_outline_rounded,
                        pictograma: Pictogramas.hablar,
                        texto: 'Todavía no hay mensajes.',
                      )
                    : CuadriculaAjustada<Mensaje>(
                        elementos: mensajes,
                        maxColumnas: 1,
                        anchoMinimoCelda: 400,
                        altoMinimoCelda: 96,
                        altoMaximoCelda: 130,
                        espaciado: Dimensiones.espaciadoPequeno,
                        permitirPaginas: true,
                        // Como en WhatsApp: los antiguos arriba, el último
                        // abajo y en la página que se ve al entrar.
                        empezarPorElFinal: true,
                        constructor: (context, mensaje) => BotonAccesible(
                          texto: mensaje.texto,
                          textoSecundario:
                              '${mensaje.deEstudiante ? 'Tú' : mensaje.nombreAutor}'
                              ' · ${_cuando(mensaje.enviadoEn)}',
                          etiquetaSemantica:
                              '${_textoMensaje(mensaje)}. Toca para oírlo.',
                          pictograma: mensaje.pictograma,
                          icono: mensaje.deEstudiante
                              ? Icons.person_rounded
                              : Icons.school_rounded,
                          color: mensaje.deEstudiante
                              ? ColorPastel.menta
                              : ColorPastel.cielo,
                          disposicion: DisposicionBoton.horizontal,
                          alPulsar: () =>
                              escuchar(context, _textoMensaje(mensaje)),
                        ),
                      );
              },
            ),
          ),
          const SizedBox(height: Dimensiones.espaciado),
          Expanded(
            flex: 2,
            child: CuadriculaAjustada<FraseRapida>(
              elementos: frasesRapidas,
              maxColumnas: 6,
              anchoMinimoCelda: 170,
              altoMinimoCelda: 150,
              espaciado: Dimensiones.espaciadoPequeno,
              permitirPaginas: true,
              constructor: (context, frase) => BotonAccesible(
                texto: frase.texto,
                etiquetaSemantica: 'Enviar: ${frase.texto}',
                pictograma: frase.pictograma,
                icono: Icons.send_rounded,
                color: ColorPastel.paraIndice(frasesRapidas.indexOf(frase)),
                alPulsar: () => _enviar(frase),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Mensajes del tutor (HU-30): sus alumnos, con los mensajes sin leer
/// primero. Al tocar uno se abre la conversación.
class PantallaChatsGestion extends StatefulWidget {
  const PantallaChatsGestion({super.key, required this.cuenta});

  final Cuenta cuenta;

  @override
  State<PantallaChatsGestion> createState() => _PantallaChatsGestionState();
}

class _PantallaChatsGestionState extends State<PantallaChatsGestion> {
  late final ChatsTutorControlador _controlador;

  @override
  void initState() {
    super.initState();
    _controlador = ChatsTutorControlador(
      repositorio: context.read<RepositorioChat>(),
      estudiantes: context.read<RepositorioEstudiantes>(),
      aulas: context.read<RepositorioAulas>(),
      cuenta: widget.cuenta,
    );
    unawaited(_controlador.cargar());
  }

  @override
  void dispose() {
    _controlador.dispose();
    super.dispose();
  }

  Future<void> _abrir(Estudiante estudiante) async {
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => PantallaConversacionTutor(
          cuenta: widget.cuenta,
          estudiante: estudiante,
        ),
      ),
    );
    if (mounted) await _controlador.cargar();
  }

  @override
  Widget build(BuildContext context) {
    return PantallaGestion(
      titulo: 'Mensajes',
      acciones: [
        IconButton(
          tooltip: 'Actualizar',
          onPressed: _controlador.cargar,
          icon: const Icon(Icons.refresh_rounded),
        ),
      ],
      cuerpo: VistaCarga<List<ResumenChat>>(
        controlador: _controlador,
        constructor: (context, resumenes) => resumenes.isEmpty
            ? const Text('No tienes alumnos asignados.')
            : Column(
                children: [
                  for (final resumen in resumenes)
                    Card(
                      child: ListTile(
                        leading: const Icon(Icons.chat_rounded),
                        title: Text(resumen.estudiante.nombre),
                        subtitle: Text(
                          resumen.sinLeer == 0
                              ? 'Sin mensajes nuevos'
                              : resumen.sinLeer == 1
                              ? '1 mensaje nuevo'
                              : '${resumen.sinLeer} mensajes nuevos',
                        ),
                        trailing: resumen.sinLeer == 0
                            ? null
                            : Badge(label: Text('${resumen.sinLeer}')),
                        onTap: () => _abrir(resumen.estudiante),
                      ),
                    ),
                ],
              ),
      ),
    );
  }
}

/// Conversación del tutor con un alumno: el historial y un campo para
/// responder (HU-30, T-148).
class PantallaConversacionTutor extends StatefulWidget {
  const PantallaConversacionTutor({
    super.key,
    required this.cuenta,
    required this.estudiante,
  });

  final Cuenta cuenta;
  final Estudiante estudiante;

  @override
  State<PantallaConversacionTutor> createState() =>
      _PantallaConversacionTutorState();
}

class _PantallaConversacionTutorState extends State<PantallaConversacionTutor> {
  late final ConversacionControlador _controlador;
  final _texto = TextEditingController();
  String? _error;

  @override
  void initState() {
    super.initState();
    _controlador = ConversacionControlador(
      repositorio: context.read<RepositorioChat>(),
      idEstudiante: widget.estudiante.id,
      idAutor: widget.cuenta.id,
      nombreAutor: widget.cuenta.nombre,
      esEstudiante: false,
    );
    unawaited(_controlador.cargar());
  }

  @override
  void dispose() {
    _texto.dispose();
    _controlador.dispose();
    super.dispose();
  }

  Future<void> _enviar() async {
    final error = await _controlador.enviar(_texto.text);
    if (!mounted) return;
    setState(() => _error = error);
    if (error == null) _texto.clear();
  }

  @override
  Widget build(BuildContext context) {
    final esquema = Theme.of(context).colorScheme;
    return PantallaGestion(
      titulo: 'Mensajes de ${widget.estudiante.nombre}',
      desplazable: false,
      cuerpo: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: VistaCarga<List<Mensaje>>(
              controlador: _controlador,
              constructor: (context, mensajes) => mensajes.isEmpty
                  ? const Center(child: Text('Todavía no hay mensajes.'))
                  : ListView(
                      reverse: true,
                      children: [
                        // Con reverse, el primero (el más reciente) va abajo.
                        for (final mensaje
                            in _controlador.enOrdenDeLlegada.reversed)
                          Align(
                            alignment: mensaje.deEstudiante
                                ? Alignment.centerLeft
                                : Alignment.centerRight,
                            child: Card(
                              color: mensaje.deEstudiante
                                  ? ColorPastel.menta.fondo
                                  : ColorPastel.cielo.fondo,
                              child: Padding(
                                padding: const EdgeInsets.all(12),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      mensaje.texto,
                                      style: Theme.of(
                                        context,
                                      ).textTheme.titleMedium,
                                    ),
                                    Text(
                                      '${mensaje.nombreAutor} · '
                                      '${_cuando(mensaje.enviadoEn)}',
                                      style: TextStyle(
                                        color: esquema.onSurfaceVariant,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
            ),
          ),
          const SizedBox(height: Dimensiones.espaciadoPequeno),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: TextField(
                  controller: _texto,
                  maxLength: longitudMaximaMensaje,
                  decoration: InputDecoration(
                    labelText: 'Escribe un mensaje',
                    hintText: 'Frases cortas y sencillas',
                    errorText: _error,
                  ),
                  onSubmitted: (_) => _enviar(),
                ),
              ),
              const SizedBox(width: Dimensiones.espaciadoPequeno),
              FilledButton.icon(
                onPressed: _enviar,
                icon: const Icon(Icons.send_rounded),
                label: const Text('Enviar'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
