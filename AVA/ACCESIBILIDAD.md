# Accesibilidad y requisitos de la Iteración 1

Este documento resume las pautas de accesibilidad aplicadas en AVA y dónde
se cumple cada historia de usuario de la Iteración 1. Todo lo indicado está
comprobado con pruebas automáticas (`flutter test`).

## Pautas de referencia

| Referencia | Qué se ha aplicado |
|---|---|
| **WCAG 2.2 AA** (RNF-02) | Contraste de texto ≥ 7:1 (AAA) y de bordes ≥ 3:1; objetivos táctiles ≥ 64 px (2.5.8 pide 24 px); foco visible con borde grueso (2.4.7); sin gestos de arrastre (2.5.7); navegación siempre en el mismo sitio (3.2.3); el color nunca es la única pista (1.4.1); avisos anunciados a lectores de pantalla (4.1.3). |
| **W3C COGA** (accesibilidad cognitiva) | Una idea por pantalla, pocas opciones, iconos conocidos, ayuda siempre visible, confirmación antes de cambios, sin errores bruscos ni bloqueos. |
| **UNE 153101 EX** (lectura fácil, RNF-10) | Letra grande (≥ 20 px), interlineado amplio, frases cortas, fondos lisos. |
| **RNF-11** | Sin animaciones de transición ni sonidos bruscos. |
| **ARASAAC** (RNF-04, RNF-12) | Pictogramas en toda la interfaz del alumno y atribución de la licencia CC BY-NC-SA en la pantalla de inicio y en el panel del profesorado. |

## Decisiones de diseño para el alumnado

- **Todo a la vista, sin desplazamiento.** Ninguna pantalla del alumno
  tiene scroll: los elementos se reparten el espacio (`CuadriculaAjustada`).
  Hay pruebas que lo comprueban en todo el recorrido y con letra muy grande.
- **Flechas laterales para pasar de página** (iteración 3, T-158). Cuando un
  menú o una vista no cabe con letra legible (la semana, «Hoy», los
  submenús del perfil, los mensajes…), se reparte en páginas con una flecha
  a cada lado, centradas en vertical y del mismo tamaño. Una flecha solo
  aparece si hay otra página en esa dirección, pero su hueco se mantiene
  para que nada cambie de sitio (`ConFlechasLaterales`). «Siguiente», abajo
  a la derecha, queda solo para avanzar a otro paso u otra pantalla.
- **Semana y Hoy en filas.** En la semana, un día por fila y sus tareas en
  columnas, por la hora; en «Hoy», las tareas del día en una fila, de
  izquierda a derecha (T-156). «Semana» y «Fin de semana» van por separado
  y el tutor elige cuáles ve cada alumno (T-158).
- **Misma letra en todas las tarjetas.** En la semana y en el perfil se
  calcula una sola letra, la mayor con la que caben todas, para que las de
  nombre largo no se vean más pequeñas; el pictograma usa el espacio que
  sobra (`MedidaTexto`). La letra nunca baja de la mínima legible
  (16 px multiplicado por el tamaño elegido).
- **Color elegido visible.** El color que elige el alumno en su perfil tiñe
  el fondo de toda la app, manteniendo el contraste del texto por encima de
  7:1.
- **Voz.** «Escuchar» usa la voz del navegador o de la tableta; si el
  dispositivo no tiene ninguna instalada, lo dice en pantalla. El botón se
  quita o se pone con la opción «Botón Escuchar» del perfil, y «Leer en voz
  alta» decide si se leen solos los botones, los avisos y la ayuda.
- **Colores pastel diferenciables.** Ocho familias de color repartidas por el
  círculo cromático (`core/constantes/paleta.dart`). El texto siempre va en
  tinta oscura sobre pastel. Cada clase, alumno, tipo de tarea y día de la
  semana tiene su color, siempre acompañado de pictograma y texto.
- **Estructura fija.** Arriba: pictograma y título a la izquierda, «Ayuda»
  en el centro y «Escuchar» a la derecha. Abajo, siempre: «Atrás» a la
  izquierda, «Inicio» en medio y el botón para seguir (continuar, empezar,
  guardar...) a la derecha. Los huecos se mantienen aunque un botón no
  aparezca, para que nada cambie de sitio.
- **Ayuda permanente** (personas Álex y Diego): pantalla tranquila que pide
  levantar la mano, con pictograma y voz. El botón es más pequeño y está
  arriba, lejos del de seguir, porque abajo a la derecha los niños lo
  pulsaban creyendo que era «aceptar» o «siguiente».
- **Letra y fondo fijos:** letra clara en negrita (Atkinson Hyperlegible) y
  fondo claro para todos; no hay modo oscuro.
- **Barra de progreso** al empezar una tarea: se llena en tiempo real
  durante lo que dura la tarea.
- **Ahora / después** (HU-11): la tarea actual y la siguiente se marcan en
  «Hoy» y «Semana». La vista propia «Ahora y después» se quitó en la
  iteración 3 (T-157) para que «Mi agenda» tenga menos opciones.
