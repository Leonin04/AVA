Metodologías de Desarrollo Ágil

DOCUMENTACIÓN DEL PROYECTO

# SPRINT 2

## Planificación y cierre del SPRINT 2

Segunda iteración (12/11/2026 – 03/12/2026)

Equipo

David Bacas Posadas | Alberto David Gómez Gijón

Paula Cobos González | Manuel José Fernández Poyatos

Contenido Planificación, implementación, pruebas y balance de cierre del SPRINT 2

Fecha | 3 de diciembre de 2026

---

## Índice
- 1. Resumen del SPRINT 2 (p. 2)
- 2. Alcance del SPRINT 2 (p. 3)
- 2.1. Desglose de tareas por historia (p. 3)
- 2.2. Trabajo retomado de la iteración 1 (p. 4)
- 3. Pruebas realizadas (p. 5)
- 4. Revisión del SPRINT 2 (p. 6)
- 4.1. Cambios tras la prueba con alumnos (p. 6)
- 4.2. Desviaciones respecto al diseño inicial (p. 7)
- 4.3. Mejora adicional: personalización de pictogramas de acceso (HU-09) (p. 8)
- 5. Aceptación de las historias de usuario (p. 8)
- 6. Balance de cierre del SPRINT 2 (p. 10)
- 7. Actas de las reuniones (p. 10)
- 7.1. Acta 1 – Retrospectiva del SPRINT 1 (p. 10)
- 7.2. Acta 2 – Reunión de MDA (p. 12)
- 7.3. Acta 3 – Reunión de MDA (p. 13)
- 7.4. Acta 4 – Prueba de la aplicación con alumnado (p. 14)
- 8. Planificación del SPRINT 3 (p. 15)
- 8.1. Estado y alcance comprometido (p. 15)
- 8.2. Secuencia de trabajo propuesta (p. 15)
- 8.3. Desglose de tareas pendientes (p. 16)
- 8.4. Integración y cierre (p. 17)
- 9. Seguimiento y cierre (p. 18)
- 10. Anexo: presentación del balance de la Iteración 2 (p. 21)

## 1 Resumen del SPRINT 2

La segunda iteración abordó los pasos de las tareas, la repetición semanal, los avisos, el seguimiento del tutor y la gestión del comedor. El alcance inicial sumó 25 puntos y comprendió doce historias (HU-13, HU-14 y HU-20–HU-29). También se retomaron dos tareas de la primera iteración: la lectura por voz de la agenda (HU-10 / T-81) y el tamaño de letra (HU-15 / T-60).

La planificación contempló 39 tareas nuevas y dos reabiertas (41 en total) para el periodo del 12 de noviembre al 3 de diciembre de 2026. Las prioridades y la capacidad del equipo se revisaron durante la planificación, y el estado del trabajo se actualizó en Jira durante la iteración.

## 2 Alcance del SPRINT 2

El objetivo es completar flujos de agenda más guiados y dotar a tutores y al centro de herramientas para seguir las tareas y gestionar la información diaria del comedor, manteniendo permisos y apoyos de accesibilidad.

| HU | Historia y alcance previsto | Trazabilidad DGP0 | Puntos |
| --- | --- | --- | --- |
| HU-13 HU-14 HU-20 HU-21 HU-22 HU-23 HU-24 HU-25 HU-26 HU-27 HU-28 HU-29 | Desactivar una cuenta conservando sus datos e impidiendo el acceso. Elegir y editar los días de repetición semanal de una tarea. Mostrar al estudiante una instrucción cada vez con el apoyo configurado. Confirmar la finalización del paso actual antes de avanzar. Mostrar el tiempo restante cuando el tutor active el temporizador. Registrar por fecha y aula si cada estudiante come en el centro. Registrar la dieta y proteger el acceso a ese dato. Generar el listado diario de comedor con asistencia revisada. Consultar estado y progreso de tareas de estudiantes asignados. Consultar historial de tareas completadas por día o semana. Configurar avisos previos con la antelación elegida. Avisar al tutor si una tarea no se inicia o termina a tiempo. | RF-01 RF-17 RF-20, RF-21 RF-21 RF-27 RF-39, RI11 RF-39, RI11 RF-39, RI11 RF-33 RF-34, RI08 RF-25, RNF-07 RF-35 | 1 2 2 2 2 2 2 3 3 2 2 2 |
|  |  | Total comprometido | 25 |

### 2.1 Desglose de tareas por historia

El siguiente desglose concreta las 39 tareas nuevas previstas para las doce historias del alcance. Las tareas T-60 y T-81, retomadas de la Iteración 1, se detallan por separado.
- **HU-13 (T-97–T-99):** T-97 incorporar la desactivación de cuentas a la gestión administrativa; T-98 conservar datos e historial al desactivar una cuenta; T-99 impedir el acceso de la cuenta desactivada y verificar la conservación de su información.
- **HU-14 (T-100–T-103):** T-100 añadir la selección de días de repetición al crear o editar una tarea; T-101 guardar los días elegidos; T-102 mostrar la tarea solo en los días seleccionados; T-103 actualizar las apariciones futuras al modificar la repetición.
- **HU-20 (T-104–T-106):** T-104 obtener los pasos respetando su orden; T-105 mostrar una instrucción cada vez con sus apoyos visuales, textuales o audiovisuales; T-106 actualizar la pantalla entre pasos e indicar el final de la secuencia.
- **HU-21 (T-107–T-109):** T-107 añadir un control accesible para confirmar la finalización del paso; T-108 solicitar confirmación antes de avanzar; T-109 guardar el paso y avanzar solo tras

