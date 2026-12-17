Metodologías de Desarrollo Ágil

DOCUMENTACIÓN DEL PROYECTO

# SPRINT 1

## Planificación, seguimiento y cierre

Primera iteración (22/10/2026 – 11/11/2026)

Proyecto AUTOVIDA (26-175) – AVA (Agenda Virtual Accesible), para el alumnado del

PTVAL del Colegio Fundación Purísima Concepción. Este documento recoge la planificación,

el seguimiento, el registro horario, las evidencias de Jira y el cierre del SPRINT 1, además

del plan para el SPRINT 2 y un apartado para las actas.

Equipo

David Bacas Posadas | Alberto David Gómez Gijón

Paula Cobos González | Manuel José Fernández Poyatos

Contenido Planificación, seguimiento, registro horario y cierre del SPRINT 1; evidencias Jira

y plan del SPRINT 2

Fecha | 12 de noviembre de 2026

---

## Índice
- 1. Resumen del SPRINT 1 (p. 2)
- 2. Planificación inicial (p. 2)
- 2.1. Objetivo y alcance comprometido (p. 2)
- 2.2. Desglose de tareas (p. 3)
- 2.3. Calendario de trabajo (p. 6)
- 2.4. Reparto de responsabilidades (p. 7)
- 3. Registro de dedicación por integrante (p. 7)
- 4. Evidencias del tablero Jira (p. 7)
- 4.1. Integración de código y artefactos (p. 9)
- 5. Pruebas realizadas (p. 9)
- 6. Revisión del SPRINT 1 (p. 10)
- 7. Aceptación de las historias de usuario (p. 10)
- 8. Actas de las reuniones (p. 10)
- 8.1. Acta 1 – Reunión de MDA (p. 10)
- 8.2. Acta 2 – Reunión de MDA (p. 11)
- 8.3. Acta 3 – Reunión de MDA (p. 11)
- 9. Planificación del SPRINT 2 (p. 12)
- 9.1. Secuencia de trabajo propuesta (p. 12)
- 9.2. Desglose de tareas (p. 13)

## 1 Resumen del SPRINT 1

El objetivo de la iteración fue crear una primera agenda web sencilla y utilizable para el alumnado del PTVAL del Colegio de Educación Especial Fundación Purísima Concepción: consultar tareas y añadir actividades para organizar el día. Las automatizaciones y notificaciones complejas quedan para iteraciones posteriores. También se trabajaron las cuentas, los perfiles, la gestión de tareas y los apoyos de accesibilidad.

El SPRINT 1 se desarrolló desde el 22/10/2026 hasta el 11/11/2026 a las 23:59. El alcance acordado comprende las historias HU-01–HU-12 y HU-15–HU-19, con una estimación total de 37 puntos. Estas historias cubren cuentas y roles, tareas personales y del centro, horarios, información e instrucciones accesibles, acceso, agenda, anticipación, preferencias, aulas, permisos y perfil del estudiante.

**Estado al cierre (11/11/2026):** se realizó la revisión funcional. La captura de Jira muestra 94 tareas en estado *Listo*; tras detectar dos incidencias, se reabren esas tareas para la iteración 2, por lo que el balance queda en 92 completadas y 2 por completar. El equipo informa de 91 pruebas automáticas superadas y de una prueba de uso simulada. Se aceptaron 15 de las 17 historias; HU-10 y HU-15 quedan pendientes de cierre por las tareas reabiertas T-81 y T-60. La retrospectiva se recogerá en el documento de la iteración 2.

## 2 Planificación inicial

### 2.1 Objetivo y alcance comprometido

El objetivo funcional es permitir que los perfiles autorizados creen y organicen tareas y que el estudiante consulte una agenda comprensible, adaptada a sus preferencias. El alcance corresponde a las historias incluidas en el alcance acordado:

