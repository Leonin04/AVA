import 'dart:async';

import 'package:ava/core/servicios/servicio_notificaciones.dart';
import 'package:ava/core/servicios/servicio_push.dart';
import 'package:ava/features/autenticacion/dominio/cuenta.dart';
import 'package:ava/features/autenticacion/dominio/rol.dart';
import 'package:ava/features/autenticacion/logica/sesion_controlador.dart';
import 'package:ava/features/avisos/dominio/repositorio_dispositivos.dart';
import 'package:ava/features/avisos/logica/avisos_estudiante_controlador.dart';
import 'package:ava/features/avisos/logica/avisos_personal_controlador.dart';
import 'package:ava/features/perfil/dominio/repositorio_estudiantes_simulado.dart';
import 'package:ava/features/tareas/dominio/repositorio_tareas_simulado.dart';
import 'package:ava/features/tareas/dominio/tarea_agenda.dart';
import 'package:flutter_test/flutter_test.dart';

import '../ayudas_prueba.dart';

/// Push de prueba: da siempre el mismo dispositivo y deja enviar mensajes.
class _PushDePrueba implements ServicioPush {
  final _mensajes = StreamController<MensajePush>.broadcast();
  final _abiertos = StreamController<MensajePush>.broadcast();
  int registros = 0;

  void llega(String titulo, String cuerpo, {String? id}) =>
      _mensajes.add((titulo: titulo, cuerpo: cuerpo, idNotificacion: id));

  void abre(String id) =>
      _abiertos.add((titulo: 'AVA', cuerpo: '', idNotificacion: id));

  @override
  Stream<MensajePush> get abiertos => _abiertos.stream;

  @override
  Future<String?> registrar() async {
    registros++;
    return 'tableta-1';
  }

  @override
  Stream<MensajePush> get enPrimerPlano => _mensajes.stream;
}