confirmar, manteniéndolo si se cancela.
- **HU-22 (T-110–T-112):** T-110 permitir que el tutor active o desactive el temporizador; T-111 calcular y mostrar visualmente el tiempo restante; T-112 mostrarlo solo cuando esté activado y gestionar su inicio y finalización.
- **HU-23 (T-113–T-115):** T-113 mostrar al estudiante encargado el listado de su aula y fecha; T-114 registrar si cada estudiante come en el centro, por fecha y aula; T-115 permitir al tutor revisar y corregir la asistencia sin mostrar dietas al estudiante.
- **HU-24 (T-116–T-118):** T-116 permitir al tutor autorizado registrar y actualizar dietas; T-117 restringir el acceso a perfiles autorizados; T-118 registrar los cambios realizados.
- **HU-25 (T-119–T-121):** T-119 obtener la asistencia revisada y las dietas autorizadas para la fecha y aula seleccionadas; T-120 generar el listado diario para cocina; T-121 validar aula y fecha y excluir datos innecesarios.
- **HU-26 (T-122–T-124):** T-122 registrar los estados pendiente, en curso y completada; T-123 mostrar al tutor el estado y progreso de las tareas de sus estudiantes asignados; T-124 permitir al tutor confirmar que una tarea se ha completado.
- **HU-27 (T-125–T-127):** T-125 guardar en el historial la tarea completada, el estudiante y la fecha; T-126 consultar el historial por estudiante y periodo diario o semanal; T-127 presentar el historial de forma clara para el tutor.
- **HU-28 (T-128–T-131):** T-128 configurar la antelación del aviso previo; T-129 programar el aviso según la hora de la tarea y la antelación elegida; T-130 enviar avisos con la aplicación cerrada o en segundo plano; T-131 actualizar o cancelar avisos si cambia la tarea o su configuración.
- **HU-29 (T-132–T-135):** T-132 detectar si una tarea no se inicia o termina a tiempo; T-133 identificar al tutor destinatario según la asignación del estudiante; T-134 enviar un aviso que identifique la tarea y al estudiante; T-135 evitar avisos incorrectos o duplicados.

### 2.2 Trabajo retomado de la iteración 1
- **HU-10 / T-81 – Lectura por voz de la agenda.** Corregir la consulta de tareas del estudiante para el día actual. La lectura debe corresponder a la lista diaria (T-84); T-87 solo anunciará que no hay tareas cuando realmente no las haya.
- **HU-15 / T-60 – Tamaño de letra.** Corregir la selección y comprobar que el tamaño se guarda y se aplica en la interfaz, junto con T-62 y T-63.

## 3 Pruebas realizadas

La ejecución documentada en `AVA/README.md` y `AVA/ITERACION_2.md` dejó 138 pruebas automáticas superadas con `flutter test`, frente a 92 al cierre de la Iteración 1. Después se añadieron cinco pruebas (dos para los pictogramas del perfil en HU-15 y tres para la personalización del acceso en HU-09); las 143 pruebas del repositorio pasan correctamente. Las pruebas se ejecutaron con repositorios simulados en memoria; no se realizaron pruebas contra Firebase de producción.

