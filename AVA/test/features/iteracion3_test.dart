import 'package:ava/core/utilidades/controlador_carga.dart';
import 'package:ava/features/agenda/dominio/vista_agenda.dart';
import 'package:ava/features/autenticacion/dominio/cuenta.dart';
import 'package:ava/features/autenticacion/dominio/repositorio_autenticacion_firebase.dart';
import 'package:ava/features/autenticacion/dominio/rol.dart';
import 'package:ava/features/autenticacion/logica/permisos.dart';
import 'package:ava/features/aulas/dominio/repositorio_aulas_simulado.dart';
import 'package:ava/features/chat/dominio/mensaje.dart';
import 'package:ava/features/chat/dominio/repositorio_chat.dart';
import 'package:ava/features/chat/dominio/repositorio_chat_simulado.dart';
import 'package:ava/features/chat/logica/chat_controladores.dart';
import 'package:ava/features/familia/logica/familia_controladores.dart';
import 'package:ava/features/otras_tareas/dominio/repositorio_tareas_centro_simulado.dart';
import 'package:ava/features/otras_tareas/dominio/tarea_centro.dart';
import 'package:ava/features/otras_tareas/logica/otras_tareas_controladores.dart';
import 'package:ava/features/perfil/dominio/preferencias_accesibilidad.dart';
import 'package:ava/features/perfil/dominio/repositorio_estudiantes_simulado.dart';
import 'package:ava/features/tareas/dominio/repositorio_tareas_simulado.dart';
import 'package:ava/features/tareas/dominio/tarea_agenda.dart';
import 'package:flutter_test/flutter_test.dart';

import '../ayudas_prueba.dart';

