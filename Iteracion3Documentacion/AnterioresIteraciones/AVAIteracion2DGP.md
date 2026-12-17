Dirección y Gestión de Proyectos

DOCUMENTACIÓN DEL PROYECTO

# Entregable 2

## Resultados de la Iteración 2

Segunda iteración (12/11/2026 – 03/12/2026)

Equipo

David Bacas Posadas | Adam Ben Chacha

Paula Cobos González | Manuel José Fernández Poyatos

Alberto David Gómez Gijón | Daniel Viloria Prieto

Contenido Planificación, análisis, implementación y seguimiento de la iteración 2

Fecha | 3 de diciembre de 2026

---

## Índice
- 1. Organización de la iteración (p. 2)
- 2. Planificación de la iteración (p. 3)
- 3. Análisis y diseño (p. 7)
- 4. Implementación (p. 14)
- 5. Verificación y pruebas (p. 16)
- 6. Informe de seguimiento (p. 18)
- 7. Dedicación por integrante (p. 22)
- 8. Actas de reuniones (p. 23)

## 1 Organización de la iteración

### 1.1 Equipo y funciones

Los roles organizativos y las responsabilidades técnicas de la iteración 2 se muestran en la tabla.

| Integrante | Rol organizativo | Responsabilidad técnica |
| --- | --- | --- |
| David Bacas Posadas | Presentador | Planificación, gestión y documentación |
| Adam Ben Chacha | Calidad | Implementación y pruebas |
| Paula Cobos González | Usabilidad y accesibilidad | Implementación y pruebas |
| Manuel José Fernández Poyatos | Catalogador | Implementación y pruebas |
| Alberto David Gómez Gijón | Coordinador | Especificación y diseño |
| Daniel Viloria Prieto | Moderador | Implementación y pruebas |

## 2 Planificación de la iteración

### 2.1 Fechas y objetivo

La planificación sitúa la iteración 2 entre el 12 de noviembre y el 3 de diciembre de 2026. El objetivo es ampliar las rutinas guiadas y las herramientas para tutores y centro, completar dos incidencias reabiertas y revisar la accesibilidad y los flujos completos. El alcance inicial comprende doce historias y 25 puntos, más dos tareas retomadas. Se contemplan 39 tareas nuevas y dos reabiertas (41 en total); la capacidad y el alcance se confirmarán en Jira.

### 2.2 Alcance comprometido

| HU | Historia prevista | DGP0 | Pts. |
| --- | --- | --- | --- |
| HU-13 HU-14 HU-20 HU-21 HU-22 HU-23 HU-24 HU-25 HU-26 HU-27 HU-28 HU-29 | Desactivar una cuenta conservando datos e historial e impidiendo el acceso. Configurar y editar los días de repetición semanal de una tarea. Consultar una instrucción cada vez con los apoyos configurados. Confirmar de forma accesible la finalización del paso actual. Consultar el tiempo restante cuando el tutor active el temporizador. Registrar por fecha y aula si cada estudiante come en el centro. Registrar y proteger la información sobre dietas autorizadas. Generar el listado diario de comedor por aula y fecha. Consultar estado y progreso de las tareas de estudiantes asignados. Consultar el historial de tareas completadas por día o semana. Configurar avisos previos a una tarea con la antelación elegida. Avisar al tutor si una tarea no se inicia o finaliza a tiempo. | RF-01 RF-17 RF-20, RF-21 RF-21 RF-27 RF-39, RI11 RF-39, RI11 RF-39, RI11 RF-33 RF-34, RI08 RF-25, RNF-07 RF-35 | 1 2 2 2 2 2 2 3 3 2 2 2 |
|  |  | Total: 12 historias | 25 |

**2.2.1. Tareas previstas**