| HU / tarea | Comprobación | Resultado | Evidencia |
| --- | --- | --- | --- |
| Cuentas y permisos (HU-13) | Estado de desactivación/reactivación, bloqueo en la aplicación y permisos por rol. | Superada con limitación* | test/features/ autenticacion/ gestion_test.dart |
| Repetición y tareas guiadas (HU-14, HU-20–HU-22) | Ocurrencias semanales, pasos con apoyo, confirmación, temporizador y progreso. | Superada | («HU-13», 4 pruebas). test/features/ tareas/tareas_test. dart («HU-14», 4 pruebas; «HU-20 y HU-21»; «HU-22», 2 |
| Comedor y dietas (HU-23–HU-25) | Registro semanal, encargado único del centro, revisión, permisos de dietas y listado de cocina. | Superada | pruebas). test/features/ comedor_test.dart («HU-23» y encargado global; «HU-24», 2 pruebas; «HU-25», 2 pruebas); test/ |
| Seguimiento, historial y avisos (HU-26–HU-29) | Progreso, permisos de tutor, eventos de historial y lógica de avisos/retrasos. | Superada con app abierta* | widget_test.dart («Comedor del estudiante»). test/features/ seguimiento_test. dart («HU-26», 3 pruebas; «HU-27»; «HU-28», 2 pruebas; |
| Personalización de pictogramas de acceso (HU-09) | Edición por alumno desde administración o ficha del tutor, resolución antes del inicio de sesión, claves internas sin cambios, prevención de duplicados y | Implementada; 3 pruebas superadas | «HU-29», 2 pruebas). test/features/ autenticacion/ gestion_test.dart. |
| Preferencias y accesibilidad (T-60 / HU-15) | restauración de valores por defecto. Guardado del tamaño de letra y opciones del perfil; se añadieron pictogramas distintos para los tres tamaños y estados de voz. | Verificada; 2 pruebas nuevas superadas | test/features/ perfil/perfil_test. dart; test/widget_ test.dart («cambiar una preferencia cambia |
| Agenda (T-81 / HU-10) | Lectura por voz de las tareas de hoy y actualización tras cargar la agenda; semana iniciada en el día actual. | Superada | toda la app (HU-15)»). test/widget_test. dart («T-81: Escuchar en Hoy lee las tareas del día»); test/features/ agenda/calculos_ agenda_test.dart («la agenda semanal empieza siempre hoy»). |
| Interacción y presentación tras prueba con alumnos | Posición de botones, barra de progreso, submenús del perfil sin desplazamiento y distribución de la agenda semanal. | Superada en pruebas de interfaz | test/widget_test. dart («botones siempre en su sitio y barra de progreso al empezar», «cada submenú del perfil cabe sin desplazarse», «Semana: un día por |
| Revisión visual de recursos | Pictogramas actualizados, nuevo logo e iconos web. | Revisada visualmente | fila», «Siguiente», «Fin de semana: sábado y domingo aparte»). Revisión visual indicada para pictogramas, logo e iconos; no se cuenta como prueba |
| Prueba con alumnado | Dos alumnos del centro probaron la aplicación al final de la iteración; sus observaciones motivaron cambios de interacción y | Realizada el viernes 27/11/2026, de 10:30 a 12:30; | automatizada. Feedback recogido y cambios descritos en la revisión; no se registraron resultados |
| Suite automática | presentación. Ejecución de las 143 pruebas automáticas del repositorio. | muestra de dos alumnos 143/143 superadas | cuantitativos. test/features/ perfil/perfil_test. dart; test/features/ autenticacion/ gestion_test.dart; AVA/README.md; AVA/ITERACION_2.md. |

**Nota sobre el asterisco (*).** HU-13 bloquea las cuentas desactivadas en la aplicación y las reglas, pero no deshabilita directamente Firebase Authentication. HU-28 y HU-29 se verificaron con la aplicación abierta; no se afirma envío push con la web cerrada ni comprobación contra Firebase de producción.

## 4 Revisión del SPRINT 2

La Iteración 2 completó HU-13, HU-14 y HU-20–HU-27, además de las tareas retomadas T-60 y T-81. HU-13 mantiene la limitación de no deshabilitar directamente la cuenta en Firebase Authentication. HU-28 y HU-29 están parcialmente completadas: su lógica funciona con la aplicación abierta, pero no hay envío push cuando la web está cerrada. Se añadieron posteriormente mejoras visuales a HU-15 y la personalización de pictogramas de acceso de HU-09; estas ampliaciones no modifican las doce historias ni los 25 puntos del alcance inicial. Las 143 pruebas automáticas del repositorio pasan correctamente.

### 4.1 Cambios tras la prueba con alumnos

Al final de la iteración, alumnos del centro probaron la aplicación. A partir de sus observaciones y del feedback del profesor se aplicaron los siguientes cambios:
1. «Ayuda» se movió a un botón más pequeño en la parte superior central, separado del botón de avanzar, porque se confundía con «aceptar» o «siguiente».
2. Se fijó la barra inferior con «Atrás» a la izquierda, «Inicio» en el centro y la acción principal a la derecha. Se quitó «Cambiar algo» de «Crear tarea» y «Salir» se destacó en rojo.
3. «Mi perfil» se reorganizó en submenús de colores para tamaño de letra, color de la app, dibujos y palabras, y voz; sin necesidad de desplazamiento.
4. En el perfil del alumno, los tres tamaños de letra usan pictogramas diferentes y ordenados visualmente por tamaño. Las opciones de voz también reflejan su estado: «Sí» muestra un recurso de voz y «No» uno de silencio, junto con sus iconos correspondientes. Se añadieron dos pruebas unitarias para estos cambios, ambas superadas.
5. Se retiraron el modo oscuro, «Letra clara» (la letra es siempre clara, en negrita y Atkinson Hyperlegible) y «Botones arriba» (la navegación queda abajo).
6. «Alto contraste» y «Evitar toques dobles» solo puede cambiarlos el profesor desde la ficha del alumno.
7. La agenda semanal comienza en el día actual y no siempre en lunes.
8. La agenda semanal presenta un día por fila y tareas ordenadas por hora; si no caben legiblemente, ofrece «Siguiente». «Mi agenda» separa «Semana» (lunes a viernes) y «Fin de semana» (sábado y domingo).
9. Al empezar una tarea aparece una barra de progreso que avanza en tiempo real.
10. Se renovaron varios pictogramas: los de «Empezar» y «Terminar» se sustituyeron por nuevos recursos visuales, «Letra» dejó de usar un pictograma de canción y «Siguiente» en «Crear tarea» usa una flecha. Revisión visual.
11. El encargado del comedor es único para todo el centro, selecciona el aula y pasa lista; el tutor lo nombra y se actualizaron las reglas correspondientes.
12. Se incorporaron el logo oficial nuevo en la pantalla de inicio y los iconos web (favicon e iconos del manifest). Revisión visual.

