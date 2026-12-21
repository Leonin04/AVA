# Iteración 3: implementación y verificación

Implementación de las historias y tareas del entregable 3 (11/12/2026 –
22/12/2026). Cada fila indica dónde está el cambio y la prueba automática que
lo comprueba (`flutter test`). Sirve para rellenar los apartados 4
(Implementación) y 5 (Verificación y pruebas) del entregable.

## Historias de la iteración 3

| HU | Cambio | Evidencia |
|---|---|---|
| HU-33 Gestionar la reprografía (T-142, T-143) | Reprografía es una tarea del centro que existe siempre y no se puede quitar, con un único encargado para todo el centro elegido por el tutor. El tutor crea encargos (bocetos 08 y 09): qué hay que copiar, la clase, el número de copias, a quién llevárselas, para qué día y observaciones. El encargado ve en la tableta sus encargos por el día para el que hacen falta y, al abrir uno, los tres pasos en fila (boceto 03): «Ve a la clase 3ºA», «Imprime 25 copias», «Llévaselas a Pepe», con el paso actual destacado y «He terminado este paso» abajo a la derecha; en el último, «He terminado» marca el encargo como hecho. Los demás alumnos no ven reprografía (`features/otras_tareas/`) | `iteracion3_test.dart` › «encargos de reprografía: pasos, día y orden» y «reprografía solo la ve su encargado»; `widget_test.dart` › «el encargado hace un encargo de reprografía paso a paso» |
| HU-32 Progreso desde casa (T-136 a T-138) | Panel del familiar › «Progreso en el colegio»: las tareas del colegio que su hijo ha terminado cada día y un resumen de la semana («3 de 5»). Solo ve a los alumnos vinculados a su cuenta. Se actualiza solo cada minuto (`features/familia/`) | `iteracion3_test.dart` › «HU-32» (3 pruebas); `widget_test.dart` › «la familia ve el progreso y las rutinas de su hijo» |
| HU-31 Rutina guiada para casa (T-139 a T-141) | Panel › «Rutinas para casa»: el familiar crea una tarea de tipo «Casa» con sus pasos, para su hijo, y puede repetirla cada semana. Aparece en su agenda y la hace paso a paso, como las demás tareas | `iteracion3_test.dart` › «HU-31» |
| HU-34 Cambiar la contraseña de un alumno (T-144 a T-146) | Función de servidor `cambiarClaveAlumno` (carpeta `functions/`, Firebase Admin SDK) que pone la clave nueva solo si quien la pide es la administración o un profesor del centro del alumno. La ficha del alumno › Acceso pide confirmación y no guarda la clave en Firestore ni en registros. El familiar no puede cambiarla | `iteracion3_test.dart` › «HU-34» (2 pruebas) |
| HU-35 Configurar otras tareas (T-150 a T-153) | Panel › «Otras tareas»: el tutor crea, cambia (nombre, pictograma, color, si recibe peticiones) y quita tareas del centro; nombra a su encargado; revisa y corrige quién va cada día | `iteracion3_test.dart` › «HU-35 y HU-33»; `widget_test.dart` › «cada perfil ve sus opciones en el panel» |
| HU-30 Chat accesible (T-147 a T-149) | Icono pequeño de «Mensajes» abajo en el centro del inicio del alumno (solo ahí), con el número de mensajes sin leer: los mensajes arriba, del más antiguo al más reciente, que queda abajo (se oyen al tocarlos; los anteriores, con las flechas). Llegan al momento, sin recargar, y se ordenan por la hora del servidor y frases rápidas con pictograma abajo («Necesito ayuda», «Tengo una duda»…), sin escribir. Su profesor responde desde Panel › «Mensajes», con los no leídos primero. La familia no tiene chat. Las reglas solo dejan ver la conversación al alumno, a sus profesores del centro y a la administración (`features/chat/`) | `iteracion3_test.dart` › «HU-30» (5 pruebas); `widget_test.dart` › «el alumno envía un mensaje con una frase» |

## Tareas de las historias anteriores

| Historia | Tarea | Cambio | Evidencia |
|---|---|---|---|
| HU-03 | T-154 | «Crear tarea» pasa del menú principal a «Mi agenda», en el hueco de «Ahora y después». Orden de «Mi agenda»: Hoy, Semana, Fin de semana y, al final, Crear tarea. Solo aparece si el tutor deja al alumno gestionar sus tareas | `widget_test.dart` › «Diego entra con pictogramas y abre su agenda del día» y «el alumno marca los días de reprografía» |
| HU-07 | T-155 | Menú «Otras tareas» junto al comedor. El alumno marca de lunes a viernes si va (al marcar un día, los demás sin responder quedan en «no va», como en el comedor). El encargado consulta quién va hoy | `iteracion3_test.dart` › «el alumno marca los días y el encargado ve quién va»; `widget_test.dart` › «el alumno marca los días de reprografía sin desplazarse» |
| HU-09 | T-156 | «Hoy» muestra las tareas en fila, de izquierda a derecha, como cada día de la vista semanal. Si no caben, flechas laterales | `widget_test.dart` › «ninguna pantalla del recorrido necesita scroll» |
| HU-10 | T-157 | Se quita la vista «Ahora y después». En «Hoy» y «Semana» se marcan «AHORA» (la tarea que toca según la hora del dispositivo, si no está terminada; si a esa hora no toca ninguna, la que se haya empezado) y «DESPUÉS» (la siguiente). Las vistas se redibujan cada 30 segundos para que las marcas sigan la hora | `iteracion3_test.dart` › «HU-10 y HU-14» |
| HU-14 | T-158 | El tutor elige por separado Semana, Fin de semana y Hoy (al menos una). Los datos guardados antes se traducen solos. Flechas laterales centradas y del mismo tamaño para pasar de página dentro de un menú o vista; solo aparecen si hay otra página en esa dirección. «Siguiente» (abajo a la derecha) queda para avanzar a otro paso o pantalla | `iteracion3_test.dart` › «HU-10 y HU-14» (3 pruebas); `widget_test.dart` › «si no cabe, flechas a los lados (Samuel, T-158)» |