El siguiente desglose recoge las 39 tareas nuevas (T-97–T-135) y las dos tareas retomadas de la iteración 1. Las asignaciones y el estado se confirmarán en Jira.
1. **T-60:** Corregir la selección del tamaño de letra y comprobar que la preferencia queda guardada y se aplica en la interfaz.
2. **T-81:** Corregir la lectura por voz para que anuncie las tareas del estudiante del día actual y comprobar los casos con y sin tareas.
3. **T-97:** Incorporar la opción de desactivar cuentas en la gestión administrativa.
4. **T-98:** Guardar la cuenta como desactivada sin borrar sus datos ni su historial.
5. **T-99:** Impedir el acceso de la cuenta desactivada y verificar que su información se conserva.
6. **T-100:** Añadir la selección de días de repetición al crear o editar una tarea.
7. **T-101:** Guardar los días elegidos vinculados a la tarea correspondiente.
8. **T-102:** Mostrar la tarea únicamente en los días seleccionados.
9. **T-103:** Actualizar las apariciones futuras cuando se modifique la repetición semanal.
10. **T-104:** Obtener los pasos de una tarea respetando el orden configurado.
11. **T-105:** Mostrar una instrucción cada vez junto con sus apoyos visuales, textuales o audiovisuales.
12. **T-106:** Actualizar la pantalla al cambiar de paso e indicar claramente el final de la secuencia.
13. **T-107:** Añadir un control accesible para confirmar que se ha completado el paso actual.
14. **T-108:** Solicitar confirmación antes de avanzar para reducir toques accidentales.
15. **T-109:** Guardar el paso y avanzar solo tras confirmar, manteniéndolo si se cancela.
16. **T-110:** Permitir que el tutor active o desactive el temporizador para cada tarea.
17. **T-111:** Calcular y mostrar visualmente cuánto tiempo queda.
18. **T-112:** Mostrar el temporizador solo cuando esté activado y gestionar su inicio y finalización.
19. **T-113:** Mostrar al estudiante encargado el listado de su aula y la fecha correspondiente.
20. **T-114:** Permitir registrar si cada estudiante come en el centro y guardar la respuesta por fecha y aula.
21. **T-115:** Permitir al tutor revisar y corregir la asistencia sin mostrar datos de dietas al estudiante.
22. **T-116:** Permitir al tutor autorizado registrar y actualizar la información de una dieta.
23. **T-117:** Restringir el acceso a los datos dietéticos a los perfiles autorizados.
24. **T-118:** Registrar los cambios realizados en la información de dietas.
25. **T-119:** Obtener la asistencia revisada y las dietas autorizadas para la fecha y el aula seleccionadas.
26. **T-120:** Generar el listado diario de comedor con la información necesaria para cocina.
27. **T-121:** Validar aula y fecha y excluir del listado los datos que no sean necesarios.
28. **T-122:** Registrar los estados pendiente, en curso y completada para las tareas.
29. **T-123:** Mostrar al tutor el estado y progreso de las tareas de sus estudiantes asignados.
30. **T-124:** Permitir al tutor confirmar que una tarea se ha completado.
31. **T-125:** Guardar en el historial la tarea completada, el estudiante y la fecha.
32. **T-126:** Permitir consultar el historial por estudiante y por periodo diario o semanal.
33. **T-127:** Presentar el historial de forma clara y comprensible para el tutor.
34. **T-128:** Permitir configurar con cuánta antelación se enviará un aviso previo.
35. **T-129:** Programar el aviso según la hora de la tarea y la antelación elegida.
36. **T-130:** Enviar los avisos aunque la aplicación esté cerrada o en segundo plano.
37. **T-131:** Actualizar o cancelar los avisos cuando cambie la tarea o su configuración.
38. **T-132:** Detectar si una tarea no se inicia o no termina dentro del tiempo previsto.
39. **T-133:** Identificar al tutor destinatario según la asignación del estudiante.
40. **T-134:** Enviar un aviso que identifique claramente la tarea y al estudiante.
41. **T-135:** Evitar el envío de avisos incorrectos o duplicados.

### 2.3 Secuencia de trabajo propuesta
- **Semana 1:** repartir las tareas entre los integrantes según los roles asignados; revisar el alcance y los criterios de las funcionalidades; acordar qué se va a desarrollar y cómo se abordará cada parte. Además, preparar la estructura y los materiales iniciales de la documentación que se entregará, y organizar en Jira las tareas, responsables y seguimiento.
- **Semana 2:** centrarse en la implementación de las funcionalidades previstas: desactivación de cuentas y repetición semanal; consulta y confirmación de pasos con temporizador; registro de asistencia y dietas, y generación del listado para cocina. También avanzar en la consulta del estado e historial de tareas y en la configuración y envío de avisos, integrando los cambios progresivamente.
- **Semana 3:** probar los flujos implementados de principio a fin y completar las funcionalidades que hayan quedado pendientes. Verificar permisos, accesibilidad, datos del comedor, estados e historial de tareas y comportamiento de los avisos; corregir los problemas detectados y revisar la integración. Por último, completar el documento de entrega con el trabajo realizado, las pruebas y sus evidencias disponibles.

## 3 Análisis y diseño

A partir del alcance comprometido, se plantea el siguiente análisis funcional y diseño inicial para orientar el desarrollo. Son propuestas que el equipo debe revisar y validar antes de implementarlas; no se presentan como decisiones ya aprobadas ni como resultados obtenidos.

### 3.1 Criterios funcionales y de datos
- **Cuentas:** desactivar una cuenta cambiando su estado, sin borrar sus datos ni su historial; una cuenta desactivada no podrá iniciar sesión.
- **Repetición semanal:** asociar a cada tarea los días seleccionados y mostrarla solo en esos días. Si se modifica la repetición, actualizar las apariciones futuras sin alterar el historial ya registrado.
- **Tareas guiadas:** conservar el orden de los pasos y mostrar uno cada vez con el apoyo configurado. Avanzar únicamente después de confirmar; si se cancela la confirmación, mantener el paso actual. El temporizador será opcional por tarea y solo se mostrará cuando esté activado.
- **Comedor:** registrar la respuesta de asistencia por estudiante, aula y fecha. El tutor podrá revisar y corregirla; la información de dietas se mantendrá separada y limitada a perfiles autorizados.
- **Listado para cocina:** generarlo para una fecha y aula a partir de la asistencia revisada y de las dietas autorizadas, incluyendo solo los datos necesarios para preparar las comidas.
- **Seguimiento:** registrar los estados pendiente, en curso y completada, y conservar un historial asociado a tarea, estudiante y fecha. El tutor consultará únicamente el progreso de sus estudiantes asignados.
- **Avisos:** calcular los avisos previos según la hora de la tarea y la antelación configurada. Para los retrasos, identificar la tarea y el estudiante, dirigir el aviso al tutor correspondiente y evitar duplicados; actualizar o cancelar avisos si cambia la tarea.