### 4.2 Desviaciones respecto al diseño inicial
1. **Comedor.** Se conservaron los dos flujos previstos: cada alumno marca sus días de lunes a viernes y el encargado pasa lista por aula; ambos usan el registro `comedor/{aulaId}_{fecha}`.
2. **Datos.** Se añadieron `comedor`, `dietas` con subcolección `cambios` y el documento `ajustes/` `comedor`, porque asistencia y dietas no encajaban en las colecciones existentes.
3. **Cuentas de estudiantes.** Se añadieron `estado` y `desactivadaEn` en `estudiantes/{uid}` y `acceso/{uid}`, además de `usuarios/{uid}`.
4. **Estados de tarea.** Se mantuvieron `pendiente / iniciada / terminada` de Iteración 1, en lugar de `pendiente / en curso / completada`, para no romper datos existentes.
5. **Roles del comedor.** No se crearon roles de cocina o encargado: se mantienen `admin`, `tutor` y `estudiante`. El encargado es único para todo el centro y el tutor genera el listado de cocina.
6. **Avisos con aplicación cerrada.** La aplicación web sin servidor no envía avisos al cerrarse; Cloud Functions requiere infraestructura de pago o una alternativa local Android. Con la app abierta, el aviso al tutor aparece al entrar en Seguimiento.
7. **Firebase Authentication.** Deshabilitar directamente una cuenta requiere servidor con Cloud Functions/Admin SDK; la app y `firestore.rules` bloquean el acceso si `estado ==` `’desactivada’`.
8. **Revisión de asistencia.** Si el tutor no ha revisado todas las respuestas, el listado usa las registradas e indica cuántos alumnos faltan por responder.
9. **Tutor familiar.** Solo consulta estado e historial; no puede confirmar tareas ni acceder a dietas.

### 4.3 Mejora adicional: personalización de pictogramas de acceso (HU-09)

Se incorporó una mejora funcional identificada como HU-09, adicional al alcance comprometido de la Iteración 2. Administración y los tutores asignados pueden personalizar para cada alumno los seis pictogramas de inicio de sesión mediante el buscador de ARASAAC, que conserva el filtro de recursos apropiados. El editor está disponible en la ficha de acceso del alumno y en la creación y edición de cuentas; evita duplicados y permite restaurar un pictograma o los seis valores por defecto.

Los huecos mantienen sus claves internas (`sol`, `casa`, `perro`, `coche`, `flor` y `pelota`), de modo que la contraseña de Firebase Authentication no cambia. El campo opcional `pictogramasAcceso` se guarda en `estudiantes/{id}` y `acceso/{id}` para que la tableta pueda resolver y mostrar los pictogramas personalizados antes del inicio de sesión. La implementación usa las reglas actuales de Firestore, sin cambios. Se añadieron tres pruebas unitarias, superadas tras el commit `b2af52c`.

## 5 Aceptación de las historias de usuario

La tabla resume la verificación técnica a partir de las pruebas disponibles. No constituye aceptación formal del centro, que no consta documentada.

| Historia | Criterio / evidencia | Estado | Validación |
| --- | --- | --- | --- |
| T-60 / HU-15 | El tamaño elegido se aplica y, si falla el guardado, se revierte y avisa; perfil reorganizado. | Verificada con pruebas previas | test/features/ perfil/perfil_test. dart («T-60: tamaño de letra»); test/ |
| HU-15 (mejora visual adicional) | Pictogramas distintos para cada tamaño y para los estados «Sí/No» de voz. | Verificada; 2 pruebas nuevas superadas | widget_test.dart (HU-15). pictogramas.dart; opciones_ preferencias.dart; test/features/ perfil/perfil_test. |
| HU-09 (mejora adicional) | Personalización por alumno de los seis pictogramas de acceso; claves de contraseña conservadas y visualización disponible antes del login. | Verificada; 3 pruebas nuevas superadas | dart. pictograma_clave. dart; editor_pictogramas_ acceso.dart; test/features/ |
| T-81 / HU-10 | «Escuchar» lee las tareas de hoy después de cargar la agenda. | Verificada | autenticacion/ gestion_test.dart. test/widget_test. dart («T-81: Escuchar en Hoy lee las tareas del día»). |
| HU-13 | Desactivar/reactivar cuenta sin borrar datos; bloqueo en la aplicación y reglas Firestore. | Verificada con limitación* | test/features/ autenticacion/ gestion_test.dart |
| HU-14 | Repetición semanal, actualización de ocurrencias futuras y conservación del historial. | Verificada | («HU-13», 4 pruebas). test/features/ tareas/tareas_test. dart («HU-14», 4 |
| HU-20–HU-21 | Un paso visible con su apoyo; confirmar/cancelar conserva la secuencia y el último paso finaliza | Verificada | pruebas). test/features/ tareas/tareas_test. dart («HU-20 y |
| HU-22 | la tarea. Temporizador configurable, tiempo restante y barra de progreso. | Verificada | HU-21», 3 pruebas). test/features/ tareas/tareas_test. dart («HU-22», 2 |
| HU-23 | Registro semanal del alumno y lista del encargado único del centro, revisable por el tutor. | Verificada | pruebas). test/features/ comedor_test.dart («HU-23» y encargado global); test/widget_ |
| HU-24 | Dietas con auditoría de cambios y acceso limitado a perfiles | Verificada | test.dart («Comedor del estudiante»). test/features/ comedor_test.dart |
| HU-25 | autorizados. Listado solo de comensales, aviso de respuestas pendientes y copia; no se | Verificada | («HU-24», 2 pruebas). test/features/ comedor_test.dart |
| HU-26 | genera en fin de semana. Seguimiento diario; tutor del centro puede confirmar y tutor familiar solo consultar. | Verificada | («HU-25», 2 pruebas). test/features/ seguimiento_test. dart («HU-26», 3 |
| HU-27 | Historial inmutable con autor, fecha y origen, consultable por día o | Verificada | pruebas). test/features/ seguimiento_test. |
| HU-28 | semana. Aviso previo configurable, mostrado una sola vez y con voz si está activada. | Verificada parcialmente* | dart («HU-27»). test/features/ seguimiento_test. dart («HU-28», 2 |
| HU-29 | Detección de retrasos y aviso al tutor en Seguimiento, sin duplicados. | Verificada parcialmente* | pruebas). test/features/ seguimiento_test. dart («HU-29», 2 pruebas). |