| HU | Historia incluida | Puntos |
| --- | --- | --- |
| HU-01 HU-02 HU-03 HU-04 HU-05 HU-06 HU-07 HU-08 HU-09 HU-10 HU-11 HU-12 HU-15 HU-16 HU-17 HU-18 HU-19 | Crear una cuenta de usuario Editar una cuenta de usuario Asignar un rol de acceso Gestionar una tarea personal Definir el horario de una tarea Añadir información accesible a una tarea Definir instrucciones y, opcionalmente, una ruta de tarea Crear y asignar un encargo del centro Iniciar sesión de forma accesible Consultar la agenda diaria o semanal Anticipar la siguiente tarea Registrar el inicio y fin de una tarea Personalizar las preferencias de accesibilidad Gestionar aulas y asignar tutores Limitar el acceso a estudiantes asignados Iniciar sesión como tutor o administrador Configurar el perfil del estudiante | 2 1 2 3 2 2 3 2 3 2 1 1 3 3 2 2 3 |

| HU | Historia incluida (continuación) |  | Puntos |
| --- | --- | --- | --- |

### 2.2 Desglose de tareas

Las tareas se agrupan por historia con la misma descomposición y las mismas claves T utilizadas en el entregable de DGP y en el cronograma de la iteración. Algunas tareas transversales se vinculan a más de una historia.

#### HU-01 – Crear cuentas del centro y familias
- T-10: Crear el usuario administrador inicial.
- T-24: Listar las cuentas.
- T-25: Crear una cuenta de tutor.
- T-26: Crear una cuenta de estudiante.
- T-30: Impedir crear una cuenta duplicada.

#### HU-02 – Editar una cuenta de usuario
- T-27: Editar los datos de una cuenta.

#### HU-03 – Asignar un rol de acceso
- T-29: Asignar un rol a una cuenta.
- T-46: Limitar las funciones disponibles según el rol.

#### HU-04 – Gestionar una tarea personal
- T-65: Listar las tareas de un estudiante.
- T-66: Crear una tarea con nombre (también vinculada a HU-08).
- T-69: Elegir el tipo de tarea.
- T-78: Validar los campos obligatorios.
- T-79: Editar una tarea.
- T-80: Eliminar una tarea.

#### HU-05 – Definir el horario de una tarea
- T-71: Indicar la hora de inicio.
- T-72: Indicar la hora de fin.

#### HU-06 – Añadir información accesible a una tarea
- T-68: Añadir una descripción a la tarea.
- T-70: Asociar un pictograma a la tarea.

#### HU-07 – Definir instrucciones y, opcionalmente, una ruta de tarea
- T-74: Añadir un paso.
- T-75: Editar un paso.
- T-76: Eliminar un paso.
- T-77: Reordenar los pasos.
- T-86: Mostrar los pasos en el detalle de la tarea.

#### HU-08 – Crear y asignar un encargo del centro
- T-67: Asignar la tarea a uno o varios estudiantes o a un aula.

#### HU-09 – Iniciar sesión de forma accesible
- T-19: Mostrar la selección del estudiante.
- T-20: Mostrar el método de acceso configurado.
- T-21: Permitir el acceso con PIN.
- T-22: Permitir el acceso con secuencia de pictogramas.
- T-23: Permitir el acceso con contraseña.
- T-31: Configurar el método de acceso.
- T-32: Configurar el PIN o la secuencia de pictogramas.

#### HU-10 – Consultar la agenda diaria y semanal
- T-81: Obtener las tareas del estudiante para el día actual.
- T-82: Ordenar las tareas por hora.
- T-83: Crear la tarjeta de tarea (pictograma, nombre y hora).
- T-84: Mostrar la lista de tareas del día.
- T-85: Abrir el detalle de una tarea.
- T-87: Mostrar un aviso si no hay tareas.
- T-88: Actualizar la agenda.

#### HU-11 – Anticipar la siguiente tarea («Ahora y después»)
- T-95: Distinguir la siguiente tarea y actualizarla al completar la actual.

#### HU-12 – Registrar accesiblemente el inicio y fin de una tarea
- T-96: Confirmar y registrar el inicio o fin de una tarea.

#### HU-15 – Personalizar las preferencias de accesibilidad
- T-54: Elegir el formato del contenido: pictogramas, imágenes reales o texto.
- T-55: Activar o desactivar el sonido.
- T-56: Activar o desactivar la voz.
- T-57: Activar o desactivar los botones grandes.
- T-58: Elegir los colores.
- T-59: Elegir la tipografía.
- T-60: Elegir el tamaño de letra.
- T-61: Elegir la posición de menús y botones.
- T-62: Guardar las preferencias en Firestore.
- T-63: Aplicar las preferencias visuales al tema.
- T-64: Aplicar botones grandes a la interfaz del estudiante.