- **Chat con frases rápidas** (HU-30): el alumno no tiene que escribir; toca
  una frase con pictograma («Necesito ayuda», «Tengo una duda»…) y puede
  oír cada mensaje al tocarlo.
- **Pasos de uno en uno** en el detalle de la tarea (persona Diego). Mientras
  se hace, solo se ve el paso actual con su pictograma o foto (HU-20) y se
  avanza confirmando «He terminado este paso»; «Todavía no» deja el paso como
  estaba, así un toque accidental no hace avanzar (HU-21).
- **Temporizador sin presión** (HU-22): una barra que se vacía y el tiempo en
  palabras («Quedan 15 minutos»); al acabar, lo dice sin alarmas.
- **Avisos tranquilos** (HU-28): una banda arriba con pictograma, texto y el
  botón «Vale», leída en voz si el alumno la tiene activada. Nunca ventanas
  que interrumpan ni sonidos bruscos.
- **Comedor** (HU-23): los cinco días con su casilla y «Voy al comedor / No
  voy al comedor», en texto y no solo con el color. El encargado ve a sus
  compañeros con su foto. Nunca se muestran dietas al alumnado.
- **Filtro antitemblor** (persona Carlos): ignora pulsaciones repetidas.
- **Voz** (personas Álex y Samuel): lectura en voz alta de botones y
  pantallas, a ritmo pausado.
- **Pulsador o teclado** (persona Samuel): todos los botones se activan con
  Intro o Espacio y muestran el foco.
- **Tipografía Atkinson Hyperlegible**, diseñada para baja visión e incluida
  en la app para funcionar sin conexión.
- **Errores sin castigo**: avisos en tono tranquilo («No es correcto. Prueba
  otra vez.»), sin rojo intenso ni pitidos.

## Preferencias configurables (HU-15, RNF-05)

En «Mi perfil» hay un botón de color por apartado, y cada uno abre su
submenú: **tamaño de letra** (normal, grande, muy grande), **color de la
app**, **dibujos y palabras** (ver pictogramas, ver palabras) y **voz**
(leer en voz alta, botón Escuchar). El alumno solo los cambia si su tutor
se lo permite. **Alto contraste** y **evitar toques dobles** solo los
cambia el tutor, desde la ficha del alumno, igual que las vistas de agenda
habilitadas.

## Cobertura de las historias de usuario

Se usa la numeración del equipo (`database/README.md` y la memoria), que es
la de `MDA0.md` con «editar cuentas» separada como HU-02: a partir de ahí,
cada HU de `MDA0.md` tiene un número más. HU-13 (desactivar cuentas) y
HU-14 (repetición semanal) son de la iteración 2.

| HU | Dónde | Prueba |
|---|---|---|
| HU-01 Crear cuentas | Panel › Cuentas › Nueva cuenta | `gestion_test.dart` |
| HU-02 Editar cuentas | Panel › Cuentas › Editar | `gestion_test.dart` |
| HU-03 Roles | `Permisos` y rutas protegidas por rol | `gestion_test.dart`, `widget_test.dart` |
| HU-04 Tareas personales | Ficha › Tareas (tutor) y «Crear tarea» (alumno, si está autorizado) | `tareas_test.dart` |
| HU-05 Horario | Formulario de tarea (fin posterior al inicio) | `tareas_test.dart` |
| HU-06 Información accesible | Pictograma de ARASAAC o foto propia y descripción | `tareas_test.dart` |
| HU-07 Instrucciones | Pasos ordenados, reordenables sin arrastrar | `tareas_test.dart` |
| HU-08 Encargos del centro | Panel › Encargos (a un aula o a varios alumnos) | `tareas_test.dart` |
| HU-09 Login accesible | Pictogramas, número o contraseña | `login_estudiante_controlador_test.dart`, `widget_test.dart` |
| HU-10 Agenda diaria o semanal | Semana (7 días) y Hoy | `calculos_agenda_test.dart`, `widget_test.dart` |
| HU-11 Siguiente tarea | «Ahora y después» y etiquetas AHORA/DESPUÉS | `calculos_agenda_test.dart` |
| HU-12 Inicio y fin | Detalle › Empezar / He terminado, con confirmación y refuerzo | `tareas_test.dart` |
| HU-15 Preferencias | Mi perfil (alumno) y Ficha › Accesibilidad (tutor) | `perfil_test.dart`, `widget_test.dart` |
| HU-16 Aulas y tutores | Panel › Aulas | `perfil_test.dart` |
| HU-17 Solo alumnos asignados | Lista y ficha filtradas; acceso denegado con aviso | `perfil_test.dart`, `tareas_test.dart`, `widget_test.dart` |
| HU-18 Login de tutores y recuperación | Profesorado › Entrar / ¿Has olvidado la contraseña? | `gestion_test.dart`, `widget_test.dart` |
| HU-19 Perfil del estudiante | Ficha › Perfil (foto, intereses, necesidades, calma, progreso) | `perfil_test.dart` |

## Pendiente para próximas iteraciones

- Probar con TalkBack, VoiceOver y Accessibility Scanner en tabletas reales.
- Validar los textos con personas usuarias (lectura fácil).