### 3.2 Ampliación del esquema de datos

La tabla conserva las rutas documentales, los campos y las relaciones del modelo de la iteración 1. Para la iteración 2 se amplía el documento de usuario con el estado de la cuenta y el registro diario con el estado de la tarea; el historial de cambios se añade como subcolección de cada registro. No se crean colecciones independientes de perfiles, asignaciones, repeticiones ni realizaciones: se mantienen las relaciones y estructuras documentales existentes.

Cuadro 3: Esquema de datos de la iteración 1 ampliado para la iteración 2.

| Ruta documental | Campos principales | Uso y reglas |
| --- | --- | --- |
| usuarios/{uid} | nombre, email, rol (admin o tutor), tipoTutor (centro, familiar o nulo), creadoEn. Añadidos: estado (activa o desactivada) y desactivadaEn (timestamp o nulo). | Se conserva el UID de Authentication. La desactivación bloquea el acceso, pero no borra el usuario ni sus referencias, tareas o registros. No se crea una colección de perfiles. |
| aulas/{aulaId} | nombre, colorPastel, pictograma, tutorResponsable (UID), creadoEn. | El aula mantiene un tutor responsable y agrupa estudiantes mediante el |
| acceso/ {estudianteId} | nombre, usuario, aulaId, fotoUrl, metodoLogin. | campo aulaId de cada estudiante. Datos mínimos para seleccionar al estudiante antes del acceso individual; se conserva como ruta |
| estudiantes/ {estudianteId} | nombre, usuario, aulaId, lugarResidencia, fotoUrl, tutores (UIDs), intereses, queLeCalma, queNecesita, observaciones, puedeCambiarPreferencias, puedeGestionar Tareas, color y preferencias (comunicacion, | separada de la ficha protegida. Ficha protegida del estudiante. La relación tutor-estudiante sigue representada por los UIDs en tutores; no se crea una |
| estudiantes/ {estudianteId}/ registros/ {registroId} | visual, ava). tareaId, fecha (yyyy-MM-dd), inicio (timestamp), fin (timestamp o nulo). Añadido: estado (pendiente, en curso o completada). | colección física de asignaciones. Se mantiene el registro existente de inicio y finalización (HU-12). Cada registro corresponde a una tarea, estudiante y fecha; evitar duplicados para esa |
| estudiantes/ {estudianteId}/ registros/ {registroId}/ historial/ {eventoId} | Nueva subcolección: estadoAnterior (nulo en el alta), estadoNuevo, fechaHora, actorUid (UID o nulo) y origen (estudiante, tutor o sistema). | combinación. Cada transición añade un evento sin sobrescribir los anteriores. El registro padre conserva el estado vigente y esta subcolección permite consultar el historial por día o semana. |
| tareas/{tareaId} | nombre, descripcion, pictogramaUrl, tipo (colegio o personal), categoria (escolar, personal, ocio, casa, encargoCentro), horario, horaFin (HH:mm), diasSemana (1–7) o fecha (yyyy-MM-dd), creadaPor, | Se conserva la relación M:N estudiante-tarea mediante estudiantes (UIDs). diasSemana ya forma parte del modelo de iteración 1: no |
| tareas/ {tareaId}/pasos/ {pasoId} | estudiantes (UIDs) y aulaId (opcional). orden (entero), texto, imagenUrl (opcional). | se crea una entidad de repetición; fecha identifica las tareas puntuales. Cada tarea conserva sus pasos ordenados en una relación 1:N. |

Se mantienen las cardinalidades del modelo inicial: usuario-tutor a aula (1:N como responsable), aula a estudiante (1:N), tutor a estudiante (M:N mediante UIDs), estudiante a registro (1:N), estudiante a tarea (M:N mediante la lista de UIDs) y tarea a paso (1:N). Cuando se editen diasSemana, los registros ya creados y su historial no se modificarán; el estado vigente se actualizará en el registro correspondiente.

### 3.3 Flujos principales propuestos
1. **Realización de una tarea:** el estudiante abre la tarea, consulta el paso actual y su apoyo, confirma su finalización y avanza hasta completar la secuencia. El sistema actualiza el estado y registra la finalización.
2. **Configuración y seguimiento del tutor:** el tutor configura las opciones disponibles de la tarea, consulta el estado de los estudiantes asignados y revisa su historial; recibe avisos cuando correspondan.
3. **Gestión del comedor:** el estudiante encargado registra quién come cada día; el tutor revisa la asistencia y corrige errores; el perfil autorizado consulta o actualiza dietas y genera el listado diario para cocina.

Inicio

Consultar las tareas asignadas para hoy

¿Hay | No | Mostrar que no hay tareas? | tareas para hoy

Sí Fin

Mostrar el paso actual y su apoyo configurado. Si el temporizador está activo, mostrar el tiempo restante

El estudiante indica que ha terminado el paso

¿Confirma

No

Mantener el paso actual | la finalización?

Sí