**Nota sobre el asterisco (*).** HU-13 bloquea el acceso desde la aplicación y Firestore, pero la desactivación directa en Firebase Authentication requiere servidor con Admin SDK. HU-28 y HU-29 no envían notificaciones push cuando la aplicación web está cerrada; no se realizaron pruebas contra Firebase de producción.

## 6 Balance de cierre del SPRINT 2

Este balance recoge la presentación actualizada, con fecha de 3 de diciembre de 2026, y complementa el detalle de implementación y pruebas de las secciones anteriores.

La iteración amplió la agenda con repetición semanal, instrucciones paso a paso con apoyo visual, confirmación de pasos, temporizador y barra de progreso. También incorporó herramientas para tutores y el centro: asistencia y dietas del comedor, listados para cocina, seguimiento e historial de tareas y avisos. La prueba con alumnado motivó ajustes de navegación, presentación y accesibilidad; entre ellos, mantener los controles principales en una posición previsible y desplazar «Ayuda» para evitar confusiones con «Siguiente».

En comparación con la Iteración 1, el equipo se organizó mejor y trabajó de forma más coordinada. Aunque esta iteración tuvo una carga de trabajo menor, por lo que no es directamente comparable a la iteración 1, el trabajo principal quedó terminado el 1 de diciembre de 2026, dos días antes de la fecha prevista de cierre (3 de diciembre). Ese margen permitió revisar las pantallas, detectar y corregir errores visuales y pulir otros detalles de presentación.

Al cierre, 40 de las 41 tareas figuraban listas en Jira. T-130, el envío de avisos con la aplicación cerrada, seguía pendiente y HU-28 y HU-29 permanecían «En curso» a nivel de historia. La captura final refleja el estado de las tareas: 40 listas y T-130 aplazada. Los avisos funcionan con la aplicación abierta; para el envío en segundo plano hace falta una solución técnica adicional. Este estado del tablero debe distinguirse de la implementación parcial y de la validación final con cuentas y datos reales del centro.

Como siguientes pasos, se plantea desplegar y verificar las reglas de Firestore, probar permisos y flujos de comedor con cuentas de prueba, comprobar voz, contraste y preferencias, y seguir incorporando la opinión del alumnado. La presentación también señala como trabajo pendiente la asignación de alumnos al servicio de reprografía. En la planificación del SPRINT 3, HU-33 contempla designar un encargado único y gestionar las solicitudes; conviene precisar en Jira si la asignación de alumnos forma parte de ese flujo para mantener alineados el alcance y las tareas.

## 7 Actas de las reuniones

### 7.1 Acta 1 – Retrospectiva del SPRINT 1

| Campo | Detalle |
| --- | --- |
| Fecha y hora | Viernes 13/11/2026, 10:30 – 11:00 |
| Lugar o modalidad | En clase (presencial) |
| Asistentes | David Bacas Posadas, Alberto David Gómez Gijón, Paula Cobos González y Manuel José Fernández Poyatos |
| Modera / redacta | Manuel José Fernández Poyatos / Alberto David Gómez Gijón |

#### Objetivo

Realizar la retrospectiva del SPRINT 1 mediante una simulación de entrevista con el cliente y recoger propuestas de mejora para el proyecto.

**Orden del día**
1. Simular una entrevista con el cliente.
2. Recibir y comentar el feedback del profesor.
3. Identificar mejoras, especialmente en el aspecto visual y la accesibilidad.

**Desarrollo y conclusiones**

Se realizó una simulación de entrevista con el cliente: Paula Cobos González asumió el papel de cliente y David Bacas Posadas el de Product Owner. Después, el profesor proporcionó feedback sobre los aspectos que convenía cambiar. Entre las propuestas destacaron cambios visuales para mejorar la accesibilidad.

### 7.2 Acta 2 – Reunión de MDA