#### HU-16 – Gestionar aulas y asignar tutores
- T-33: Asignar un tutor a un estudiante.
- T-34: Desasignar un tutor de un estudiante.
- T-35: Indicar si el tutor es del centro o familiar.
- T-36: Ver los tutores asignados a un estudiante.
- T-37: Listar las aulas.
- T-38: Crear un aula.
- T-39: Editar un aula.
- T-40: Eliminar un aula.
- T-41: Añadir un estudiante a un aula.
- T-42: Quitar un estudiante de un aula.
- T-43: Asignar el tutor responsable de un aula.

#### HU-17 – Limitar el acceso a estudiantes asignados
- T-12: Crear las reglas iniciales de seguridad.
- T-44: Mostrar al tutor solo sus estudiantes.
- T-45: Bloquear en Firestore el acceso a estudiantes no asignados.
- T-47: Mostrar un aviso de acceso denegado.

#### HU-18 – Iniciar sesión como tutor o administrador
- T-05: Activar Authentication con email y contraseña.
- T-13: Mostrar el inicio de sesión de tutor y administrador.
- T-14: Iniciar sesión con email y contraseña.
- T-15: Mostrar un error si las credenciales son incorrectas.
- T-16: Recuperar la contraseña por email.
- T-17: Cerrar sesión.
- T-18: Redirigir tras el inicio según el rol.

#### HU-19 – Configurar el perfil del estudiante
- T-48: Ver el perfil de un estudiante.
- T-49: Editar el nombre.
- T-50: Editar el lugar de residencia.
- T-51: Añadir o cambiar la fotografía del estudiante.
- T-52: Editar la información que le calma.
- T-53: Editar la información que necesita.

**Tareas de diseño compartidas entre historias**
- T-89 (HU-09 y HU-18): Bocetar el acceso de tutor, administrador y estudiante.
- T-90 (HU-01, HU-02 y HU-03): Bocetar el listado y los formularios de cuentas.
- T-91 (HU-16): Bocetar la gestión de aulas, estudiantes y tutores.
- T-92 (HU-15 y HU-19): Bocetar el perfil del estudiante y sus preferencias de accesibilidad.
- T-93 (HU-04 a HU-08): Bocetar la creación y edición de tareas, incluidos horario, apoyos y pasos.
- T-94 (HU-10 a HU-12): Bocetar la agenda diaria/semanal, la siguiente tarea y el registro de inicio y fin.

**Tareas técnicas transversales**
- T-01: Generar las plataformas Android e iOS del proyecto Flutter.
- T-02: Actualizar las dependencias del `pubspec.yaml`.
- T-03: Crear el proyecto de Firebase.
- T-04: Añadir al equipo como miembros del proyecto de Firebase.
- T-06: Crear la base de datos Firestore en una región de la UE.
- T-07: Conectar la aplicación con Firebase mediante `flutterfire configure`.
- T-08: Inicializar Firebase en `main.dart`.
- T-09: Crear las colecciones de Firestore según el modelo de datos.
- T-11: Cargar los datos de prueba.

El trabajo pendiente de mayor prioridad se tendrá en cuenta al planificar el SPRINT 2.

### 2.3 Calendario de trabajo
- **Semana 1 (22/10–28/10):** cerrar alcance y roles, crear el repositorio, Jira y Firebase, y preparar arquitectura, modelo de datos y primeros bocetos.
- **Semana 2 (29/10–04/11):** iniciar el acceso, gestión de cuentas y aulas, y perfiles accesibles; probar cada función al terminarla.
- **Semana 3 (05/11–11/11):** completar tareas y agenda básica, integrar y probar, revisar accesibilidad, corregir incidencias, actualizar horas y registrar las reuniones en este informe, y preparar la entrega y revisión.

El calendario anterior es la planificación inicial. Según el seguimiento, se reorganizó el orden de algunas tareas por sus dependencias, sin retrasar la fecha de cierre del 11/11/2026. Las fechas efectivas y las desviaciones respecto a la planificación se detallan en el informe de planificación.

### 2.4 Reparto de responsabilidades

En este SPRINT se combinan los roles organizativos con las responsabilidades técnicas y transversales:

| Integrante | Rol organizativo | Responsabilidad técnica y transversal |
| --- | --- | --- |
| David Bacas Posadas | Coordinador | Especificación y diseño |
| Alberto David Gómez Gijón | Catalogador | Implementación y pruebas |
| Manuel José Fernández Poyatos | Moderador (Product Owner) | Planificación, gestión y documentación |
| Daniel Viloria Prieto | Presentador | Implementación y pruebas |
| Paula Cobos González | Usabilidad y Accesibilidad | Implementación y pruebas; revisión transversal de accesibilidad |
| Adam Ben Chacha | Gestor de Calidad (Scrum Master / QA) | Implementación y pruebas; revisión transversal de calidad |

## 3 Registro de dedicación por integrante

La tabla recoge las horas de clase y las horas dedicadas fuera de clase por cada integrante de esta asignatura. Adam Ben Chacha y Daniel Viloria Prieto no la cursan y, por tanto, no se incluyen en este registro. Hubo tres clases de dos horas; David Bacas Posadas no asistió a una, así que se le contabilizan cuatro horas de clase.

| Integrante | Clase (h) | Fuera de clase (h) |
| --- | --- | --- |
| David Bacas Posadas Paula Cobos González Manuel José Fernández Poyatos Alberto David Gómez Gijón | 4 6 6 6 | 4 3 3 4,5 |
| Total | 22 | 14,5 |

## 4 Evidencias del tablero Jira

El tablero recoge más tareas que las estrictamente habituales de desarrollo, porque también se registraron trabajos iniciales de organización y preparación del proyecto, como el reparto de roles, la elaboración de documentos y la configuración de las herramientas. Por ello, el número total de tareas incluye esas actividades además de las tareas de implementación.

Las capturas siguientes documentan el tablero y las tareas registradas para la iteración. La cifra de 94 tareas en estado *Listo* debe leerse junto con el resultado de la revisión: después de ella se reabrieron dos tareas, por lo que el balance final es de 92 tareas completadas y 2 pendientes.

Figura 1: Evidencia del tablero Jira (1).

Figura 2: Evidencia del tablero Jira (2).

Figura 3: Evidencia del tablero Jira (3).

### 4.1 Integración de código y artefactos

El trabajo se integra de forma incremental en el repositorio GitHub `https://github.com/` `Leonin04/AVA`: ramas de funcionalidad vinculadas a tickets, integración en `develop` y revisión por otra persona antes de incorporar cambios a la versión estable `main`. Los bocetos, storyboard, diagramas, documentación y pruebas se versionan junto al producto y se enlazan desde las tarjetas Jira.

La arquitectura, el modelo de datos y los casos de uso están definidos. Los diseños de pantalla se cerraron el 05/11. La implementación documenta los flujos de acceso, perfiles, tareas y agenda, además de capturas de la aplicación. El alcance de validación de este SPRINT se centró en la versión web; probar otros dispositivos queda fuera de esta iteración.

## 5 Pruebas realizadas

Según los resultados comunicados por el equipo, se superaron 91 pruebas automáticas. Además, se realizó un uso simulado de la aplicación, recorriendo flujos habituales con datos ficticios; durante esas sesiones se detectaron y corrigieron errores funcionales y defectos visuales. En la revisión final se identificaron dos incidencias que se reabren para la iteración 2: la lectura por voz de la agenda y la aplicación del tamaño de letra.

La validación del SPRINT 1 se centró en la versión web. Las pruebas en otros dispositivos no forman parte del alcance de esta iteración y no se contabilizan como trabajo pendiente de cierre.

## 6 Revisión del SPRINT 1

La revisión funcional y el cierre tuvieron lugar el 11/11/2026, de 18:00 a 20:30, con la asistencia de los seis integrantes del equipo. Se demostró y revisó el incremento, contrastándolo con el alcance previsto de 17 historias y 37 puntos. El seguimiento informa que la fecha de entrega se mantuvo; algunas tareas se reordenaron por dependencias.

La captura de Jira muestra 94 tareas en estado *Listo*. Después de la revisión se reabrieron dos tareas para la iteración 2: HU-10/T-81, por el error de lectura por voz de la agenda, y HU-15/T-60, por el cambio del tamaño de letra. El equipo confirmó la aceptación de las otras 15 historias, según se detalla en el apartado siguiente.