¿Quedan | Sí Mostrar el siguiente paso

más pasos?

No

Registrar la tarea como completada y actualizar su estado

Fin

Figura 1: Flujo propuesto para realizar una tarea guiada.

### 3.4 Criterios transversales
- Usar textos breves y claros, controles accesibles y confirmaciones comprensibles; mantener el tamaño de letra elegido en las pantallas relevantes.
- Respetar los permisos por perfil y asignación, especialmente para datos de dietas, asistencia e historial.
- Dar respuesta visible a las acciones del usuario y evitar avances, cambios o avisos inesperados.
- Comprobar que los cambios en tareas y configuración se reflejan de forma coherente en el historial y en los avisos programados.

### 3.5 Matriz de permisos propuesta

La siguiente matriz aplica el principio de mínimo privilegio a las rutas y perfiles del modelo existente. Es una propuesta para validar con el centro antes de implementar; los permisos se aplican únicamente a los estudiantes y aulas asignados.

Cuadro 4: Matriz propuesta de permisos por perfil.

| Recurso / acción | Adm. | Tutor centro | Tutor familiar | Estud. | Encarg. comedor | Cocina aut. |
| --- | --- | --- | --- | --- | --- | --- |
| Cuentas y aulas (gestión y desactivación) | G | – | – | – | – | – |
| Ficha del estudiante y preferencias | L∗ | L/E(P) | L/E(P) | L/E(P) | L | – |
| Tareas, pasos y días de repetición | G∗ | G(P) | G(P) | L(P) | – | – |
| Ejecución y estado de las tareas | L∗ | L/R(P) | L/R(P) | E(P) | – | – |
| Historial de tareas | L∗ | L(P) | L(P) | L(P) | – | – |
| Asistencia al comedor por fecha y aula | R/E∗ | R/E(P)∗ | – | – | E† | – |
| Información detallada de dietas | L/E∗ | L/E(P)∗ | – | – | – | M |
| Listado diario para cocina | G∗ | G(P)∗ | – | – | – | L(M) |
| Configuración y consulta de avisos | – | G(P) | G(P) | L(P) | – | – |

**Claves:** G = gestionar; L = leer; E = editar o registrar; R = revisar o corregir; P = solo datos propios o estudiantes asignados; M = datos mínimos incluidos en el listado diario; – = sin acceso; *∗* = requiere autorización expresa del centro; *†* = disponible únicamente al estudiante designado para el registro de comedor.

El estudiante solo podrá consultar su propia información y modificar preferencias si `puedeCambiar` `Preferencias` está habilitado. La edición de tareas por tutores depende de `puedeGestionar` `Tareas`. El estudiante encargado registra únicamente «come / no come» para su aula y fecha, sin acceso a dietas. Cocina no consulta fichas ni documentos de dietas: recibe solo el listado diario con los datos necesarios. El perfil de cocina autorizada no aparece como rol en el modelo actual y deberá formalizarse mediante las reglas de autorización existentes, sin crear una colección de perfiles.

### 3.6 Bocetos de las pantallas del comedor

Se incluyen los bocetos de las pantallas de inicio y registro del comedor para estudiantes, el panel del profesorado y las vistas de administración y gestión del comedor.

Figura 2: Pantalla de inicio remodelada.

Figura 3: Nueva pantalla de registro del comedor.

Figura 4: Pantalla principal del perfil de profesorado.

Figura 5: Pantalla principal del perfil de administración.

Figura 6: Vista administrativa del comedor con selección de curso y periodo, encargado y listado de estudiantes.

## 4 Implementación

La tabla resume el alcance entregado, las tareas retomadas y las limitaciones que permanecen. Las referencias corresponden a los archivos y pruebas indicados para la iteración.

