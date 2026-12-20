import 'package:ava/app/aplicacion_ava.dart';
import 'package:ava/app/datos_iniciales.dart';
import 'package:ava/core/constantes/dimensiones.dart';
import 'package:ava/core/servicios/almacen_simulado.dart';
import 'package:ava/core/servicios/servicio_voz.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// Almacén con los mismos datos de prueba que la app.
AlmacenSimulado almacenDePrueba() {
  final almacen = AlmacenSimulado();
  cargarDatosIniciales(almacen);
  return almacen;
}

/// Arranca la app en una tableta horizontal de 1280 × 800.
Future<ServicioVoz> arrancarApp(
  WidgetTester tester, {
  AlmacenSimulado? almacen,
  ServicioVoz? conVoz,
  Size tamano = const Size(1280, 800),
}) async {
  tester.view.physicalSize = tamano;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);

  final voz = conVoz ?? ServicioVozSilencioso();
  await tester.pumpWidget(
    AplicacionAva(almacen: almacen ?? almacenDePrueba(), voz: voz),
  );
  await tester.pumpAndSettle();
  return voz;
}

/// Voz de un dispositivo que no tiene ninguna voz instalada.
class VozNoDisponible implements ServicioVoz {
  @override
  Future<bool> decir(String texto) async => false;

  @override
  Future<void> parar() async {}
}

/// Pulsa el texto indicado y espera a que la pantalla se estabilice.
Future<void> pulsar(WidgetTester tester, String texto) async {
  await tester.tap(find.text(texto).first);
  await tester.pumpAndSettle();
}

/// Primera tarea de hoy en los datos de prueba: la asamblea de lunes a
/// viernes y «Hacer la cama» el fin de semana. Así las pruebas no dependen
/// del día en que se ejecutan.
String primeraTareaDeHoy() =>
    DateTime.now().weekday >= DateTime.saturday ? 'Hacer la cama' : 'Asamblea';

/// Hora de [primeraTareaDeHoy], como la dice la voz.
String horaPrimeraTareaDeHoy() =>
    DateTime.now().weekday >= DateTime.saturday ? '10:00' : '9:00';

/// Flecha lateral para ir a la página siguiente dentro de un menú o vista.
final flechaSiguiente = find.byIcon(Icons.arrow_forward_ios_rounded);

/// Flecha lateral para volver a la página anterior.
final flechaAnterior = find.byIcon(Icons.arrow_back_ios_new_rounded);

/// Pasa a la página siguiente con la flecha de la derecha.
Future<void> paginaSiguiente(WidgetTester tester) async {
  await tester.tap(flechaSiguiente);
  await tester.pumpAndSettle();
  // El botón ignora un segundo toque seguido (evitar dobles toques).
  await tester.runAsync(() => Future.delayed(Dimensiones.esperaDobleToque));
}

/// Como [pulsar], pero si [texto] no está en la página actual pasa con la
/// flecha de la derecha hasta encontrarlo (pantallas repartidas en páginas).
Future<void> pulsarEnPaginas(WidgetTester tester, String texto) async {
  while (find.text(texto).evaluate().isEmpty &&
      flechaSiguiente.evaluate().isNotEmpty) {
    await paginaSiguiente(tester);
  }
  await pulsar(tester, texto);
}

/// Entra como el alumno [nombre] del [aula] con su clave de [pictogramas].
Future<void> entrarConPictogramas(
  WidgetTester tester,
  String nombre,
  List<String> pictogramas, {
  String aula = '1ºA',
}) async {
  await pulsar(tester, aula);
  await pulsar(tester, nombre);
  for (final pictograma in pictogramas) {
    await pulsar(tester, pictograma);
  }
}

/// Entra como Diego (1ºA, clave de 4 pictogramas).
Future<void> entrarComoDiego(WidgetTester tester) =>
    entrarConPictogramas(tester, 'Diego', ['Sol', 'Casa', 'Perro', 'Coche']);

/// Entra en el panel de gestión con las credenciales dadas.
Future<void> entrarComoGestion(
  WidgetTester tester,
  String usuario,
  String contrasena,
) async {
  await pulsar(tester, 'Profesorado');
  await tester.enterText(find.byType(TextFormField).at(0), usuario);
  await tester.enterText(find.byType(TextFormField).at(1), contrasena);
  await pulsar(tester, 'Entrar');
}