## 7 Aceptación de las historias de usuario

En la revisión del SPRINT 1, el equipo aceptó 15 de las 17 historias incluidas en el alcance comprometido: HU-01–HU-09, HU-11–HU-12 y HU-16–HU-19. Las dos historias restantes quedan pendientes de cierre porque tienen trabajo reabierto para la siguiente iteración:
- **HU-10 – Consultar la agenda diaria o semanal:** queda reabierta la tarea T-81 por el fallo de lectura por voz de la agenda.
- **HU-15 – Personalizar las preferencias de accesibilidad:** queda reabierta la tarea T-60 por el fallo al cambiar el tamaño de letra.

Por tanto, la aceptación queda registrada para todas las historias salvo HU-10 y HU-15, que se volverán a validar cuando se completen las correcciones en el SPRINT 2.

## 8 Actas de las reuniones

Se recogen las actas de las tres reuniones de MDA celebradas los viernes 23/10, 30/10 y 06/11 durante el SPRINT 1. El orden del día, el desarrollo y los acuerdos se resumen según la información disponible.

### 8.1 Acta 1 – Reunión de MDA

| Fecha y hora | Viernes 23/10/2026, 10:30 – 12:30 |
| --- | --- |
| Lugar o modalidad | En clase |
| Asistentes | Paula Cobos González, Manuel José Fernández Poyatos y Alberto David Gómez Gijón |
| Ausentes | David Bacas Posadas |
| Modera / redacta | Alberto David Gómez Gijón / Paula Cobos González |

**Orden del día**
1. Comenzar la redacción del documento de la iteración.
2. Repartir las tareas que se realizarán durante la iteración.

**Desarrollo**

Los asistentes comenzaron a redactar el documento de la iteración y a organizar el trabajo

previsto, distribuyendo las tareas que se realizarían durante esta.

**Acuerdos y decisiones**
- Iniciar la preparación del documento y avanzar en las tareas repartidas para la iteración.

**Próxima reunión:** 30/10/2026, 10:30 – 12:30, en clase.

### 8.2 Acta 2 – Reunión de MDA

| Fecha y hora | Viernes 30/10/2026, 10:30 – 12:30 |
| --- | --- |
| Lugar o modalidad | En clase |
| Asistentes | David Bacas Posadas, Paula Cobos González, Manuel José Fernández Poyatos y Alberto David Gómez Gijón |
| Ausentes | Ninguno |
| Modera / redacta | Manuel José Fernández Poyatos / David Bacas Posadas |

**Orden del día**
1. Trabajar en los bocetos de la aplicación.

**Desarrollo**

Los asistentes dedicaron la sesión a elaborar los bocetos de las pantallas de la aplicación.

**Acuerdos y decisiones**
- Continuar el trabajo de diseño mediante los bocetos de la aplicación.

**Próxima reunión:** 06/11/2026, 10:30 – 12:30, en clase.

### 8.3 Acta 3 – Reunión de MDA

| Fecha y hora | Viernes 06/11/2026, 10:30 – 12:30 |
| --- | --- |
| Lugar o modalidad | En clase |
| Asistentes | David Bacas Posadas, Paula Cobos González, Manuel José Fernández Poyatos y Alberto David Gómez Gijón |
| Ausentes | Ninguno |
| Modera / redacta | Paula Cobos González / Alberto David Gómez Gijón |

**Orden del día**
1. Revisar que todos los bocetos estén terminados.
2. Comenzar la implementación de la aplicación.

**Desarrollo**

El equipo comprobó que todos los bocetos estuvieran realizados y comenzó la implementación de la aplicación.

**Acuerdos y decisiones**
- Tomar los bocetos terminados como referencia y continuar con la implementación.

**Próxima reunión:** 13/11/2026, 10:30 – 12:30, en clase.

La retrospectiva se documentará en el informe de la iteración 2.

## 9 Planificación del SPRINT 2

La segunda iteración abordará los pasos de las tareas, la repetición semanal, los avisos, el seguimiento del tutor y la gestión del comedor, de acuerdo con la planificación de DGP0 y las historias priorizadas en MDA0. El alcance suma 25 puntos y comprende las historias de la tabla.