void main() {
  // Lunes 14 de diciembre de 2026, a las 9.
  DateTime reloj() => DateTime(2026, 12, 14, 9);
  const admin = Cuenta(id: 'admin', nombre: 'Lucía', rol: Rol.administrador);
  const javier = Cuenta(id: 'javier', nombre: 'Javier', rol: Rol.tutor);
  const ana = Cuenta(id: 'ana', nombre: 'Ana', rol: Rol.tutor);
  const familia = Cuenta(
    id: 'familia',
    nombre: 'Rosa',
    rol: Rol.tutor,
    esFamiliar: true,
  );

  late RepositorioEstudiantesSimulado estudiantes;
  late RepositorioAulasSimulado aulas;
  late RepositorioTareasCentroSimulado tareasCentro;
  late RepositorioTareasSimulado tareas;
  late RepositorioChatSimulado chat;

  setUp(() {
    final almacen = almacenDePrueba();
    estudiantes = RepositorioEstudiantesSimulado(almacen);
    aulas = RepositorioAulasSimulado(almacen);
    tareasCentro = RepositorioTareasCentroSimulado(almacen);
    tareas = RepositorioTareasSimulado(almacen);
    chat = RepositorioChatSimulado(almacen);
  });

  group('HU-10 y HU-14: vistas de «Mi agenda» (T-157, T-158)', () {
    test('sin «Ahora y después» y con el fin de semana aparte', () {
      expect(VistaAgenda.values.map((v) => v.nombre), [
        'Hoy',
        'Semana',
        'Fin de semana',
      ]);
      expect(const PreferenciasAccesibilidad().vistasAgenda, {
        VistaAgenda.semanal,
        VistaAgenda.finDeSemana,
        VistaAgenda.diaria,
      });
    });

    test('los datos antiguos se traducen al formato nuevo', () {
      // Antes «Semana» incluía el fin de semana y existía «Ahora y después».
      expect(VistaAgenda.desdeGuardadas(['semanal', 'siguienteTarea'], null), {
        VistaAgenda.semanal,
        VistaAgenda.finDeSemana,
      });
      // Con el formato nuevo, el tutor puede quitar el fin de semana.
      expect(VistaAgenda.desdeGuardadas(['semanal'], 3), {VistaAgenda.semanal});
    });

    test('las vistas elegidas se guardan y se recuperan', () {
      const p = PreferenciasAccesibilidad(vistasAgenda: {VistaAgenda.diaria});
      expect(PreferenciasAccesibilidad.fromMap(p.toMap()).vistasAgenda, {
        VistaAgenda.diaria,
      });
    });
  });

  group('HU-35 y HU-33: otras tareas y reprografía', () {
    GestionTareasCentroControlador panel() => GestionTareasCentroControlador(
      repositorio: tareasCentro,
      estudiantes: estudiantes,
      aulas: aulas,
    );

    test('reprografía existe siempre y no se puede quitar (T-151)', () async {
      final gestion = panel();
      await gestion.cargar();
      expect(gestion.datos!.map((t) => t.id), contains('reprografia'));
      expect(gestion.datos!.first.conPeticiones, isTrue);
      expect(await gestion.eliminar(TareaCentro.reprografia), isNotNull);
      expect(
        () => tareasCentro.eliminar(TareaCentro.idReprografia),
        throwsA(isA<ErrorConMensaje>()),
      );
    });

    test('el tutor crea, cambia y quita tareas (T-150)', () async {
      final gestion = panel();
      await gestion.cargar();
      expect(await gestion.crear(nombre: ''), isNotNull);
      expect(await gestion.crear(nombre: 'reprografía'), isNotNull);

      expect(await gestion.crear(nombre: 'Huerto'), isNull);
      final huerto = gestion.datos!.firstWhere((t) => t.nombre == 'Huerto');
      expect(
        await gestion.actualizar(huerto.copyWith(nombre: 'Huerto escolar')),
        isNull,
      );
      expect(gestion.datos!.map((t) => t.nombre), contains('Huerto escolar'));

      expect(await gestion.eliminar(gestion.elegida!), isNull);
      expect(gestion.datos!.map((t) => t.nombre), ['Reprografía']);
    });

    test(
      'un único encargado de entre todos los alumnos (T-142, T-152)',
      () async {
        final gestion = panel();
        await gestion.cargar();
        // Se elige entre los alumnos de todas las clases.
        expect(
          gestion.estudiantesCentro.map((e) => e.idAula).toSet().length,
          greaterThan(1),
        );
        await gestion.elegirEncargado('e01');
        expect(
          (await tareasCentro.listar())
              .firstWhere((t) => t.esReprografia)
              .idEncargado,
          'e01',
        );
        await gestion.elegirEncargado(null);
        expect(gestion.elegida!.idEncargado, isNull);
      },
    );

    test(
      'el alumno marca los días y el encargado ve quién va (T-155)',
      () async {
        final diego = (await estudiantes.obtener('e01'))!;
        final carlos = (await estudiantes.obtener('e02'))!;
        const tarea = TareaCentro(
          id: TareaCentro.idReprografia,
          nombre: 'Reprografía',
          idEncargado: 'e02',
          conPeticiones: true,
        );

        final propio = TareaCentroEstudianteControlador(
          repositorio: tareasCentro,
          tarea: tarea,
          estudiante: diego,
          reloj: reloj,
        );
        await propio.cargar();
        expect(propio.datos!.map((d) => d.dia.weekday), [1, 2, 3, 4, 5]);
        expect(propio.esEncargado, isFalse);

        await propio.cambiar(propio.datos!.first);
        expect(propio.datos!.first.va, isTrue);
        // Como en el comedor, los demás días sin responder quedan en «no va».
        expect(propio.datos!.skip(1).every((d) => d.va == false), isTrue);

        final lista = ListaTareaCentroControlador(
          repositorio: tareasCentro,
          estudiantes: estudiantes,
          aulas: aulas,
          tarea: tarea,
          fecha: DateTime(2026, 12, 14),
          idActor: carlos.id,
        );
        await lista.cargar();
        expect(lista.van.map((e) => e.nombre), ['Diego']);

        // El tutor corrige la lista (T-153).
        await lista.marcar(diego, va: false);
        expect(lista.van, isEmpty);
        expect(
          lista.datos!
              .firstWhere((f) => f.estudiante.id == 'e01')
              .respuesta!
              .origen,
          OrigenParticipacion.tutor,
        );
      },
    );

    test('encargos de reprografía: pasos, día y orden (T-143)', () async {
      final delTutor = PeticionesControlador(
        repositorio: tareasCentro,
        tarea: TareaCentro.reprografia,
        idActor: 'javier',
        nombreActor: 'Javier',
        reloj: reloj,
      );
      // En reprografía hacen falta la clase, las copias, a quién y el día.
      expect(await delTutor.crear(texto: '   '), isNotNull);
      expect(await delTutor.crear(texto: 'Ficha de sumas'), isNotNull);

      expect(
        await delTutor.crear(
          texto: 'Horario del aula',
          idAula: '1A',
          nombreAula: '1ºA',
          copias: 3,
          entregarA: 'Pepe',
          paraDia: DateTime(2026, 12, 21),
        ),
        isNull,
      );
      expect(
        await delTutor.crear(
          texto: 'Ficha de sumas',
          idAula: '2A',
          nombreAula: '2ºA',
          copias: 25,
          entregarA: 'Javier',
          paraDia: DateTime(2026, 12, 18),
        ),
        isNull,
      );
      // Primero el que hace falta antes.
      expect(delTutor.pendientes.map((p) => p.texto), [
        'Ficha de sumas',
        'Horario del aula',
      ]);
      final ficha = delTutor.pendientes.first;
      expect(ficha.pasos.map((p) => '${p.antes} ${p.dato}'), [
        'Ve a la clase 2ºA',
        'Imprime 25 copias',
        'Llévaselas a Javier',
      ]);
      expect(ficha.resumen, 'Ir a 2ºA · 25 copias · Llevar a Javier');

      final delEncargado = PeticionesControlador(
        repositorio: tareasCentro,
        tarea: TareaCentro.reprografia,
        idActor: 'e02',
      );
      await delEncargado.cargar();
      await delEncargado.marcar(delEncargado.pendientes.first, hecha: true);
      expect(delEncargado.pendientes.map((p) => p.texto), ['Horario del aula']);
      // Los hechos van al final.
      expect(delEncargado.datos!.last.hecha, isTrue);
      expect(delEncargado.datos!.last.hechaPor, 'e02');
    });

    test('reprografía solo la ve su encargado', () async {
      await tareasCentro.guardar(
        TareaCentro.reprografia.copyWith(idEncargado: 'e02'),
      );
      await tareasCentro.guardar(
        const TareaCentro(id: 'huerto', nombre: 'Huerto'),
      );
      final deDiego = TareasCentroControlador(
        tareasCentro,
        idEstudiante: 'e01',
      );
      await deDiego.cargar();
      expect(deDiego.datos!.map((t) => t.nombre), ['Huerto']);

      final deCarlos = TareasCentroControlador(
        tareasCentro,
        idEstudiante: 'e02',
      );
      await deCarlos.cargar();
      expect(deCarlos.datos!.map((t) => t.nombre), ['Huerto', 'Reprografía']);
    });

    test('solo administración y tutores del centro las gestionan', () {
      expect(Permisos.puedeGestionarTareasCentro(admin), isTrue);
      expect(Permisos.puedeGestionarTareasCentro(javier), isTrue);
      expect(Permisos.puedeGestionarTareasCentro(familia), isFalse);
    });
  });

  group('HU-31: rutinas para casa', () {
    test('el familiar crea una rutina con pasos para su hijo', () async {
      final rutinas = RutinasCasaControlador(
        cuenta: familia,
        estudiantes: estudiantes,
        aulas: aulas,
        tareas: tareas,
        reloj: reloj,
      );
      await rutinas.cargar();
      // Solo ve al alumno vinculado a su cuenta (Diego).
      expect(rutinas.alumnos.map((e) => e.nombre), ['Diego']);
      final antes = rutinas.datos!.length;

      final lunes = DateTime(2026, 12, 14);
      await tareas.guardar(
        Tarea(
          id: tareas.nuevoId('tarea'),
          idEstudiante: 'e01',
          titulo: 'Lavarse los dientes',
          tipo: TipoTarea.domestica,
          inicio: lunes.add(const Duration(hours: 21)),
          fin: lunes.add(const Duration(hours: 21, minutes: 10)),
          creadaPor: 'familia',
          diasSemana: const [1, 2, 3, 4, 5, 6, 7],
          pasos: const [
            PasoTarea('Coge el cepillo'),
            PasoTarea('Pon la pasta'),
            PasoTarea('Cepíllate'),
          ],
        ),
      );
      await rutinas.cargar();
      // Una sola vez, aunque se repita todos los días.
      expect(rutinas.datos!.length, antes + 1);
      final rutina = rutinas.datos!.firstWhere(
        (t) => t.titulo == 'Lavarse los dientes',
      );
      expect(rutina.pasos, hasLength(3));
      expect(Permisos.puedeCrearRutinasCasa(familia), isTrue);
      rutinas.dispose();
    });
  });

  group('HU-32: progreso desde casa', () {
    test('tareas del colegio terminadas y resumen por día', () async {
      final progreso = ProgresoFamiliaControlador(
        cuenta: familia,
        estudiantes: estudiantes,
        aulas: aulas,
        tareas: tareas,
        reloj: reloj,
        intervalo: const Duration(hours: 1),
      );
      await progreso.cargar();
      expect(progreso.alumnos.map((e) => e.nombre), ['Diego']);
      expect(progreso.resumen.map((r) => r.dia.weekday), [1, 2, 3, 4, 5]);
      expect(progreso.terminadas, isEmpty);

      final primera = progreso.datos!.firstWhere((t) => t.inicio.day == 14);
      await tareas.actualizarEstado(
        primera.id,
        EstadoTarea.completada,
        idActor: 'e01',
      );
      await progreso.cargar();
      expect(progreso.terminadas.map((t) => t.titulo), [primera.titulo]);
      final lunes = progreso.resumen.first;
      expect(lunes.terminadas, 1);
      expect(lunes.total, greaterThan(1));
      progreso.dispose();
    });

    test('solo la cuenta familiar ve esta pantalla', () {
      expect(Permisos.puedeVerProgresoFamilia(familia), isTrue);
      expect(Permisos.puedeVerProgresoFamilia(javier), isFalse);
      expect(Permisos.puedeVerProgresoFamilia(admin), isFalse);
    });

    test('un tutor sin alumnos vinculados no ve a nadie (T-137)', () async {
      const otraFamilia = Cuenta(
        id: 'otra',
        nombre: 'Otra',
        rol: Rol.tutor,
        esFamiliar: true,
      );
      final progreso = ProgresoFamiliaControlador(
        cuenta: otraFamilia,
        estudiantes: estudiantes,
        aulas: aulas,
        tareas: tareas,
        reloj: reloj,
        intervalo: const Duration(hours: 1),
      );
      await progreso.cargar();
      expect(progreso.alumnos, isEmpty);
      expect(progreso.datos, isEmpty);
      progreso.dispose();
    });
  });

  test('la familia ve «Mis hijos» en lugar de «Mis alumnos»', () {
    expect(Permisos.nombreListaAlumnos(familia), 'Mis hijos');
    expect(Permisos.nombreListaAlumnos(javier), 'Mis alumnos');
    expect(Permisos.nombreListaAlumnos(admin), 'Alumnos');
  });

  group('HU-34: cambiar la clave de un alumno', () {
    test('solo la administración o su profesor del centro', () async {
      final diego = (await estudiantes.obtener('e01'))!;
      final lista = await aulas.obtenerAulas();
      expect(Permisos.puedeCambiarClaveAlumno(admin, diego, lista), isTrue);
      // Javier es el tutor del aula de Diego (1ºA).
      expect(Permisos.puedeCambiarClaveAlumno(javier, diego, lista), isTrue);
      expect(Permisos.puedeCambiarClaveAlumno(ana, diego, lista), isFalse);
      // El familiar gestiona a Diego, pero no le cambia la clave.
      expect(Permisos.puedeGestionarEstudiante(familia, diego, lista), isTrue);
      expect(Permisos.puedeCambiarClaveAlumno(familia, diego, lista), isFalse);
    });

    test('los errores del servidor se explican con claridad', () {
      expect(
        RepositorioAutenticacionFirebase.mensajeCambioClave(
          'permission-denied',
        ),
        contains('su profesor'),
      );
      expect(
        RepositorioAutenticacionFirebase.mensajeCambioClave('not-found'),
        contains('alumno'),
      );
      expect(
        RepositorioAutenticacionFirebase.mensajeCambioClave('internal'),
        contains('No se ha podido'),
      );
    });
  });

  group('HU-30: chat accesible con el tutor', () {
    test('el alumno envía una frase y el tutor responde (T-148)', () async {
      final delAlumno = ConversacionControlador(
        repositorio: chat,
        idEstudiante: 'e01',
        idAutor: 'e01',
        nombreAutor: 'Diego',
        esEstudiante: true,
        reloj: reloj,
      );
      final frase = frasesRapidas.first;
      expect(
        await delAlumno.enviar(frase.texto, pictograma: frase.pictograma),
        isNull,
      );
      expect(await delAlumno.enviar('  '), isNotNull);

      // El tutor ve un mensaje sin leer.
      final lista = ChatsTutorControlador(
        repositorio: chat,
        estudiantes: estudiantes,
        aulas: aulas,
        cuenta: javier,
      );
      await lista.cargar();
      expect(lista.datos!.first.estudiante.nombre, 'Diego');
      expect(lista.datos!.first.sinLeer, 1);

      final delTutor = ConversacionControlador(
        repositorio: chat,
        idEstudiante: 'e01',
        idAutor: 'javier',
        nombreAutor: 'Javier',
        esEstudiante: false,
        reloj: () => DateTime(2026, 12, 14, 9, 5),
      );
      await delTutor.cargar();
      expect(await delTutor.enviar('Ahora voy, Diego.'), isNull);
      await lista.cargar();
      expect(lista.datos!.first.sinLeer, 0);

      // El alumno ve la respuesta primero y se marca como leída.
      expect(sinLeer(await chat.mensajes('e01'), paraEstudiante: true), 1);
      await delAlumno.cargar();
      expect(delAlumno.ultimo!.texto, 'Ahora voy, Diego.');
      expect(sinLeer(await chat.mensajes('e01'), paraEstudiante: true), 0);
      expect(delAlumno.datos!.first.pictograma, frase.pictograma);
    });

    test('los mensajes llegan solos, sin enviar ni recargar', () async {
      final delAlumno = ConversacionControlador(
        repositorio: chat,
        idEstudiante: 'e01',
        idAutor: 'e01',
        nombreAutor: 'Diego',
        esEstudiante: true,
        reloj: () => DateTime(2026, 12, 14, 9),
      );
      final delTutor = ConversacionControlador(
        repositorio: chat,
        idEstudiante: 'e01',
        idAutor: 'javier',
        nombreAutor: 'Javier',
        esEstudiante: false,
        reloj: () => DateTime(2026, 12, 14, 9, 1),
      );
      await delAlumno.cargar();
      await delTutor.cargar();

      await delAlumno.enviar('Necesito ayuda');
      await pumpEventQueue();
      expect(delTutor.ultimo?.texto, 'Necesito ayuda');

      await delTutor.enviar('Ahora voy, Diego.');
      await pumpEventQueue();
      expect(delAlumno.ultimo?.texto, 'Ahora voy, Diego.');
      // Con la conversación abierta, el alumno ya lo ha leído.
      expect(sinLeer(await chat.mensajes('e01'), paraEstudiante: true), 0);

      delAlumno.dispose();
      delTutor.dispose();
    });

    test('siempre del más antiguo al más reciente, como en WhatsApp', () {
      Mensaje mensaje(String id, DateTime enviadoEn) => Mensaje(
        id: id,
        idEstudiante: 'e01',
        idAutor: 'e01',
        deEstudiante: true,
        texto: id,
        enviadoEn: enviadoEn,
      );
      // Llegan desordenados y uno con la hora en UTC (otro dispositivo).
      final ordenados = enOrden([
        mensaje('tercero', DateTime(2026, 12, 14, 9, 30)),
        mensaje('primero', DateTime(2026, 12, 14, 9)),
        mensaje('segundo', DateTime(2026, 12, 14, 9, 10).toUtc()),
      ]);
      expect(ordenados.map((m) => m.id), ['primero', 'segundo', 'tercero']);

      // La hora se guarda en UTC y se lee igual en cualquier dispositivo.
      final ida = mensaje('x', DateTime(2026, 12, 14, 9, 10));
      final vuelta = Mensaje.fromMap('x', ida.toMap());
      expect(vuelta.enviadoEn.isAtSameMomentAs(ida.enviadoEn), isTrue);
    });

    test('mensajes demasiado largos no se envían', () async {
      final delTutor = ConversacionControlador(
        repositorio: chat,
        idEstudiante: 'e01',
        idAutor: 'javier',
        nombreAutor: 'Javier',
        esEstudiante: false,
      );
      expect(
        await delTutor.enviar('a' * (longitudMaximaMensaje + 1)),
        isNotNull,
      );
    });

    test('los profesores y la administración; la familia no', () {
      expect(Permisos.puedeUsarChat(javier), isTrue);
      expect(Permisos.puedeUsarChat(familia), isFalse);
      expect(Permisos.puedeUsarChat(admin), isTrue);
    });
  });
}