| HU / T | Cambio o artefacto | Estado | Evidencia |
| --- | --- | --- | --- |
| T-60 (It. 1, | El selector de tamaño revierte el cambio | Completada; 2 | preferencias_ |
| HU-15) | y avisa si falla el guardado. El perfil reorganizado distingue los tres tamaños con pictogramas diferentes y cambia los pictogramas de voz según «Sí» o «No». | pruebas nuevas superadas | controlador.dart; pictogramas.dart; opciones_preferencias. dart; |
| T-81 (It. 1, | Las vistas de agenda se redibujan al | Completada | test/features/perfil/ perfil_test.dart. estado_agenda_mixin. |
| HU-10) | terminar la carga para que «Escuchar» anuncie las tareas de hoy. |  | dart; test/widget_test.dart («T-81: Escuchar en Hoy |
| HU-13 (T-97 a | Panel Cuentas permite | Completada | lee las tareas del día»). test/features/ |
| T-99) | desactivar/reactivar con confirmación; guarda estado y desactivadaEn sin borrar datos. App y reglas Firestore bloquean cuentas desactivadas; no se | con limitación∗ | autenticacion/ gestion_test.dart («HU-13», 4 pruebas). |
| Tarea | deshabilita Firebase Authentication desde cliente. Sustituir el pictograma predeterminado | Completada | Cambio aplicado; no |
| complementaria | de la clave de acceso por uno nuevo, |  | consta prueba |
| de acceso (HU-13, | limitado a esa pantalla (no se cambia en |  | automatizada específica. |
| sin clave T | tareas ni aulas). |  |  |
| consignada) |  |  |  |
| HU-09 (mejora | Administración y tutores asignados | Implementada; | pictograma_clave.dart; |
| adicional, fuera | pueden personalizar los seis pictogramas | 3 pruebas | selector_recurso_ |
| del alcance | de acceso por alumno con ARASAAC. | nuevas | visual.dart; |
| comprometido) | Se conservan las claves internas; el campo opcional pictogramasAcceso permite mostrarlos en la tableta antes de iniciar sesión. El editor evita | superadas | editor_pictogramas_ acceso.dart; test/features/ autenticacion/ |
| HU-14 (T-100 a | duplicados y permite restaurar los valores por defecto. Repetición semanal de lunes a domingo | Completada | gestion_test.dart. test/features/tareas/ |
| T-103) | para tutores; el alumno puede repetir una tarea personal el mismo día semanal. Editar actualiza ocurrencias futuras y |  | tareas_test.dart («HU-14», 4 pruebas). |
| HU-20 (T-104 a | conserva el historial. Cada paso admite pictograma o | Completada | test/features/tareas/ |
| T-106) | fotografía propia (imagenUrl); durante la tarea solo se muestra el paso actual y |  | tareas_test.dart («HU-20 y HU-21»). |
| HU-21 (T-107 a | su posición. «He terminado este paso» solicita | Completada | test/features/tareas/ |
| T-109) | confirmación; cancelar conserva el paso, confirmar guarda pasoActual y avanza; el último paso termina la tarea. |  | tareas_test.dart («HU-20 y HU-21», 3 pruebas). |
| HU-22 (T-110 a T-112) | Interruptor para activar el temporizador; todas las tareas iniciadas muestran barra de progreso y el temporizador activado | Completada | test/features/tareas/ tareas_test.dart («HU-22», 2 pruebas). |
| HU-23 (T-113 a T-115) | añade el tiempo restante en palabras. Alumno registra asistencia semanal de lunes a viernes; al responder, los días no marcados pasan a «No come». Un encargado único para el centro elige aula y pasa lista; tutor revisa y nombra al | Completada | test/features/ comedor_test.dart («HU-23» y «HU-23: encargado del comedor de todo el centro»); |
| HU-24 (T-116 a T-118) | encargado. El alumnado no ve dietas. Dietas en dietas/{estudianteId} con subcolección cambios inmutable. Solo administración y tutores del centro del alumno acceden; no alumnos, | Completada | test/widget_test.dart («Comedor del estudiante»). test/features/ comedor_test.dart («HU-24», 2 pruebas); AVA/firestore.rules. |
| HU-25 (T-119 a T-121) | encargados ni tutores familiares. Listado diario incluye nombre y dieta de quienes comen, cuenta respuestas pendientes, permite copiar y no se | Completada | test/features/ comedor_test.dart («HU-25», 2 pruebas). |
| HU-26 (T-122 a T-124) | genera en fin de semana. Seguimiento de hoy presenta estado y progreso de estudiantes asignados; tutor del centro puede confirmar tarea, tutor | Completada | test/features/ seguimiento_test.dart («HU-26», 3 pruebas). |
| HU-27 (T-125 a T-127) | familiar solo consulta. Cada cambio añade un evento inmutable con estado anterior/nuevo, fecha y hora, actor y origen; historial consultable por | Completada | test/features/ seguimiento_test.dart («HU-27»). |
| HU-28 (T-128 a T-131) | alumno y día o semana. Aviso configurable con 5, 10, 15 o 30 minutos; banda tranquila, una vez por aviso, con lectura en voz si está activa; se actualiza o cancela al cambiar la | Parcial∗ | test/features/ seguimiento_test.dart («HU-28», 2 pruebas); lib/features/avisos/. |
| HU-29 (T-132 a T-135) | tarea. No hay push con la web cerrada. Seguimiento de hoy detecta tareas sin iniciar o finalizar tras 10 minutos, identifica alumno y tarea, evita duplicados y revisa cada minuto; el aviso | Parcial∗ | test/features/ seguimiento_test.dart («HU-29», 2 pruebas). |
| Reglas, arquitectura y despliegue | se ve al abrir Seguimiento. Reglas ajustadas para cuentas desactivadas, comedor, dietas, historial de solo creación, permisos de tutor y encargado; se añadieron las rutas/documentos necesarios y el workflow de publicación web. | Implementada | AVA/firestore.rules; .github/workflows/ deploy.yml. |

**Nota sobre el asterisco (*).** En HU-13, el cliente y Firestore bloquean la cuenta desactivada, pero deshabilitarla directamente en Firebase Authentication requeriría un servidor con Admin SDK. HU-28 y HU-29 funcionan con la aplicación abierta; las notificaciones con la web cerrada requieren infraestructura de servidor y mensajería push, no implementadas en esta iteración.

### 4.1 Cambios derivados de la prueba con alumnos