| HU | Historia y alcance previsto | Trazabilidad DGP0 | Puntos |
| --- | --- | --- | --- |
| HU-13 HU-14 HU-20 HU-21 HU-22 HU-23 HU-24 HU-25 HU-26 HU-27 HU-28 HU-29 | Como administrador, quiero desactivar una cuenta para retirar su acceso cuando deje de utilizarse. La cuenta desactivada no podrá iniciar sesión y su registro se conservará. Como tutor o familiar, quiero elegir los días de repetición de una tarea. La tarea aparecerá solo esos días y la repetición se podrá editar. Como estudiante, quiero ver una instrucción cada vez para concentrarme en el paso actual; se mostrará el contenido visual, textual o audiovisual configurado. Como estudiante, quiero confirmar que he terminado el paso actual para avanzar; la confirmación será accesible y evitará avanzar por un toque accidental. Como estudiante, quiero ver cuánto tiempo queda para una actividad. El temporizador solo aparecerá cuando el tutor lo active para esa tarea. Como estudiante encargado, quiero indicar para cada compañero si come en el centro. El registro corresponderá a una fecha y aula; el estudiante no verá ni modificará dietas. Como tutor autorizado, quiero registrar la dieta asignada a un estudiante. El dato solo será visible para los perfiles autorizados y cada cambio quedará registrado. Como tutor responsable, quiero generar el listado diario del comedor para cocina, por fecha y aula, usando asistencia revisada y mostrando solo los datos necesarios. Como tutor, quiero consultar el estado y progreso de las tareas de mis estudiantes para identificar quién necesita apoyo. Los estados serán pendiente, en curso o completada. Como tutor, quiero consultar las tareas completadas por día o semana para revisar el progreso; el historial mostrará tarea, estudiante y fecha. Como estudiante o tutor, quiero configurar avisos previos a las tareas. Se enviarán con la antelación elegida, incluso si la aplicación está cerrada o en segundo plano. Como tutor, quiero recibir un aviso si una tarea no se inicia o termina a tiempo, para poder ofrecer apoyo. El aviso identificará la tarea y al estudiante. | RF-01 RF-17 RF-20, RF-21 RF-21 RF-27 RF-39, RI11 RF-39, RI11 RF-39, RI11 RF-33 RF-34, RI08 RF-25, RNF-07 RF-35 | 1 2 2 2 2 2 2 3 3 2 2 2 |
|  |  | Total previsto | 25 |

### 9.1 Secuencia de trabajo propuesta
- **Semana 1:** confirmar capacidad y criterios; preparar los cambios de datos y permisos para la desactivación de cuentas (HU-13), la repetición semanal (HU-14) y las tareas con pasos y temporizador (HU-20–HU-22).
- **Semana 2:** implementar y probar la consulta y confirmación de pasos y el temporizador; desarrollar el registro de asistencia, las dietas autorizadas y el listado para cocina (HU-23– HU-25).
- **Semana 3:** completar la consulta del estado e historial de tareas y las notificaciones previas y de demora (HU-26–HU-29); integrar los flujos, revisar accesibilidad, corregir incidencias y preparar la revisión y retrospectiva.

### 9.2 Desglose de tareas

La siguiente descomposición inicial concreta las doce historias previstas para la iteración 2. Se utiliza la numeración consolidada de este informe: las HU-12 y HU-13 de MDA0 corresponden aquí a HU-13 y HU-14, y las HU-19–HU-28 de MDA0 a HU-20–HU-29. Las claves T continúan la secuencia de la iteración 1 y deberán confirmarse y asignarse en Jira.

**Trabajo reabierto de la iteración 1: HU-10 / T-81.** Al pedir la lectura por voz de la agenda, la aplicación siempre dice «No hay tareas planificadas», aunque haya tareas programadas. En la iteración 2 se reabrirá y completará T-81 (obtener las tareas del estudiante para el día actual). Para cerrar la incidencia, se comprobará también que la lectura corresponda a las tareas que T-84 muestra en la lista diaria y que T-87 solo anuncie que no hay tareas cuando realmente no quede ninguna. **Otra tarea reabierta: HU-15 / T-60.** Se ha detectado un fallo al modificar el tamaño de letra. En la iteración 2 se reabrirá y completará esta tarea, comprobando que el tamaño seleccionado se guarda y se aplica a la interfaz (T-62 y T-63).