| Campo | Detalle |
| --- | --- |
| Fecha y hora | Viernes 13/11/2026, 11:00 – 12:30 |
| Lugar o modalidad | En clase (presencial) |
| Asistentes | David Bacas Posadas, Alberto David Gómez Gijón, Paula Cobos González y Manuel José Fernández Poyatos |
| Modera / redacta | Alberto David Gómez Gijón / Manuel José Fernández Poyatos |

#### Objetivo

Iniciar la redacción del documento entregable de la iteración 2 y debatir y repartir las tareas que se abordarían primero.

**Orden del día**
1. Comenzar a redactar el documento entregable de la iteración 2.
2. Debatir qué tareas del sprint conviene realizar primero.
3. Acordar el reparto inicial de las tareas priorizadas.

**Desarrollo y conclusiones**

La reunión se dedicó a iniciar la redacción del documento entregable de la iteración 2. También se debatió qué tareas debían abordarse primero y se realizó un reparto inicial del trabajo entre los integrantes.

**Próxima reunión:** Viernes 20/11/2026, de 10:30 a 12:30.

### 7.3 Acta 3 – Reunión de MDA

| Campo | Detalle |
| --- | --- |
| Fecha y hora | Viernes 20/11/2026, 10:30 – 12:30 |
| Lugar o modalidad | En clase (presencial) |
| Asistentes | David Bacas Posadas, Alberto David Gómez Gijón, Paula Cobos González y Manuel José Fernández Poyatos |
| Modera / redacta | Manuel José Fernández Poyatos / Paula Cobos González |

#### Objetivo

Continuar programando las funcionalidades previstas para la iteración 2, avanzando en las tareas que resulten convenientes según el alcance acordado.

**Orden del día**
1. Revisar el avance de la programación de las funcionalidades de la iteración 2.
2. Continuar con las tareas prioritarias y convenientes para el alcance acordado.
3. Revisar los siguientes pasos de trabajo.

**Desarrollo y conclusiones**

La sesión se centró en continuar con la programación de las funcionalidades previstas para la iteración 2. Se abordaron las tareas consideradas prioritarias y convenientes dentro del alcance acordado y se revisaron los siguientes pasos de trabajo.

**Próxima reunión:** Viernes 27/11/2026, de 10:30 a 12:30.

### 7.4 Acta 4 – Prueba de la aplicación con alumnado

| Campo | Detalle |
| --- | --- |
| Fecha y hora | Viernes 27/11/2026, 10:30 – 12:30 |
| Lugar o modalidad | En clase (presencial) |
| Asistentes | David Bacas Posadas, Alberto David Gómez Gijón, Paula Cobos González y alumnado del colegio |
| Modera / redacta | David Bacas Posadas / Paula Cobos González |

#### Objetivo

Probar la aplicación con alumnado del colegio, recoger sus observaciones y comenzar a aplicar y documentar las mejoras identificadas.

**Orden del día**
1. Presentar y probar la aplicación con el alumnado.
2. Recoger sus impresiones y comentarios sobre el uso de la aplicación.
3. Identificar mejoras y comenzar a implementarlas y documentarlas.

**Desarrollo y conclusiones**

El alumnado del colegio probó la aplicación y compartió un feedback muy útil sobre su uso. A partir de sus observaciones, el equipo comenzó a implementar mejoras y a documentarlas para incorporarlas al trabajo de la iteración.

## 8 Planificación del SPRINT 3

La planificación de la Iteración 3 (ventana prevista: 3–4 a 21 de diciembre de 2026) incorpora HU-30–HU-34, con 12 puntos estimados: HU-30–HU-32 suman 8 puntos, HU-33 (reprografía) suma 2 y HU-34 (cambio de contraseña del alumno por un profesor) suma otros 2. Se propone mantener HU-32 y HU-31 al principio, abordar después HU-33 y HU-34, y dejar HU-30 para el final. La capacidad y disponibilidad de la infraestructura segura para HU-34 se confirmarán en Jira, junto con la integración, las pruebas y el cierre de los informes de calidad, usabilidad y accesibilidad.

### 8.1 Estado y alcance comprometido

En la Iteración 1 se aceptaron 15 de 17 historias; HU-10/T-81 y HU-15/T-60 quedaron reabiertas y constan completadas en la Iteración 2, por lo que no se repiten en este plan. En la Iteración 2, HU-13, HU-14 y HU-20–HU-27 constan completadas; HU-28 y HU-29 están parciales porque sus avisos funcionan con la aplicación abierta, pero no como notificaciones push cuando la web está cerrada.

El alcance previsto comprende HU-32 (2 puntos), HU-31 (3 puntos, rutinas domésticas), HU-30 (3 puntos, chat accesible), HU-33 (2 puntos, reprografía) y HU-34 (2 puntos, cambio de contraseña): 12 puntos estimados en total. Se propone el orden HU-32, HU-31, HU-33, HU-34 y HU-30, que se mantiene como última historia de implementación.

Tras analizar qué faltaba por hacer, añadimos dos historias de usuario que quedaron fuera del plan inicial:

**8.1.1 HU-33 – Gestionar la reprografía del colegio**

*Prioridad alta · 2 puntos.*

Como miembro autorizado del centro, quiero designar un encargado único de reprografía del colegio para que centralice y gestione las solicitudes y tareas relacionadas con este servicio.