Al final de la iteración, alumnos del centro probaron la aplicación. A partir de sus observaciones y del feedback del profesor se aplicaron estos cambios:
1. Se movió «Ayuda» a un botón más pequeño en la parte superior central, separado de la acción de avanzar, porque se confundía con «aceptar» o «siguiente» (`pantalla_estudiante.dart`).
2. Se fijó la posición inferior de «Atrás» (izquierda), «Inicio» (centro) y la acción principal (derecha). Se eliminó «Cambiar algo» de «Crear tarea» y se destacó «Salir» en rojo.
3. «Mi perfil» se reorganizó en submenús de colores para tamaño de letra, color de la app, dibujos y palabras, y voz; cada opción usa su color y no requiere desplazamiento. Los tres tamaños de letra tienen pictogramas distintos y las opciones de voz cambian dinámicamente según estén activadas o silenciadas (`pantalla_perfil.dart`, `opciones_preferencias.dart`, `pictogramas.dart`).
4. Se retiraron el modo oscuro, «Letra clara» (la tipografía se mantiene clara, en negrita y Atkinson Hyperlegible) y «Botones arriba» (la navegación permanece abajo).
5. «Alto contraste» y «Evitar toques dobles» quedan configurables solo por el profesor desde la ficha del alumno.
6. La agenda semanal comienza en el día actual, no siempre en lunes.
7. La agenda semanal presenta un día por fila y tareas en columnas ordenadas por hora; si no caben legiblemente, ofrece «Siguiente» (`pantalla_agenda_semanal.dart`). «Mi agenda» separa «Semana» (lunes a viernes) y «Fin de semana» (sábado y domingo).
8. Al iniciar una tarea aparece una barra de progreso que avanza en tiempo real durante su duración (`temporizador_tarea.dart`).
9. Se renovaron varios pictogramas: los de «Empezar» y «Terminar» se sustituyeron por nuevos recursos visuales, «Letra» dejó de usar un pictograma de canción y «Siguiente» en «Crear tarea» usa una flecha. Validación por revisión visual.
10. El encargado del comedor pasó de ser uno por aula a uno para todo el centro, que selecciona el aula y pasa lista; el tutor lo nombra entre los alumnos del centro y se actualizaron las reglas.

## 5 Verificación y pruebas

La ejecución documentada en `AVA/README.md` y `AVA/ITERACION_2.md` dejó 138 pruebas automáticas superadas con `flutter test`, frente a 92 al cierre de la Iteración 1. Posteriormente se añadieron cinco pruebas (dos de HU-15 y tres de HU-09); las 143 pruebas definidas en el repositorio pasan correctamente, incluidas las añadidas tras el commit `b2af52c`. Las pruebas se ejecutaron con repositorios simulados en memoria; no se realizaron pruebas contra Firebase de producción.

| HU / requisito | Comprobación | Resultado | Evidencia |
| --- | --- | --- | --- |

Cuentas y roles | Gestión de estado de cuenta, | Superada `test/features/` (HU-13) | bloqueo y permisos de acceso. | `autenticacion/` `gestion_test.dart` («HU-13», 4 pruebas).

Tareas guiadas | Repetición, pasos, confirmación, | Superada `test/features/` (HU-14, | temporizador y barra de | `tareas/tareas_test.` HU-20–HU-22) | progreso. | `dart` («HU-14», 4 pruebas; «HU-20 y HU-21»; «HU-22», 2 pruebas).

Comedor y dietas | Registro semanal, encargado | Superada `test/features/` (HU-23–HU-25) | global, revisión, dietas y listado | `comedor_test.dart` de cocina. | («HU-23», incluido encargado global; «HU-24», 2 pruebas; «HU-25», 2 pruebas); `test/widget_test.` `dart` («Comedor del estudiante»).

Seguimiento, | Progreso, roles de tutor, historial Superada en `test/features/` historial y avisos | y condiciones de avisos y retrasos. app abierta*∗* `seguimiento_test.` (HU-26–HU-29) | `dart` («HU-26», 3 pruebas; «HU-27»; «HU-28», 2 pruebas; «HU-29», 2 pruebas).

Preferencias de | Guardado/reversión del tamaño Verificada; 2 `test/features/` accesibilidad (T-60, de letra y preferencias del perfil; | pruebas | `perfil/perfil_test.` HU-15) | pictogramas de tamaños y voz | nuevas | `dart`; `test/widget_` actualizados. | superadas `test.dart` («cambiar una preferencia cambia toda la app (HU-15)»).

Personalización de Edición personalizada de los seis 3 pruebas `test/features/` pictogramas de | pictogramas de acceso por | superadas `autenticacion/` acceso (HU-09) | alumno, manteniendo las claves | `gestion_test.dart`. internas.

Agenda semanal | Lectura de tareas de hoy y | Superada `test/widget_test.` (T-81 y cambios de comienzo de semana en el día | `dart` («T-81: Escuchar agenda) | actual. | en Hoy lee las tareas del día»); `test/features/` `agenda/calculos_` `agenda_test.dart` («la agenda semanal empieza siempre hoy»).

Interfaz y | Botones fijos, barra de progreso, | Superada `test/widget_test.` accesibilidad | submenús del perfil sin | `dart` («botones siempre (feedback de | desplazamiento, agenda semanal | en su sitio y barra de alumnos) | y separación de fin de semana. | progreso al empezar», «cada submenú del perfil cabe sin desplazarse», «Semana: un día por fila», «Siguiente», «Fin de semana: sábado y domingo aparte»).