#### HU-13 – Desactivar una cuenta
- T-97: Incorporar la acción para desactivar una cuenta desde su gestión administrativa.
- T-98: Guardar el estado de la cuenta sin eliminar sus datos ni su historial.
- T-99: Impedir el inicio de sesión de una cuenta desactivada y verificar que su registro se conserva.

#### HU-14 – Configurar repetición semanal
- T-100: Añadir la selección de días de repetición al crear o editar una tarea.
- T-101: Guardar la configuración de repetición asociada a la tarea.
- T-102: Mostrar la tarea en la agenda únicamente los días seleccionados.
- T-103: Actualizar las apariciones futuras cuando se modifiquen los días de repetición.

#### HU-20 – Consultar el paso actual
- T-104: Obtener los pasos de la tarea en el orden configurado.
- T-105: Mostrar al estudiante una sola instrucción cada vez, con el apoyo visual, textual o audiovisual disponible.
- T-106: Actualizar la vista al cambiar el paso actual e indicar claramente el final de la secuencia.

#### HU-21 – Confirmar un paso completado
- T-107: Incorporar un control accesible para confirmar la finalización del paso actual.
- T-108: Solicitar confirmación para evitar avanzar por un toque accidental.
- T-109: Guardar el paso completado y avanzar solo tras confirmar; mantener el estado si se cancela.

#### HU-22 – Consultar un temporizador visual
- T-110: Permitir al tutor activar o desactivar el temporizador en una tarea.
- T-111: Calcular y mostrar visualmente el tiempo restante de la actividad.
- T-112: Mostrar el temporizador solo cuando esté activado y gestionar su inicio y finalización.

#### HU-23 – Registrar asistencia al comedor por aula
- T-113: Mostrar al estudiante encargado el listado de compañeros del aula y la fecha correspondiente.
- T-114: Permitir marcar «come» o «no come» y guardar cada respuesta asociada a la fecha y el aula.
- T-115: Permitir al tutor responsable revisar y corregir la asistencia, sin exponer al estudiante la información sobre dietas.

#### HU-24 – Registrar una dieta autorizada
- T-116: Permitir al tutor autorizado registrar y actualizar la dieta de un estudiante.
- T-117: Restringir la consulta de la información dietética a los perfiles autorizados.
- T-118: Registrar los cambios realizados en la dieta.

#### HU-25 – Generar el listado para cocina
- T-119: Obtener la asistencia revisada y las dietas autorizadas para una fecha y aula.
- T-120: Generar el listado diario de comedor con los datos necesarios para cocina.
- T-121: Comprobar que el listado corresponde al aula y fecha seleccionadas y no expone información innecesaria.

#### HU-26 – Consultar el estado de las tareas
- T-122: Registrar los estados pendiente, en curso y completada a partir de la actividad del estudiante.
- T-123: Mostrar al tutor el estado y progreso de las tareas de sus estudiantes asignados.
- T-124: Permitir al tutor confirmar la finalización de una tarea.

#### HU-27 – Consultar el registro de tareas completadas
- T-125: Guardar los datos necesarios del registro de finalización: tarea, estudiante y fecha.
- T-126: Consultar el historial por estudiante y por periodo diario o semanal.
- T-127: Mostrar los resultados del historial de forma comprensible para el tutor.

#### HU-28 – Configurar avisos antes de una tarea
- T-128: Permitir al estudiante o tutor configurar la antelación del aviso previo.
- T-129: Programar el aviso según la hora de la tarea y la antelación seleccionada.
- T-130: Enviar el aviso aunque la aplicación esté en segundo plano o cerrada.
- T-131: Actualizar o cancelar avisos cuando cambie la hora o configuración de la tarea.

#### HU-29 – Avisar al tutor de una tarea no iniciada o terminada a tiempo
- T-132: Detectar si la tarea no se inicia o no finaliza dentro del tiempo previsto.
- T-133: Identificar al tutor destinatario de acuerdo con la asignación del estudiante.
- T-134: Enviar un aviso que identifique la tarea y al estudiante relacionado.
- T-135: Verificar las condiciones de envío para evitar avisos incorrectos o duplicados.