El flujo concreto de solicitudes, las acciones disponibles para el encargado y los criterios de cierre se refinarán en Jira. La planificación reserva dos tareas para la asignación segura del encargado y la gestión de las solicitudes.

**8.1.2 HU-34 – Cambiar la contraseña de un alumno**

*Prioridad media · 2 puntos.*

Como profesor autorizado, quiero establecer una nueva contraseña para un alumno que tengo asignado, para que pueda recuperar el acceso a AVA cuando tenga problemas con sus credenciales.

La operación debe autorizarse en un entorno de servidor de confianza mediante Firebase Admin SDK (por ejemplo, una función callable), comprobar que el profesor tiene asignado al alumno y no guardar ni registrar la contraseña en Firestore. La disponibilidad y el coste de ese backend se confirmarán en Jira.

### 8.2 Secuencia de trabajo propuesta
- **Semana 1:** refinar HU-33 (encargado, permisos y flujo de solicitudes) y HU-34 (autorización del profesor y backend seguro); implementar HU-32 con restricción al estudiante vinculado y preparar la integración.
- **Semana 2:** implementar HU-31: creación de rutinas domésticas, asociación al perfil familiar y presentación guiada en la agenda; probar permisos y accesibilidad.
- **Semana 3:** implementar HU-33 y HU-34 según capacidad, y dejar HU-30 al final: conversación accesible entre estudiante y tutor. Integrar HU-30–HU-34, ejecutar pruebas de regresión y revisar accesibilidad, seguridad e informes antes de la revisión y retrospectiva.

### 8.3 Desglose de tareas pendientes

Las tareas se numeran de forma consecutiva a partir de T-136 para mantener la secuencia del documento. Las claves y responsables se confirmarán en Jira.

**8.3.1 Limitación pendiente de la Iteración 2 (HU-28 y HU-29)**

Estas historias no forman parte del alcance estimado de 12 puntos para HU-30–HU-34. Su finalización para la web cerrada requiere una decisión separada sobre infraestructura y coste.
- Si se aprueba posteriormente la infraestructura de Cloud Functions y Firebase Cloud Messaging (FCM), completar y probar el envío de avisos previos y de retraso con la aplicación cerrada.
- Si no se aprueba, mantener documentada la limitación y no registrar el envío en segundo plano como implementado.

**8.3.2 HU-32 – Consultar el progreso desde casa**

*Prioridad media · 2 puntos*

**T-136** Consultar y mostrar al familiar las tareas escolares completadas por su hijo y un resumen del progreso diario.

**T-137** Restringir la consulta al estudiante vinculado a la cuenta familiar y verificar las reglas de acceso.

**T-138** Actualizar la vista con los cambios de estado y probar días con y sin tareas completadas.

**8.3.3 HU-31 – Crear una rutina guiada para casa**

*Prioridad media · 3 puntos*

**T-139** Permitir al familiar autorizado crear y guardar una rutina doméstica con pasos para una actividad cotidiana.

**T-140** Asociar la rutina al estudiante correcto y mostrarla en su agenda diaria.

**T-141** Presentar y completar la rutina paso a paso; verificar el orden, los permisos del perfil familiar y la accesibilidad.

**8.3.4 HU-33 – Gestionar la reprografía del colegio**

*Prioridad alta · 2 puntos*

**T-142** Permitir designar un único encargado de reprografía para el centro y restringir esta gestión a los perfiles autorizados.

**T-143** Registrar y consultar las solicitudes o tareas de reprografía para que el encargado pueda gestionarlas; verificar permisos y flujo completo.

**8.3.5 HU-34 – Cambiar la contraseña de un alumno**

*Prioridad media · 2 puntos*

**T-144** Implementar una operación de servidor con Firebase Admin SDK que permita establecer la nueva contraseña solo al profesor autorizado para ese alumno; no exponer credenciales privilegiadas al cliente.

**T-145** Añadir en la ficha del alumno el flujo para introducir y confirmar la nueva contraseña, mostrar el resultado y no persistirla en Firestore ni en registros.

**T-146** Probar el cambio y el acceso posterior con la nueva contraseña, así como el rechazo de profesores no asignados, otros perfiles y errores del servicio.

**8.3.6 HU-30 – Usar el chat accesible con el tutor (última historia de la iteración)**

*Prioridad baja · 3 puntos*

**T-147** Crear la conversación vinculada al estudiante y a su profesor o tutor autorizado.

**T-148** Permitir el envío y la consulta de mensajes, conservando el historial de la conversación.

**T-149** Proteger el acceso a los mensajes y probar el intercambio con una interfaz accesible.

### 8.4 Integración y cierre

**T-150** Integrar HU-30–HU-34 con las funcionalidades de las iteraciones anteriores y ejecutar pruebas de regresión, integración y permisos.

**T-151** Completar los informes de calidad, usabilidad y accesibilidad, registrando resultados, limitaciones y aceptación con evidencias.

**T-152** Preparar la revisión final, retrospectiva de la Iteración 3, documentación y demostración del producto.

Las funciones de autorregulación, ocio y tareas profesionales complementarias (RF-30–RF-32), la grabación de voz desde la aplicación (RF-14) y las alertas meteorológicas, sísmicas o de emergencia (RF-40–RF-45) siguen fuera del alcance inicial. Solo se reconsiderarán mediante priorización explícita y si queda capacidad.