HU-22 no cambia: sirve de modelo para «Otras tareas».

## Avisos con la app cerrada (HU-28 y HU-29)

| Historia | Cambio | Evidencia |
|---|---|---|
| HU-28 (T-130, aplazada en la iteración 2) | App de Android con el logo de AVA y el mismo código que la web. El aviso previo de cada tarea se programa en la tableta y llega aunque la app esté cerrada; se quita al cerrar sesión, al empezar la tarea o al quitar el aviso. Detalle en [`ANDROID_Y_AVISOS.md`](ANDROID_Y_AVISOS.md) | `notificaciones_test.dart` (7 pruebas); probado en un emulador de tableta Android |
| HU-29 y chat | Las funciones `avisarRetrasos` y `avisarMensajeChat` (`functions/`) mandan avisos push al profesorado cuando una tarea no se empieza o no se termina a tiempo y cuando llega un mensaje del alumno. Necesitan el plan Blaze, por lo que no están activas | `notificaciones_test.dart` (registro del dispositivo del profesor) |

## Cambios por el feedback del cliente

1. **Reprografía por pasos** (HU-33): ir a la clase, imprimir las copias y
   llevárselas a quien las pidió. Solo la ve su encargado.
2. **Icono de mensajes** (HU-30): deja de ser una opción del menú y pasa a
   un icono pequeño abajo en el centro del inicio del alumno.
3. **La familia no tiene chat** (HU-30, HU-32) y su lista se llama «Mis hijos».
4. **Orden de «Mi agenda»** (HU-03, HU-14): Hoy, Semana, Fin de semana y
   Crear tarea.
5. **Marcas por hora** (HU-10): «AHORA» es la tarea que toca por la hora del
   dispositivo; las marcas se actualizan cada 30 segundos.

## Decisiones tomadas

1. **Cómo funciona reprografía.** Tras la revisión con el cliente, reprografía
   es una sucesión de pasos para el encargado (ir a la clase, imprimir las
   copias y llevárselas a quien las pidió), como en los bocetos 03, 08 y 09.
   Las demás tareas del centro funcionan como el comedor: cada alumno marca
   qué días va y el encargado consulta la lista. Cualquier tarea puede recibir
   encargos si el tutor lo activa.
2. **Un encargado por tarea, para todo el centro.** Igual que en el comedor:
   el tutor lo elige entre los alumnos de todas las clases.
3. **Rutinas para casa = tareas de tipo «Casa».** Así reutilizan los pasos con
   imagen, la confirmación de cada paso, la repetición semanal, la barra de
   progreso y los avisos, sin duplicar código.
4. **Chat con frases rápidas.** El alumno no tiene que escribir: elige una
   frase con pictograma y puede oír cada mensaje. El tutor escribe frases
   cortas (máximo 500 caracteres). Los mensajes llegan al momento y se
   ordenan por la hora del servidor, con los más antiguos arriba y el último
   abajo, como en una aplicación de mensajería (antes se actualizaban cada
   20 segundos y el orden dependía del reloj de cada tableta).
5. **La familia no tiene chat** con su hijo: el chat es entre el alumno y
   sus profesores del centro. En el panel del familiar, la lista de alumnos
   se llama «Mis hijos».
6. **Datos de prueba.** Se añade la cuenta familiar `familia` /
   `familia1234` (Rosa Martín), vinculada a Diego, para probar HU-31 y HU-32
   sin conexión.

## Estado del despliegue

- **Reglas de Firestore**: publicadas (`firebase deploy --only firestore:rules`).
- **Funciones de servidor** (`firebase deploy --only functions`): sin
  publicar, porque necesitan el plan Blaze (de pago por uso) de Firebase y el
  equipo ha decidido no activarlo. Sin ellas, cambiar la clave de un alumno
  muestra el aviso «Comprueba que el servicio de claves está activado» y el
  profesorado no recibe avisos push de retrasos ni de mensajes nuevos.
- **Avisos con la app cerrada**: funcionan en la app de Android (aviso previo
  de cada tarea). En la versión web solo aparecen con la aplicación abierta.
- **Móviles**: la app está pensada y probada para tabletas.