Revisión visual | Comprobar pictogramas, logo e | Revisada Revisión visual indicada iconos web actualizados. | visualmente para los recursos; no se atribuye a una prueba automatizada.

Prueba con | Recoger observaciones de | Realizada; Observaciones y alumnado | alumnos del centro al probar la sin métricas cambios descritos en la app y aplicar ajustes de | consignadas sección de interacción y presentación. | implementación; no se indican fecha ni resultados cuantitativos.

Suite automática | Ejecución de las 143 pruebas del | 143/143 `AVA/README.md`; repositorio. | superadas `AVA/ITERACION_2.md`; pruebas nuevas en `test/features/` `perfil/perfil_test.` `dart` y `test/features/` `autenticacion/` `gestion_test.dart`.

**Nota sobre el asterisco (*).** La lógica de avisos se verificó con la aplicación abierta. No se implementó ni verificó el envío de push con la aplicación web cerrada; tampoco se afirma haber probado contra Firebase de producción.

## 6 Informe de seguimiento

La Iteración 2 completó HU-13, HU-14 y HU-20–HU-27, además de las tareas retomadas T-60 y T-81. En comparación con la Iteración 1, el equipo se organizó mejor y trabajó de forma más coordinada. Aunque esta iteración tuvo una carga de trabajo mayor, el trabajo principal quedó terminado el 1 de diciembre de 2026, dos días antes de la fecha prevista de cierre (3 de diciembre), lo que permitió revisar las pantallas y corregir errores visuales y otros detalles de presentación. Al cierre, 40 de las 41 tareas figuraban listas en Jira; T-130, relativa al envío de avisos con la aplicación cerrada, seguía pendiente y HU-28 y HU-29 permanecían «En curso» en Jira. La prueba con alumnos y el feedback del profesor produjeron los ajustes de accesibilidad e interacción descritos en Implementación. El balance de cierre que sigue distingue el estado del tablero de la implementación y de la validación final en el centro.

El código fuente está disponible en el repositorio de GitHub. La aplicación está desplegada para su prueba en este enlace.

### 6.1 Desviaciones respecto al diseño inicial (apartado 3)
1. **Comedor (boceto y HU-23).** Se implementaron ambos flujos: cada alumno registra sus días de lunes a viernes y el encargado pasa lista por aula. Se guardan en el mismo registro `comedor/{aulaId}_{fecha}`.
2. **Estructura de datos.** Aunque el apartado 3.2 proponía no crear colecciones, asistencia y dietas no encajaban en las existentes; se añadieron `comedor`, `dietas` con subcolección `cambios` y el documento `ajustes/comedor`.
3. **Estado de las cuentas de alumnos.** Como los estudiantes residen en `estudiantes/{uid}` y `acceso/{uid}`, se añadieron allí `estado` y `desactivadaEn`, además de `usuarios/{uid}`.
4. **Valores de estado de tarea.** Se conservaron los valores existentes de Iteración 1 (`pendiente` `/ iniciada / terminada`) en lugar de los propuestos en el entregable (`pendiente / en` `curso / completada`), para no romper datos.
5. **Cocina y encargado.** «Cocina autorizada» y «encargado del comedor» no son roles del modelo, que conserva `admin`, `tutor` y `estudiante`. El encargado es único para el centro y el tutor genera el listado de cocina.
6. **Avisos con app cerrada (T-130 y HU-29).** En la aplicación web sin servidor no se envían avisos al cerrarse la app; Cloud Functions requiere infraestructura de pago o una alternativa local Android. Con la app abierta, el aviso al tutor aparece al entrar en Seguimiento.
7. **Desactivación en Firebase Authentication.** Deshabilitar directamente la cuenta requiere un servidor con Cloud Functions/Admin SDK; la aplicación y `firestore.rules` bloquean las cuentas con `estado == ’desactivada’`.
8. **Listado de cocina sin revisión completa.** Como el diseño no definía qué hacer si el tutor no había revisado toda la asistencia, el listado usa las respuestas registradas e indica cuántos alumnos faltan por responder.
9. **Tutor familiar.** Según la matriz de permisos, solo consulta estado e historial; no confirma tareas ni accede a dietas.

Los campos de fecha, responsable y acuerdos individualizados de la tabla de seguimiento se mantienen pendientes cuando no hay datos documentados. Las capturas anteriores muestran el tablero y la actividad durante el transcurso de la iteración; las dos últimas evidencias corresponden al estado de Jira al cierre.

Figura 7: Estado inicial del tablero de Jira: tareas pendientes al comienzo del seguimiento.

Figura 8: Estado del tablero de Jira durante la Iteración 2.

Figura 9: Informe de actividad y seguimiento de Jira durante la Iteración 2.

Figura 10: Tablero de Jira al cierre de la Iteración 2: 40 tareas listas y T-130 aplazada.

Figura 11: Informe de actividad de Jira consultado al cierre de la Iteración 2.

## 7 Dedicación por integrante

Se estiman 12 horas por integrante. Para quienes faltaron a alguna reunión, se contabilizan 8 horas grupales y 4 individuales; para el resto, 10 horas grupales y 2 individuales.

