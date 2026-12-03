import 'dart:math' as math;

import 'package:ava/core/constantes/dimensiones.dart';
import 'package:ava/core/constantes/paleta.dart';
import 'package:ava/core/servicios/servicio_voz.dart';
import 'package:ava/core/tema/tema_app.dart';
import 'package:ava/core/utilidades/formato_fecha.dart';
import 'package:ava/features/agenda/logica/calculos_agenda.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'ayudas_prueba.dart';

/// Pruebas de la app completa con los datos de prueba, en una tableta
/// horizontal de 1280 × 800.
void main() {
  group('Flujo del estudiante', () {
    testWidgets('Diego entra con pictogramas y abre su agenda del día', (
      tester,
    ) async {
      await arrancarApp(tester);
      expect(
        find.bySemanticsLabel('AVA, Agenda Virtual Accesible'),
        findsOneWidget,
      );
      expect(find.text('1ºA'), findsOneWidget);

      await entrarComoDiego(tester);
      expect(find.text('Hola, Diego'), findsOneWidget);

      await pulsar(tester, 'Mi agenda');
      expect(find.text('Semana'), findsOneWidget);
      expect(find.text('Ahora y después'), findsOneWidget);

      await pulsar(tester, 'Hoy');
      expect(find.text('Ver'), findsWidgets);
    });

    testWidgets('una clave incorrecta muestra un aviso y no deja entrar', (
      tester,
    ) async {
      await arrancarApp(tester);
      await pulsar(tester, '1ºA');
      await pulsar(tester, 'Lucía');

      for (final pictograma in ['Coche', 'Perro', 'Flor']) {
        await pulsar(tester, pictograma);
      }
      expect(find.text('No es correcto. Prueba otra vez.'), findsOneWidget);
      expect(find.text('Hola, Lucía'), findsOneWidget); // Sigue en el login.
      expect(find.text('Mi agenda'), findsNothing);
    });

    testWidgets('Marta entra con su número', (tester) async {
      await arrancarApp(tester);
      await pulsar(tester, '1ºA');
      await pulsar(tester, 'Marta');
      for (final cifra in [1, 2, 3, 4]) {
        await tester.tap(find.bySemanticsLabel('$cifra'));
        await tester.pumpAndSettle();
      }
      expect(find.text('Mi agenda'), findsOneWidget);
    });

    testWidgets('el botón Ayuda está en todas las pantallas y la lee en voz', (
      tester,
    ) async {
      final voz = await arrancarApp(tester) as ServicioVozSilencioso;
      // Álex tiene activado «Leer en voz alta».
      await entrarConPictogramas(tester, 'Álex', ['Sol', 'Casa', 'Perro']);

      await pulsar(tester, 'Ayuda');
      expect(find.textContaining('Levanta la mano'), findsOneWidget);
      expect(voz.dichos.last, contains('Levanta la mano'));
      await pulsar(tester, 'Volver');

      await pulsar(tester, 'Escuchar');
      expect(voz.dichos.last, contains('Hola, Álex'));
    });

    testWidgets('T-81: «Escuchar» en Hoy lee las tareas del día', (
      tester,
    ) async {
      final voz = await arrancarApp(tester) as ServicioVozSilencioso;
      await entrarComoDiego(tester);
      await pulsar(tester, 'Mi agenda');
      await pulsar(tester, 'Hoy');

      await pulsar(tester, 'Escuchar');
      expect(voz.dichos.last, contains('Tus tareas son'));
      expect(voz.dichos.last, contains('Asamblea a las 9:00'));
    });

    testWidgets('sin voz activada, Ayuda no habla pero «Escuchar» sí', (
      tester,
    ) async {
      final voz = await arrancarApp(tester) as ServicioVozSilencioso;
      await entrarComoDiego(tester);

      await pulsar(tester, 'Ayuda');
      expect(voz.dichos, isEmpty);
      await pulsar(tester, 'Volver');

      await pulsar(tester, 'Escuchar');
      expect(voz.dichos.last, contains('Hola, Diego'));
    });

    testWidgets('cambiar una preferencia cambia toda la app (HU-15)', (
      tester,
    ) async {
      await arrancarApp(tester);
      await entrarComoDiego(tester);
      await pulsar(tester, 'Mi perfil');

      // El perfil tiene un botón por apartado; cada uno abre su submenú.
      expect(find.text('Tamaño de letra'), findsOneWidget);
      expect(find.text('Color de la app'), findsOneWidget);
      expect(find.text('Dibujos y palabras'), findsOneWidget);
      expect(find.text('Voz'), findsOneWidget);
      // Ya no existen; el contraste y los toques dobles son del tutor.
      expect(find.text('Modo oscuro'), findsNothing);
      expect(find.text('Letra clara'), findsNothing);
      expect(find.text('Botones arriba'), findsNothing);
      expect(find.text('Alto contraste'), findsNothing);
      expect(find.text('Evitar toques dobles'), findsNothing);

      double escala() => MediaQuery.textScalerOf(
        tester.element(find.byType(Scaffold).last),
      ).scale(10);
      final antes = escala();
      await pulsar(tester, 'Tamaño de letra');
      await pulsarEnPaginas(tester, 'Letra muy grande');

      expect(escala(), greaterThan(antes));
      expect(find.byType(Scrollable), findsNothing);
    });

    testWidgets('el color elegido en el perfil cambia el fondo de la app', (
      tester,
    ) async {
      await arrancarApp(tester);
      await entrarComoDiego(tester);
      await pulsar(tester, 'Mi perfil');

      await pulsar(tester, 'Color de la app');
      Color fondo() => Theme.of(
        tester.element(find.text('Color de la app')),
      ).scaffoldBackgroundColor;
      await pulsarEnPaginas(tester, 'Rosa');

      expect(
        fondo(),
        TemaApp.construir(color: ColorPastel.rosa).scaffoldBackgroundColor,
      );
      await tester.runAsync(() => Future.delayed(Dimensiones.esperaDobleToque));
      await pulsarEnPaginas(tester, 'Menta');
      expect(
        fondo(),
        TemaApp.construir(color: ColorPastel.menta).scaffoldBackgroundColor,
      );
    });

    testWidgets('«Escuchar» avisa si el dispositivo no tiene voz', (
      tester,
    ) async {
      await arrancarApp(tester, conVoz: VozNoDisponible());
      await pulsar(tester, 'Escuchar');
      expect(find.textContaining('no tiene voz instalada'), findsOneWidget);
    });

    testWidgets('el botón «Escuchar» se puede quitar y volver a poner', (
      tester,
    ) async {
      await arrancarApp(tester);
      await entrarComoDiego(tester);
      await pulsar(tester, 'Mi perfil');
      await pulsar(tester, 'Voz');
      expect(find.text('Escuchar'), findsOneWidget);

      await pulsarEnPaginas(tester, 'Botón Escuchar');
      expect(find.text('Escuchar'), findsNothing);

      // El botón ignora un segundo toque seguido (evitar dobles toques).
      await tester.runAsync(() => Future.delayed(Dimensiones.esperaDobleToque));
      await pulsarEnPaginas(tester, 'Botón Escuchar');
      expect(find.text('Escuchar'), findsOneWidget);
    });

    testWidgets('sin permiso del tutor el perfil no se puede cambiar', (
      tester,
    ) async {
      await arrancarApp(tester);
      await entrarConPictogramas(tester, 'Lucía', ['Sol', 'Casa', 'Perro']);
      await pulsar(tester, 'Mi perfil');

      expect(
        find.text('Tu profesor elige cómo ves la agenda.'),
        findsOneWidget,
      );
      expect(find.text('Tamaño de letra'), findsNothing);
    });
  });

  group('Sin desplazamiento (pantallas del estudiante)', () {
    testWidgets('ninguna pantalla del recorrido necesita scroll', (
      tester,
    ) async {
      await arrancarApp(tester);
      expect(find.byType(Scrollable), findsNothing, reason: 'Inicio');

      await pulsar(tester, '1ºA');
      expect(find.byType(Scrollable), findsNothing, reason: 'Clase');

      await pulsar(tester, 'Diego');
      expect(find.byType(Scrollable), findsNothing, reason: 'Login');

      for (final pictograma in ['Sol', 'Casa', 'Perro', 'Coche']) {
        await pulsar(tester, pictograma);
      }
      expect(find.byType(Scrollable), findsNothing, reason: 'Menú');

      await pulsar(tester, 'Mi perfil');
      expect(find.byType(Scrollable), findsNothing, reason: 'Perfil');
      await pulsar(tester, 'Atrás');

      await pulsar(tester, 'Mi agenda');
      expect(find.byType(Scrollable), findsNothing, reason: 'Agenda');

      await pulsar(tester, 'Semana');
      expect(find.byType(Scrollable), findsNothing, reason: 'Semana');
      await pulsar(tester, 'Atrás');

      await pulsar(tester, 'Ahora y después');
      expect(find.byType(Scrollable), findsNothing, reason: 'Ahora/después');
      await pulsar(tester, 'Atrás');

      await pulsar(tester, 'Hoy');
      expect(find.byType(Scrollable), findsNothing, reason: 'Día');

      await tester.tap(find.text('Ver').first);
      await tester.pumpAndSettle();
      expect(find.byType(Scrollable), findsNothing, reason: 'Detalle');
      expect(find.text('Empezar'), findsOneWidget);
    });

    testWidgets('con la letra muy grande todo sigue cabiendo (Samuel)', (
      tester,
    ) async {
      await arrancarApp(tester);
      await entrarConPictogramas(tester, 'Samuel', [
        'Sol',
        'Casa',
        'Perro',
      ], aula: '2ºB');
      // Cualquier desbordamiento haría fallar la prueba.
      await pulsar(tester, 'Mi agenda');
      await pulsar(tester, 'Semana');
      await pulsar(tester, 'Atrás');
      await pulsar(tester, 'Hoy');
      expect(find.byType(Scrollable), findsNothing);
    });

    testWidgets('Semana: un día por fila y sus tareas en columnas', (
      tester,
    ) async {
      await arrancarApp(tester);
      await entrarComoDiego(tester);
      await pulsar(tester, 'Mi agenda');
      await pulsar(tester, 'Semana');

      // Solo de lunes a viernes; el fin de semana va aparte.
      const diario = ['Lunes', 'Martes', 'Miércoles', 'Jueves', 'Viernes'];
      for (final dia in diario) {
        expect(find.text(dia), findsOneWidget, reason: dia);
      }
      expect(find.text('Sábado'), findsNothing);
      expect(find.text('Domingo'), findsNothing);

      // Cada día es una fila (de arriba abajo, empezando por hoy o el
      // próximo día de diario) y sus tareas van en columnas por la hora.
      final ys = [
        for (final dia in diario) tester.getCenter(find.text(dia)).dy,
      ];
      expect(ys.toSet(), hasLength(5));
      final hoy = DateTime.now();
      final primero = CalculosAgenda.esFinDeSemana(hoy)
          ? 'Lunes'
          : FormatoFecha.nombreDia(hoy);
      expect(tester.getCenter(find.text(primero)).dy, ys.reduce(math.min));
      final asamblea = tester.getCenter(find.text('Asamblea').first);
      final recreo = tester.getCenter(find.text('Recreo').first);
      // Misma fila (las filas están a casi 100 px unas de otras).
      expect(recreo.dy, closeTo(asamblea.dy, 40));
      expect(recreo.dx, greaterThan(asamblea.dx));

      // En la tableta caben las cinco tareas de cada día: no hace falta
      // «Siguiente».
      expect(find.text('Asamblea'), findsNWidgets(5));
      expect(find.text('Comida'), findsNWidgets(5));
      expect(find.text('Siguiente'), findsNothing);
      expect(find.byType(Scrollable), findsNothing);
    });

    testWidgets('Fin de semana: sábado y domingo aparte', (tester) async {
      await arrancarApp(tester);
      await entrarComoDiego(tester);
      await pulsar(tester, 'Mi agenda');
      await pulsar(tester, 'Fin de semana');

      expect(find.text('Mi fin de semana'), findsOneWidget);
      expect(find.text('Sábado'), findsOneWidget);
      expect(find.text('Domingo'), findsOneWidget);
      expect(find.text('Lunes'), findsNothing);
      expect(find.text('Hacer la cama'), findsNWidgets(2));
    });

    testWidgets('si no cabe, «Siguiente» abajo a la derecha (Samuel)', (
      tester,
    ) async {
      await arrancarApp(tester);
      await entrarConPictogramas(tester, 'Samuel', [
        'Sol',
        'Casa',
        'Perro',
      ], aula: '2ºB');
      await pulsar(tester, 'Mi agenda');
      await pulsar(tester, 'Semana');

      // Con la letra muy grande no caben las cinco tareas de cada día.
      expect(find.text('Siguiente'), findsOneWidget);
      final anterior = find.bySemanticsLabel(RegExp('Ver la página anterior'));
      expect(anterior, findsNothing);
      final siguiente = tester.getCenter(find.text('Siguiente'));
      expect(siguiente.dx, greaterThan(880));
      expect(siguiente.dy, greaterThan(650));
      expect(find.text('Comida'), findsNothing);

      // Al avanzar aparece el botón rojo para volver atrás y permite regresar.
      await pulsar(tester, 'Siguiente');
      expect(anterior, findsOneWidget);
      await tester.tap(anterior);
      await tester.pumpAndSettle();
      expect(anterior, findsNothing);
      await tester.runAsync(
        () => Future.delayed(Dimensiones.esperaDobleToque),
      );

      // «Siguiente» llega hasta la última página, que vuelve al principio.
      while (find.text('Al principio').evaluate().isEmpty) {
        await pulsar(tester, 'Siguiente');
        await tester.runAsync(
          () => Future.delayed(Dimensiones.esperaDobleToque),
        );
        expect(find.byType(Scrollable), findsNothing);
      }
      expect(anterior, findsNothing);
      expect(find.text('Comida'), findsWidgets);
      await pulsar(tester, 'Al principio');
      expect(find.text('Asamblea'), findsWidgets);
    });

    testWidgets('cada submenú del perfil cabe sin desplazarse', (tester) async {
      await arrancarApp(tester);
      await entrarComoDiego(tester);
      await pulsar(tester, 'Mi perfil');

      for (final (apartado, ultima) in [
        ('Tamaño de letra', 'Letra muy grande'),
        ('Color de la app', 'Lavanda'),
        ('Dibujos y palabras', 'Ver palabras'),
        ('Voz', 'Botón Escuchar'),
      ]) {
        await pulsar(tester, apartado);
        expect(find.byType(Scrollable), findsNothing, reason: apartado);
        while (find.text(ultima).evaluate().isEmpty) {
          await pulsar(tester, 'Siguiente');
        }
        expect(find.text(ultima), findsOneWidget, reason: apartado);
        await pulsar(tester, 'Atrás');
      }
    });
  });

  group('Pautas de accesibilidad de Flutter', () {
    testWidgets('inicio, clase y menú cumplen tamaño táctil y etiquetas', (
      tester,
    ) async {
      final semantica = tester.ensureSemantics();
      await arrancarApp(tester);

      Future<void> comprobar() async {
        await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
        await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
        await expectLater(tester, meetsGuideline(textContrastGuideline));
      }

      await comprobar();
      await pulsar(tester, '1ºA');
      await comprobar();
      await pulsar(tester, 'Diego');
      await comprobar();
      for (final pictograma in ['Sol', 'Casa', 'Perro', 'Coche']) {
        await pulsar(tester, pictograma);
      }
      await comprobar();
      await pulsar(tester, 'Mi agenda');
      await pulsar(tester, 'Hoy');
      await comprobar();
      semantica.dispose();
    });
  });

  group('Profesorado (HU-03, HU-17, HU-18)', () {
    testWidgets('un tutor solo ve sus funciones y sus alumnos', (tester) async {
      await arrancarApp(tester);
      await entrarComoGestion(tester, 'javier', 'tutor1234');

      expect(find.text('Hola, Javier Morales'), findsOneWidget);
      expect(find.text('Mis alumnos'), findsOneWidget);
      expect(find.text('Encargos del colegio'), findsOneWidget);
      expect(find.text('Cuentas'), findsNothing);
      expect(find.text('Aulas'), findsNothing);

      await pulsar(tester, 'Mis alumnos');
      expect(find.text('Diego'), findsOneWidget);
      expect(find.text('Iván'), findsNothing); // De 2ºA, de otra tutora.
    });

    testWidgets('el tutor tiene seguimiento y comedor (iteración 2)', (
      tester,
    ) async {
      await arrancarApp(tester);
      await entrarComoGestion(tester, 'javier', 'tutor1234');
      expect(find.text('Seguimiento de hoy'), findsOneWidget);
      expect(find.text('Comedor'), findsOneWidget);

      await pulsar(tester, 'Seguimiento de hoy');
      expect(find.text('Diego'), findsOneWidget);
      final historial = find.text('Historial').first;
      await tester.ensureVisible(historial);
      await tester.tap(historial);
      await tester.pumpAndSettle();
      expect(find.textContaining('Historial de'), findsOneWidget);
    });
  });

  group('Comedor del estudiante (HU-23)', () {
    testWidgets('marca un día desde el menú, sin desplazarse', (tester) async {
      await arrancarApp(tester);
      await entrarComoDiego(tester);
      // «Salir» va en la barra de abajo, no entre las opciones; «Ayuda»,
      // arriba en el centro.
      expect(find.text('Salir'), findsOneWidget);
      expect(find.text('Ayuda'), findsOneWidget);
      await pulsar(tester, 'Comedor');

      expect(find.byType(Scrollable), findsNothing);
      expect(find.text('Lunes'), findsOneWidget);
      expect(find.text('Viernes'), findsOneWidget);
      expect(find.text('Sábado'), findsNothing);
      expect(find.text('Toca para elegir'), findsNWidgets(5));

      await pulsar(tester, 'Lunes');
      expect(find.text('Voy al comedor'), findsOneWidget);
      // Nunca se ven dietas.
      expect(find.textContaining('Dieta'), findsNothing);
    });

    testWidgets('botones siempre en su sitio y barra de progreso al empezar', (
      tester,
    ) async {
      await arrancarApp(tester);
      await entrarComoDiego(tester);
      await pulsar(tester, 'Mi agenda');

      await pulsar(tester, 'Hoy');
      await tester.tap(find.text('Ver').first);
      await tester.pumpAndSettle();

      // «Ayuda» arriba en el centro; «Atrás» abajo a la izquierda y
      // «Empezar» abajo a la derecha (pantalla de 1280 × 800).
      final ayuda = tester.getCenter(find.text('Ayuda'));
      expect(ayuda.dx, closeTo(640, 120));
      expect(ayuda.dy, lessThan(150));
      final atras = tester.getCenter(find.text('Atrás'));
      expect(atras.dx, lessThan(400));
      expect(atras.dy, greaterThan(650));
      final empezar = tester.getCenter(find.text('Empezar'));
      expect(empezar.dx, greaterThan(880));
      expect(empezar.dy, greaterThan(650));

      expect(find.byType(LinearProgressIndicator), findsNothing);
      await pulsar(tester, 'Empezar');
      await pulsar(tester, 'Sí, empiezo');
      // Mientras se hace, una barra de progreso en tiempo real.
      expect(find.byType(LinearProgressIndicator), findsOneWidget);
      expect(
        tester.getCenter(find.textContaining('He terminado').first).dx,
        greaterThan(880),
      );
    });

    testWidgets('la administración ve cuentas y aulas', (tester) async {
      await arrancarApp(tester);
      await entrarComoGestion(tester, 'admin', 'admin1234');

      expect(find.text('Cuentas'), findsOneWidget);
      expect(find.text('Aulas'), findsOneWidget);
    });

    testWidgets('credenciales incorrectas muestran un mensaje claro', (
      tester,
    ) async {
      await arrancarApp(tester);
      await entrarComoGestion(tester, 'javier', 'mal');
      expect(
        find.text('El correo o la contraseña no son correctos.'),
        findsOneWidget,
      );
    });
  });
}