## 9 Seguimiento y cierre

El tablero de Jira permite consultar la planificación, las asignaciones y el estado de las tareas. Las tres primeras capturas muestran el estado inicial y el seguimiento durante la iteración; las dos últimas recogen el tablero y el informe de actividad al cierre. Las capturas corresponden al tablero general del proyecto AUTOVIDA; la portada y las actas de este documento identifican únicamente a los cuatro integrantes del subgrupo de MDA. Las pruebas y aceptaciones se documentan en los apartados anteriores.

El código fuente está disponible en el repositorio de GitHub. La aplicación está desplegada para su prueba en este enlace.

Figura 1: Estado inicial del tablero de Jira al comienzo del seguimiento.

Figura 2: Estado del tablero de Jira durante la Iteración 2.

Figura 3: Informe de actividad y seguimiento de Jira durante la Iteración 2.

Figura 4: Tablero de Jira al cierre de la Iteración 2: 40 tareas listas y T-130 aplazada.

Figura 5: Informe de actividad de Jira consultado al cierre de la Iteración 2.

## 10 Anexo: presentación del balance de la Iteración 2

Se incorpora la presentación actualizada del balance como anexo del entregable.

Agenda Virtual Accesible

Balance de la Iteración 2

Avances, aprendizajes y siguientes pasos

Proyecto AUTOVIDA · PTVAL · Fundación Purísima Concepción

3 de diciembre de 2026

Una agenda más completa y adaptada al centro

El foco de esta iteración

Pasamos de una agenda básica a una herramienta que guía actividades, permite hacer

seguimiento y ayuda a organizar el comedor.

Se han incorporado tareas repetidas, pasos guiados y temporizador.

El equipo ha ampliado las herramientas para tutores y centro.

La prueba con alumnado ha motivado cambios de navegación y accesibilidad.

2

En qué hemos trabajado

Rutinas y tareas | Tutores y organización

Repetición semanal de actividades. | Control de asistencia al comedor y dietas.

Instrucciones paso a paso con imágenes. | Listado para cocina por aula y fecha.

Confirmación del paso y temporizador. | Seguimiento del progreso de cada alumno.

Historial y avisos para tutores.

Barra de progreso durante la tarea.

También se han corregido fallos de la iteración anterior y mejorado el acceso y la gestión de cuentas.

3

La experiencia actual del estudiante

**1.** Entrar y consultar «Hoy», «Semana» o «Fin de semana».

**2.** Ver tareas repetidas y saber qué actividad corresponde.

**3.** Seguir una instrucción cada vez con apoyo visual.

**4.** Confirmar cada paso y ver el progreso de la actividad.

## La prioridad de diseño

Que los controles sean previsibles y el alumnado pueda actuar con mayor autonomía.

4

Una presentación más fácil de usar

Perfil dividido en opciones claras y con | Semana desde hoy y fin de semana separado.

colores.

Tamaño de letra, dibujos y voz configurables. | Pictogramas de inicio y fin más reconocibles.

Botones de avanzar y volver siempre en su | Preferencias sensibles bajo control del tutor.

sitio.

Qué nos enseñó la prueba

Los alumnos confundían «Ayuda» con «Siguiente». Se desplazó «Ayuda» arriba y se fijaron los controles

principales abajo.

5

Cómo hemos revisado el avance

Se han documentado pruebas automáticas por historia de usuario.

Se han revisado la agenda, el comedor, los permisos y el historial.

Alumnado del centro probó la aplicación y dio lugar a mejoras.

Se han ajustado botones, menús, pictogramas y agenda semanal.

## Importante

Las pruebas de código no sustituyen la comprobación con cuentas, datos y uso real del centro.

6

Balance de tareas de la Iteración 2

40 tareas listas

**41** | 1

tarea pendiente

tareas

La tarea pendiente es enviar avisos con la aplicación

cerrada (T-130). Las dos historias de avisos siguen «En

curso» en Jira.

7

Qué queda por completar

Avisos con la aplicación cerrada

Los avisos funcionan mientras la web está abierta. Para enviarlos en segundo plano hace falta otra

solución técnica.

Asignación de alumnos para reprografía

Incorporar la funcionalidad que permita asignar alumnos al servicio de reprografía.

8

Qué queremos seguir mejorando

Validación y accesibilidad | Uso real en el centro

Revisar el comportamiento con datos | Validar roles y permisos de las cuentas.

reales.

Probar dietas, asistencia y listados.

Comprobar voz, contraste y preferencias.

Definir avisos fuera de la aplicación.

Seguir recogiendo opiniones del alumnado.

9

Siguientes pasos tras la Iteración 2

Primero: desplegar y verificar las reglas de seguridad.

Después: probar los flujos completos con cuentas del centro.

Resolver los avisos pendientes de segundo plano.

Mantener la mejora continua a partir del uso con alumnos.

Balance a 3 de diciembre de 2026

40 de 41 tareas figuran listas en Jira. La iteración se planificó del 12 de noviembre al 3 de diciembre.

10

Gracias

¿Qué debemos priorizar ahora?