| Integrante | Horas previstas | Horas grupales | Horas individuales |
| --- | --- | --- | --- |
| David Bacas Posadas | 12 | 8 | 6 |
| Adam Ben Chacha | 12 | 8 | 6 |
| Paula Cobos González | 12 | 8 | 6 |
| Manuel José Fernández Poyatos | 12 | 6 | 8 |
| Alberto David Gómez Gijón | 12 | 8 | 6 |
| Daniel Viloria Prieto | 12 | 4 | 6 |

## 8 Actas de reuniones

### 8.1 Acta de planificación de la iteración 2

| Campo | Detalle |
| --- | --- |
| Fecha y hora | Jueves 12/11/2026, 8:30 – 10:30 |
| Lugar o modalidad | Aula de clase, presencial (clase de teoría) |
| Asistentes | David Bacas Posadas, Adam Ben Chacha, Paula Cobos González, Manuel José Fernández Poyatos, Alberto David Gómez Gijón y Daniel Viloria Prieto |
| Modera / redacta | Adam Ben Chacha / David Bacas Posadas |

#### Objetivo

Revisar y planificar el trabajo de la segunda iteración.

**Orden del día**
1. Confirmar las fechas, el objetivo y el alcance previsto de la iteración 2.
2. Revisar las doce historias comprometidas, los 25 puntos y las dos tareas retomadas.
3. Revisar la secuencia semanal y la capacidad disponible.
4. Definir responsabilidades, asignaciones y seguimiento en Jira.

**Desarrollo y conclusiones**

Estuvimos redactando el documento entregable y realizamos la división del trabajo entre los integrantes.

**Próxima reunión:** Jueves 19/11/2026, de 8:30 a 10:30.

### 8.2 Acta de seguimiento de la iteración 2

| Campo | Detalle |
| --- | --- |
| Fecha y hora | Jueves 19/11/2026, 8:30 – 10:30 |
| Lugar o modalidad | Aula de clase, presencial |
| Asistentes | David Bacas Posadas, Adam Ben Chacha, Paula Cobos González, Manuel José Fernández Poyatos y Alberto David Gómez Gijón |
| Modera / redacta | Paula Cobos González / Alberto David Gómez Gijón |

#### Objetivo

Revisar el avance de la iteración 2 y actualizar la documentación del entregable.

**Orden del día**
1. Revisar el estado de las historias y tareas en Jira.
2. Compartir avances, dificultades y posibles bloqueos.
3. Actualizar las secciones del entregable con la información disponible.
4. Revisar próximos pasos y preparar el seguimiento de la iteración.

**Desarrollo y conclusiones**

El trabajo comenzó con la elaboración de los diagramas de flujo, la matriz de permisos y el modelo de datos. Una vez preparados estos artefactos, se inició la implementación de las funcionalidades reabiertas de la iteración 1 y de algunas funcionalidades previstas para la iteración 2. También se realizaron los bocetos de las pantallas del comedor.

**Próxima reunión:** Jueves 26/11/2026, durante la clase de teoría.

### 8.3 Acta de seguimiento de la iteración 2

| Campo | Detalle |
| --- | --- |
| Fecha y hora | Jueves 26/11/2026, 8:30 – 10:30 |
| Lugar o modalidad | Aula de clase, presencial |
| Asistentes | David Bacas Posadas, Adam Ben Chacha, Paula Cobos González, Alberto David Gómez Gijón y Daniel Viloria Prieto |
| Modera / redacta | Daniel Viloria Prieto / Adam Ben Chacha |

#### Objetivo

Revisar el avance de la iteración 2 y las evidencias de implementación y verificación recopiladas.

**Orden del día**
1. Revisar el estado de las historias y tareas de la iteración.
2. Repasar los resultados de las pruebas automáticas y funcionales.
3. Comentar las limitaciones detectadas y los aspectos pendientes.
4. Actualizar el entregable y acordar los próximos pasos.

**Desarrollo y conclusiones**

La mitad del grupo se dedicó a revisar los avances, mientras que la otra mitad continuó con la implementación. Además, se redactó en el documento entregable lo que se había avanzado hasta el momento.

### 8.4 Acta de cierre documental de la iteración 2

| Campo | Detalle |
| --- | --- |
| Fecha y hora | Miércoles 02/12/2026, 19:00 – 21:00 |
| Lugar o modalidad | Telemática, por Discord |
| Asistentes | David Bacas Posadas, Adam Ben Chacha, Paula Cobos González, Manuel José Fernández Poyatos y Alberto David Gómez Gijón |
| Modera / redacta | Adam David / Adam David |

#### Objetivo

Revisar el documento completo de la iteración 2 y finalizarlo para que sirva de referencia al iniciar la implementación.

**Orden del día**
1. Revisar el contenido completo y la coherencia de los apartados del entregable.
2. Comprobar el alcance, las tareas, la implementación prevista, las pruebas y el seguimiento documentados.
3. Completar la redacción pendiente y dejar el documento preparado para implementar.

**Desarrollo y conclusiones**

Se revisó el documento completo y se terminó de redactar para dejarlo listo como referencia de trabajo antes de iniciar la implementación. Esta acta recoge el cierre de la documentación, no la finalización de la implementación.