void main() {
  // Lunes 14 de diciembre de 2026, a las 8.
  DateTime reloj() => DateTime(2026, 12, 14, 8);
  const javier = Cuenta(id: 'javier', nombre: 'Javier', rol: Rol.tutor);

  group('RF-25 y T-130: avisos programados en el dispositivo', () {
    late RepositorioTareasSimulado tareas;
    late RepositorioEstudiantesSimulado estudiantes;
    late NotificacionesEnMemoria notificaciones;
    late SesionControlador sesion;
    late AvisosEstudianteControlador avisos;

    setUp(() async {
      final almacen = almacenDePrueba();
      tareas = RepositorioTareasSimulado(almacen);
      estudiantes = RepositorioEstudiantesSimulado(almacen);
      notificaciones = NotificacionesEnMemoria();
      sesion = SesionControlador();
      avisos = AvisosEstudianteControlador(
        tareas: tareas,
        sesion: sesion,
        notificaciones: notificaciones,
        reloj: reloj,
        intervalo: const Duration(hours: 1),
        intervaloProgramacion: const Duration(hours: 1),
      );
      // La asamblea del lunes avisa 10 minutos antes.
      final lunes = await tareas.obtenerTareas(
        idEstudiante: 'e01',
        desde: DateTime(2026, 12, 14),
        hasta: DateTime(2026, 12, 15),
      );
      await tareas.guardar(lunes.first.copyWith(avisoMinutos: 10));
    });

    tearDown(() => avisos.dispose());

    test('al entrar se programan los avisos de los próximos días', () async {
      sesion.iniciarComoEstudiante((await estudiantes.obtener('e01'))!);
      await avisos.programar();

      expect(notificaciones.programados, isNotEmpty);
      final primero = notificaciones.programados.first;
      expect(primero.momento, DateTime(2026, 12, 14, 8, 50));
      expect(primero.titulo, 'Prepárate: Asamblea');
      expect(primero.cuerpo, contains('Dentro de 10 minutos'));
      // Todos en el futuro y dentro de la semana.
      expect(
        notificaciones.programados.every(
          (a) =>
              a.momento.isAfter(reloj()) &&
              a.momento.isBefore(DateTime(2026, 12, 21)),
        ),
        isTrue,
      );
    });

    test(
      'al salir se quitan: la tableta la comparten varios alumnos',
      () async {
        sesion.iniciarComoEstudiante((await estudiantes.obtener('e01'))!);
        await avisos.programar();
        expect(notificaciones.programados, isNotEmpty);

        sesion.cerrarSesion();
        await Future<void>.delayed(Duration.zero);
        expect(notificaciones.programados, isEmpty);
      },
    );

    test('si el alumno ya ha empezado la tarea, su aviso se quita', () async {
      sesion.iniciarComoEstudiante((await estudiantes.obtener('e01'))!);
      await avisos.programar();
      expect(
        notificaciones.programados.any(
          (a) => a.momento == DateTime(2026, 12, 14, 8, 50),
        ),
        isTrue,
      );

      final lunes = await tareas.obtenerTareas(
        idEstudiante: 'e01',
        desde: DateTime(2026, 12, 14),
        hasta: DateTime(2026, 12, 15),
      );
      final asamblea = lunes.firstWhere((t) => t.avisoMinutos != null);
      await tareas.actualizarEstado(asamblea.id, EstadoTarea.enCurso);
      await avisos.programar();
      expect(
        notificaciones.programados.any(
          (a) => a.momento == DateTime(2026, 12, 14, 8, 50),
        ),
        isFalse,
      );
    });

    test('si se quita la antelación, el aviso desaparece (T-131)', () async {
      sesion.iniciarComoEstudiante((await estudiantes.obtener('e01'))!);
      await avisos.programar();
      final antes = notificaciones.programados.length;

      final lunes = await tareas.obtenerTareas(
        idEstudiante: 'e01',
        desde: DateTime(2026, 12, 14),
        hasta: DateTime(2026, 12, 15),
      );
      final asamblea = lunes.firstWhere((t) => t.avisoMinutos != null);
      await tareas.guardar(
        Tarea(
          id: asamblea.id,
          idEstudiante: asamblea.idEstudiante,
          titulo: asamblea.titulo,
          inicio: asamblea.inicio,
          fin: asamblea.fin,
          tipo: asamblea.tipo,
          pictograma: asamblea.pictograma,
          creadaPor: asamblea.creadaPor,
        ),
      );
      await avisos.programar();
      expect(notificaciones.programados.length, antes - 1);
    });
  });

  group('RF-35 y RF-38: push al personal', () {
    test(
      'el tutor apunta su dispositivo al entrar y lo quita al salir',
      () async {
        final sesion = SesionControlador();
        final push = _PushDePrueba();
        final dispositivos = RepositorioDispositivosEnMemoria();
        final notificaciones = NotificacionesEnMemoria();
        final personal = AvisosPersonalControlador(
          sesion: sesion,
          push: push,
          notificaciones: notificaciones,
          dispositivos: dispositivos,
        );

        sesion.iniciarGestion(javier);
        await Future<void>.delayed(Duration.zero);
        await Future<void>.delayed(Duration.zero);
        expect(dispositivos.registrados['javier'], {'tableta-1'});
        expect(personal.token, 'tableta-1');

        // Con la app abierta, el aviso se muestra en el dispositivo.
        push.llega('Mensaje de Diego', 'Necesito ayuda');
        await Future<void>.delayed(Duration.zero);
        expect(notificaciones.mostrados.single.titulo, 'Mensaje de Diego');

        sesion.cerrarSesion();
        await Future<void>.delayed(Duration.zero);
        await Future<void>.delayed(Duration.zero);
        expect(dispositivos.registrados['javier'], isEmpty);
        personal.dispose();
      },
    );

    test('RI06: el aviso que el tutor abre queda como leído', () async {
      final sesion = SesionControlador();
      final push = _PushDePrueba();
      final dispositivos = RepositorioDispositivosEnMemoria();
      final personal = AvisosPersonalControlador(
        sesion: sesion,
        push: push,
        notificaciones: NotificacionesEnMemoria(),
        dispositivos: dispositivos,
      );

      // La app se abre tocando el aviso, antes de que entre el tutor.
      push.abre('aviso-1');
      await Future<void>.delayed(Duration.zero);
      expect(dispositivos.leidas, isEmpty);

      sesion.iniciarGestion(javier);
      for (var i = 0; i < 4; i++) {
        await Future<void>.delayed(Duration.zero);
      }
      expect(dispositivos.leidas['javier'], {'aviso-1'});

      // Con la app abierta, el aviso se muestra y queda leído.
      push.llega('Diego: No ha empezado', '«Asamblea»', id: 'aviso-2');
      await Future<void>.delayed(Duration.zero);
      expect(dispositivos.leidas['javier'], {'aviso-1', 'aviso-2'});
      personal.dispose();
    });

    test('un alumno no apunta su dispositivo para el push', () async {
      final almacen = almacenDePrueba();
      final sesion = SesionControlador();
      final push = _PushDePrueba();
      final personal = AvisosPersonalControlador(
        sesion: sesion,
        push: push,
        notificaciones: NotificacionesEnMemoria(),
        dispositivos: RepositorioDispositivosEnMemoria(),
      );
      sesion.iniciarComoEstudiante(
        (await RepositorioEstudiantesSimulado(almacen).obtener('e01'))!,
      );
      await Future<void>.delayed(Duration.zero);
      expect(push.registros, 0);
      personal.dispose();
    });
  });
}
