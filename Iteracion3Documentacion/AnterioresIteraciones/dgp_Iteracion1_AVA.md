Dirección y Gestión de Proyectos

DOCUMENTACIÓN DEL PROYECTO

# Entregable 1

Primera iteración (22/10/2026 – 11/11/2026)

Proyecto AUTOVIDA (26-175) – AVA (Agenda Virtual Accesible), para el alumnado del

PTVAL del Colegio Fundación Purísima Concepción. Este documento recoge el trabajo de

la primera iteración: planificación, análisis y diseño, implementación, pruebas, seguimiento,

registro de horas y actas.

Equipo

David Bacas Posadas | Adam Ben Chacha

Paula Cobos González | Manuel José Fernández Poyatos

Alberto David Gómez Gijón | Daniel Viloria Prieto

Contenido Planificación, diseño, implementación y seguimiento de la iteración 1

Fecha | 11 de noviembre de 2026

---

## Índice
- 1. Organización de la iteración (p. 2)
- 2. Planificación de la iteración (p. 3)
- 3. Análisis y diseño (iteración 1) (p. 17)
- 4. Implementación (p. 22)
- 5. Verificación y pruebas (p. 27)
- 6. Informe de seguimiento (p. 29)
- 7. Dedicación estimada por miembro (p. 32)
- 8. Actas de reuniones (p. 33)

## 1 Organización de la iteración

### 1.1 Roles y funciones

Los roles organizativos siguen la rotación del manual de coordinación. En cuanto a las funciones técnicas, cada miembro asume uno de estos tres bloques: **Especificación y diseño**, **Implementación y pruebas** o **Planificación, gestión y documentación**. Paula (Usabilidad y Accesibilidad) y Adam (Calidad) mantienen además su responsabilidad transversal y apoyan en otras tareas.

| Miembro | Rol | Bloque técnico |
| --- | --- | --- |
| David Bacas Posadas | Coordinador | Especificación y diseño |
| Alberto David Gómez Gijón | Catalogador | Implementación y pruebas |
| Manuel José Fernández Poyatos | Moderador | Planificación, gestión y documentación |
| Daniel Viloria Prieto | Presentador | Implementación y pruebas |
| Paula Cobos González | Usabilidad / Accesibilidad | Implementación y pruebas |
| Adam Ben Chacha | Calidad | Implementación y pruebas |

### 1.2 Herramientas
- **Código:** repositorio en GitHub con las ramas `main` y `develop`.
- **Tablero de tareas:** *Jira*.
- **Servidor:** proyecto de Firebase.
- **Documentación:** plantilla de LATEX de la primera entrega.

## 2 Planificación de la iteración

### 2.1 Planificación inicial

La iteración empieza el jueves 22/10/2026 y se entrega el 11/11/2026 (hasta las 23:59). Dura unas tres semanas, con sesiones presenciales de prácticas el 22/10, el 29/10 y el 05/11, en las que se revisa el avance en el tablero de tareas.
- **Semana 1 (22/10 – 28/10):** cerrar la planificación inicial y los roles, crear el repositorio, el tablero y el proyecto de Firebase, y hacer la arquitectura, el modelo de datos y los primeros bocetos. Las tareas técnicas T-01–T-12 se distribuyen en paralelo entre los seis integrantes durante los siete días, agrupando configuración Flutter, repositorio, arquitectura, Firebase, datos y scripts de prueba para equilibrar la carga inicial y evitar concentrar el arranque en una sola persona.
- **Semana 2 (29/10 – 04/11):** inicio de sesión, gestión de cuentas, aulas y perfiles accesibles, probando cada funcionalidad según se termina.
- **Semana 3 (05/11 – 07/11):** completar el desarrollo funcional de tareas y agenda, incluida la integración inicial.
- **Colchón final (08/11 – 11/11):** reservar cuatro días para la suite automática, auditoría de accesibilidad con referencia a WCAG 2.2 AA, contraste y objetivos táctiles en tabletas, corrección de incidencias y consolidación de la memoria y su control de calidad.

El cronograma reserva del 08/11 al 11/11/2026 como margen de cierre: pruebas automáticas, revisión de accesibilidad con referencia a WCAG 2.2 AA, contraste y objetivos táctiles en tabletas, corrección de incidencias y control de calidad de la memoria. La planificación sitúa el desarrollo funcional hasta el 07/11/2026, tres o cuatro días antes de la entrega.

### 2.2 Alcance de la iteración 1

La primera iteración comprende HU-01–HU-12 y HU-15–HU-19, con 37 puntos. Se aplica la numeración oficial del equipo: HU-01 crea cuentas y HU-02, separada de la historia inicial, las edita; desde entonces las historias posteriores llevan un número más que en la numeración original. HU-13 (desactivación de cuentas) y HU-14 (repetición semanal avanzada) quedan reservadas para la iteración 2. El alcance incluye cuentas, tareas y horarios, apoyos accesibles, agenda, preferencias, aulas, permisos y perfiles.

| HU | Historia | Prioridad | Puntos |
| --- | --- | --- | --- |
| HU-01 HU-02 HU-03 HU-04 HU-05 HU-06 HU-07 HU-08 HU-09 HU-10 | Crear cuentas del centro y familias Editar una cuenta de usuario Gestionar roles de acceso Gestionar una tarea personal Definir el horario de una tarea Añadir información accesible a una tarea Definir instrucciones y, opcionalmente, una ruta de tarea Crear y asignar un encargo del centro Iniciar sesión de forma accesible Consultar la agenda diaria y semanal | Alta Alta Alta Alta Alta Alta Alta Alta Alta Alta | 2 1 2 3 2 2 3 2 3 2 |
| HU-11 HU-12 HU-15 HU-16 HU-17 HU-18 HU-19 | Anticipar la siguiente tarea: Ahora y después Registrar accesiblemente inicio y fin de tarea Personalizar las preferencias de accesibilidad Gestionar aulas y asignar tutores Limitar el acceso a estudiantes asignados Iniciar sesión como tutor o administrador Configurar el perfil del estudiante | Alta Alta Alta Alta Alta Alta Alta | 1 1 3 3 2 2 3 |

**2.2.1. Requisitos funcionales de agenda y ejecución**

Los requisitos funcionales vinculados a HU-10–HU-12 se concretan así:

| RF | Definición para esta iteración | HU |
| --- | --- | --- |
| RF-22 | Agenda diaria visual por momentos del día, con pictogramas y texto legible. | HU-10 |
| RF-23 | Agenda semanal de siete días, con identificación cromática pastel y etiquetas legibles para cada día. | HU-10 |
| RF-24 | Anticipación «Ahora y después»: presentar solo la tarea actual («AHORA») y la siguiente («DESPUÉS») para reducir la carga cognitiva. | HU-10, HU-11 |
| RF-26 | El estudiante confirma de forma accesible el inicio y la finalización de una tarea. | HU-12 |
| RF-28 | Al completar una tarea, mostrar un refuerzo visual tranquilo y ofrecer refuerzo auditivo opcional. | HU-12 |

**Nota de control de configuración:** la definición de RF-24 como modo «Ahora y después» difiere de la definición de la línea base original, donde RF-24 designa la cobertura de la jornada completa e incluye tareas domésticas. Esta memoria usa la definición operativa indicada para HU-10 y HU-11. El cambio debe aprobarse en el control de cambios para evitar que dos requisitos compartan el mismo identificador.

### 2.3 Historias de usuario

Las historias y sus criterios de aceptación se expresan con la numeración oficial del equipo. Las tareas vinculadas descomponen el trabajo comprometido y mantienen la trazabilidad con cada historia.

**HU-01 — Crear cuentas del centro y familias** | Iteración 1 · Prioridad alta · 2 puntos *Usuario: Administrador del sistema* Como administrador, quiero crear cuentas para tutores del centro y familiares, y habilitar las cuentas de acceso del alumnado, para organizar el acceso a la agenda.
- El administrador puede crear una cuenta de tutor o estudiante con los datos identificativos requeridos.
- Si ya existe una cuenta con el mismo identificador, no se crea otra y se informa del motivo.

**Tareas vinculadas:**
- **T-10:** Crear el usuario administrador inicial.
- **T-24:** Listar las cuentas.
- **T-25:** Crear una cuenta de tutor.
- **T-26:** Crear una cuenta de estudiante.
- **T-30:** Impedir crear una cuenta duplicada.

**HU-02 — Editar una cuenta de usuario** | Iteración 1 · Prioridad alta · 1 puntos *Usuario: Administrador del sistema* Como administrador, quiero editar los datos de las cuentas de tutores y estudiantes, para mantener actualizada su información y su acceso a la agenda.
- El administrador puede actualizar los datos identificativos de una cuenta existente de tutor o estudiante.
- Los cambios se guardan en la cuenta correcta y el sistema impide guardar un identificador ya asociado a otra cuenta.

**Tareas vinculadas:**
- **T-27:** Editar los datos de una cuenta.

**HU-03 — Asignar un rol de acceso** | Iteración 1 · Prioridad alta · 2 puntos *Usuario: Administrador del sistema* Como administrador, quiero asignar un rol a una cuenta, para limitar sus funciones a las que necesita.
- El administrador puede seleccionar y guardar uno de los roles disponibles: administrador, tutor o estudiante.
- Tras guardar, la cuenta solo puede acceder a las funciones permitidas para el rol asignado.

**Tareas vinculadas:**
- **T-29:** Asignar un rol a una cuenta.
- **T-46:** Limitar las funciones disponibles según el rol.

**HU-04 — Gestionar una tarea personal** | Iteración 1 · Prioridad alta · 3 puntos *Usuario: Estudiante o tutor autorizado (del centro o familiar)* Como estudiante o tutor autorizado, quiero crear, modificar y eliminar tareas personales, para organizar las actividades del estudiante.
- El estudiante puede crear, modificar y eliminar sus tareas personales; el tutor o familiar autorizado puede gestionar las del perfil vinculado.
- Los cambios se guardan en la tarea correcta y se reflejan en la agenda del estudiante.

**Tareas vinculadas:**
- **T-65:** Listar las tareas de un estudiante.
- **T-66:** Crear una tarea con nombre (también vinculada a HU-08).
- **T-69:** Elegir el tipo de tarea.
- **T-78:** Validar los campos obligatorios.
- **T-79:** Editar una tarea.
- **T-80:** Eliminar una tarea.

**HU-05 — Definir el horario de una tarea** | Iteración 1 · Prioridad alta · 2 puntos *Usuario: Tutor o familiar* Como tutor o familiar, quiero definir la hora de inicio y fin de una tarea, para que el estudiante sepa cuándo realizarla.
- El tutor o familiar puede indicar y guardar las horas de inicio y fin de una tarea.
- La agenda muestra la tarea en el intervalo guardado y actualiza el horario si se modifica la hora de inicio o fin.

**Tareas vinculadas:**
- **T-71:** Indicar la hora de inicio.
- **T-72:** Indicar la hora de fin.

**HU-06 — Añadir información accesible a una tarea** Iteración 1 · Prioridad alta · 2 puntos *Usuario: Tutor o familiar autorizado* Como tutor autorizado, quiero añadir a una tarea una descripción breve y asociar una imagen o pictograma de apoyo, para que el estudiante entienda qué actividad debe realizar.
- El tutor o familiar puede escribir una descripción breve y adjuntar a la tarea una fotografía propia o un pictograma seleccionado de ARASAAC.
- Al abrir la tarea en la tableta, el estudiante ve la descripción y la imagen o el pictograma asociados; si se adjunta audio o vídeo, debe ser un recurso ya disponible.

**Tareas vinculadas:**
- **T-68:** Añadir una descripción a la tarea.
- **T-70:** Asociar un pictograma a la tarea.

**HU-07 — Definir instrucciones y, opcionalmente, una ruta de tarea** | Iteración 1 · Prioridad alta · 3 puntos *Usuario: Tutor del centro o tutor personal autorizado* Como tutor autorizado, quiero describir los pasos de una tarea y, opcionalmente, su ruta (RF-20), para que el estudiante sepa qué hacer y en qué orden.
- El tutor autorizado puede definir y guardar instrucciones ordenadas para la tarea.
- La ruta con lugares o acciones secuenciales (RF-20) es opcional; cuando se incluye, el estudiante puede consultarla en pasos comprensibles y con apoyos accesibles disponibles.

**Tareas vinculadas:**
- **T-74:** Añadir un paso.
- **T-75:** Editar un paso.
- **T-76:** Eliminar un paso.
- **T-77:** Reordenar los pasos.
- **T-86:** Mostrar los pasos en el detalle de la tarea.

**HU-08 — Crear y asignar un encargo del centro** | Iteración 1 · Prioridad alta · 2 puntos *Usuario: Tutor del centro* Como tutor del centro, quiero crear un encargo y asignarlo a uno o varios estudiantes o a un aula para una fecha concreta, para organizar las tareas del centro (RF-16).
- El tutor del centro puede crear un encargo, asignarlo a uno o varios estudiantes o a un aula e indicar una fecha.
- El encargo aparece en la agenda de las personas asignadas en la fecha indicada.

**Tareas vinculadas:**
- **T-67:** Asignar la tarea a uno o varios estudiantes o a un aula.

**HU-09 — Iniciar sesión de forma accesible** | Iteración 1 · Prioridad alta · 3 puntos *Usuario: Estudiante* Como estudiante, quiero iniciar sesión mediante el método accesible configurado para mí, para entrar en mi agenda de forma autónoma.
- El estudiante puede acceder mediante el método de inicio de sesión configurado para su cuenta.
- Si los datos son válidos, se abre su agenda; si no lo son, el acceso se deniega y se muestra un aviso claro.

**Tareas vinculadas:**
- **T-19:** Mostrar la selección del estudiante.
- **T-20:** Mostrar el método de acceso configurado.
- **T-21:** Permitir el acceso con PIN.
- **T-22:** Permitir el acceso con secuencia de pictogramas.
- **T-23:** Permitir el acceso con contraseña.
- **T-31:** Configurar el método de acceso.
- **T-32:** Configurar el PIN o la secuencia de pictogramas.

**HU-10 — Consultar la agenda diaria y semanal** | Iteración 1 · Prioridad alta · 2 puntos *Usuario: Estudiante o tutor* Como estudiante o tutor, quiero consultar las actividades programadas por día o por semana, para conocer la secuencia temporal de la jornada.
- La vista diaria organiza las actividades por momentos del día, con pictogramas y texto legible (RF-22).
- La vista semanal permite consultar los siete días; el color pastel se acompaña de texto o etiquetas para no depender solo del color (RF-23).
- La agenda mantiene un orden temporal comprensible y comunica si no hay actividades programadas.

**Tareas vinculadas:**
- **T-81:** Obtener las tareas del estudiante para el día actual.
- **T-82:** Ordenar las tareas por hora.
- **T-83:** Crear la tarjeta de tarea (pictograma, nombre y hora).
- **T-84:** Mostrar la lista de tareas del día.
- **T-85:** Abrir el detalle de una tarea.
- **T-87:** Mostrar un aviso si no hay tareas.
- **T-88:** Actualizar la agenda.

**HU-11 — Anticipar la siguiente tarea («Ahora y después»)**Iteración 1 · Prioridad alta · 1 puntos *Usuario: Estudiante* Como estudiante, quiero ver únicamente la tarea actual y la siguiente, para anticipar el cambio de actividad con menos carga cognitiva (RF-24).
- El modo presenta de forma diferenciada «AHORA» y «DESPUÉS», con sus apoyos visuales.
- La vista se actualiza al completar o cambiar la actividad; si no existe una tarea siguiente, se indica claramente.

**Tareas vinculadas:**
- **T-95:** Distinguir la siguiente tarea y actualizarla al completar la actual.

**HU-12 — Registrar accesiblemente el inicio y fin de una tarea**Iteración 1 · Prioridad alta · 1 puntos *Usuario: Estudiante* Como estudiante, quiero indicar de forma accesible cuándo empiezo y termino una actividad, para registrar su ejecución y recibir refuerzo positivo al completarla (RF-26, RF-28).
- Los controles «Empezar» y «He terminado» registran las marcas de inicio y fin; una confirmación accesible evita cambios involuntarios.
- Al completar la actividad se muestra un refuerzo visual tranquilo y un refuerzo auditivo opcional, sin sonidos estridentes.

**Tareas vinculadas:**
- **T-96:** Confirmar y registrar el inicio o fin de una tarea.

**HU-15 — Personalizar las preferencias de accesibilidad** | Iteración 1 · Prioridad alta · 3 puntos *Usuario: Tutor, familiar o estudiante autorizado* Como tutor autorizado, quiero adaptar las preferencias visuales y de comunicación de la agenda, para ajustarla a las necesidades de cada estudiante.
- El tutor configura colores, tipografía, tamaño, posición y apoyos de comunicación; puede buscar pictogramas en ARASAAC y cargar fotografías o imágenes propias para perfiles y tareas.
- El estudiante solo modifica sus preferencias cuando está autorizado; los cambios guardados se aplican a su agenda.

**Tareas vinculadas:**
- **T-54:** Elegir el formato del contenido: pictogramas, imágenes reales o texto.
- **T-55:** Activar o desactivar el sonido.
- **T-56:** Activar o desactivar la voz.
- **T-57:** Activar o desactivar los botones grandes.
- **T-58:** Elegir los colores.
- **T-59:** Elegir la tipografía.
- **T-60:** Elegir el tamaño de letra.
- **T-61:** Elegir la posición de menús y botones.
- **T-62:** Guardar las preferencias en Firestore.
- **T-63:** Aplicar las preferencias visuales al tema.
- **T-64:** Aplicar botones grandes a la interfaz del estudiante.

**HU-16 — Gestionar aulas y asignar tutores** | Iteración 1 · Prioridad alta · 3 puntos *Usuario: Administrador del sistema* Como administrador, quiero crear aulas y asignarles estudiantes y un tutor responsable, para organizar los grupos del centro.
- El administrador puede crear un aula, asignarle estudiantes y designar un tutor responsable.
- Las asignaciones guardadas se muestran correctamente; la asignación de tutores familiares al perfil del estudiante se gestiona por separado.

**Tareas vinculadas:**
- **T-33:** Asignar un tutor a un estudiante.
- **T-34:** Desasignar un tutor de un estudiante.
- **T-35:** Indicar si el tutor es del centro o familiar.
- **T-36:** Ver los tutores asignados a un estudiante.
- **T-37:** Listar las aulas.
- **T-38:** Crear un aula.
- **T-39:** Editar un aula.
- **T-40:** Eliminar un aula.
- **T-41:** Añadir un estudiante a un aula.
- **T-42:** Quitar un estudiante de un aula.
- **T-43:** Asignar el tutor responsable de un aula.

**HU-17 — Limitar el acceso a estudiantes asignados** Iteración 1 · Prioridad alta · 2 puntos *Usuario: Tutor* Como tutor, quiero consultar y gestionar solo los estudiantes que tengo asignados, para proteger su información y atender a mi grupo.
- El tutor puede consultar y gestionar los perfiles de los estudiantes que tiene asignados.
- Si intenta acceder a un estudiante no asignado, el sistema deniega la operación.

**Tareas vinculadas:**
- **T-12:** Crear las reglas iniciales de seguridad.
- **T-44:** Mostrar al tutor solo sus estudiantes.
- **T-45:** Bloquear en Firestore el acceso a estudiantes no asignados.
- **T-47:** Mostrar un aviso de acceso denegado.

**HU-18 — Iniciar sesión como tutor o administrador**Iteración 1 · Prioridad alta · 2 puntos *Usuario: Tutor o administrador* Como tutor o administrador, quiero iniciar sesión con mis credenciales y recuperar la contraseña, para acceder a las funciones autorizadas.
- El tutor o administrador puede acceder con credenciales válidas y solicitar la recuperación de contraseña.
- Las credenciales inválidas no permiten el acceso y generan un mensaje claro.

**Tareas vinculadas:**
- **T-05:** Activar Authentication con email y contraseña.
- **T-13:** Mostrar el inicio de sesión de tutor y administrador.
- **T-14:** Iniciar sesión con email y contraseña.
- **T-15:** Mostrar un error si las credenciales son incorrectas.
- **T-16:** Recuperar la contraseña por email.
- **T-17:** Cerrar sesión.
- **T-18:** Redirigir tras el inicio según el rol.

**HU-19 — Configurar el perfil del estudiante** | Iteración 1 · Prioridad alta · 3 puntos *Usuario: Tutor autorizado* Como tutor autorizado, quiero mantener el perfil del estudiante, para adaptar las tareas y apoyos a sus necesidades y evolución.
- El tutor autorizado puede guardar y actualizar los datos del perfil, incluidos fotografía, intereses, necesidades y elementos de autorregulación.
- Los cambios quedan asociados al estudiante correcto, pueden reflejar su progreso y solo son visibles para perfiles autorizados.

**Tareas vinculadas:**
- **T-48:** Ver el perfil de un estudiante.
- **T-49:** Editar el nombre.
- **T-50:** Editar el lugar de residencia.
- **T-51:** Añadir o cambiar la fotografía del estudiante.
- **T-52:** Editar la información que le calma.
- **T-53:** Editar la información que necesita.

**Tareas de diseño (bocetos de interfaz):**
- **T-89 (HU-09 y HU-18):** Bocetar el acceso de tutor, administrador y estudiante.
- **T-90 (HU-01, HU-02 y HU-03):** Bocetar el listado y los formularios de cuentas.
- **T-91 (HU-16):** Bocetar la gestión de aulas, estudiantes y tutores.
- **T-92 (HU-15 y HU-19):** Bocetar el perfil del estudiante y sus preferencias de accesibilidad.
- **T-93 (HU-04 a HU-08):** Bocetar la creación y edición de tareas, incluidos horario, apoyos y pasos.
- **T-94 (HU-10 a HU-12):** Bocetar la agenda diaria/semanal, la siguiente tarea y el registro de inicio y fin.

**Tareas técnicas transversales de la iteración:**
- **T-01:** Generar las plataformas Android e iOS del proyecto Flutter.
- **T-02:** Actualizar las dependencias del `pubspec.yaml`.
- **T-03:** Crear el proyecto de Firebase.
- **T-04:** Añadir al equipo como miembros del proyecto de Firebase.
- **T-06:** Crear la base de datos Firestore en una región de la UE.
- **T-07:** Conectar la app con Firebase (`flutterfire configure`).
- **T-08:** Inicializar Firebase en `main.dart`.
- **T-09:** Crear las colecciones de Firestore según el modelo de datos.
- **T-11:** Cargar los datos de prueba.

**Tareas fuera del alcance comprometido de la iteración 1:**
- **T-28:** La eliminación de cuentas no aparece en las historias de la iteración 1; HU-13, asignada a la iteración 2, trata de desactivar cuentas.
- **T-73:** Elegir días de repetición corresponde a HU-14, asignada a la iteración 2.

### 2.4 Cronograma reprogramado y colchón de cierre

October | November

22 23 24 25 26 27 28 29 30 31 01 02 03 04 05 06 07 08 09 10 11

T-01 Generar las plataformas Android e iOS del proyecto Flutter T-02 Actualizar las dependencias del `pubspec.yaml` T-03 Crear el proyecto de Firebase

T-04 Añadir al equipo como miembros del proyecto de Firebase T-05 Activar Authentication con email y contraseña

T-06 Crear la base de datos Firestore en una región de la UE T-07 Conectar la app con Firebase (`flutterfire configure`) T-08 Inicializar Firebase en `main.dart`

T-09 Crear las colecciones de Firestore según el modelo de datos T-10 Crear el usuario administrador inicial T-11 Cargar los datos de prueba

T-12 Crear el archivo inicial de reglas de seguridad T-13 Pantalla de login de tutor y administrador T-14 Iniciar sesión con email y contraseña

T-15 Mostrar un error claro si las credenciales son incorrectas T-16 Recuperar la contraseña por email T-17 Cerrar sesión

T-18 Redirigir tras el login según el rol

T-19 Pantalla para que el estudiante elija su foto

T-20 Mostrar el método de acceso configurado para ese estudiante T-21 Login del estudiante con PIN

T-22 Login del estudiante con secuencia de pictogramas T-23 Login del estudiante con contraseña T-24 Listar las cuentas

T-25 Crear una cuenta de tutor

T-26 Crear una cuenta de estudiante T-27 Editar los datos de una cuenta T-29 Asignar un rol a una cuenta

T-30 Impedir crear una cuenta duplicada

T-31 Configurar el método de acceso del estudiante

T-32 Configurar el PIN o la secuencia de pictogramas del estudiante T-33 Asignar un tutor a un estudiante

T-34 Desasignar un tutor de un estudiante

T-35 Indicar si el tutor es del centro o familiar T-36 Ver los tutores asignados a un estudiante T-37 Listar las aulas T-38 Crear un aula T-39 Editar un aula T-40 Eliminar un aula

T-41 Añadir un estudiante a un aula T-42 Quitar un estudiante de un aula

T-43 Asignar el tutor responsable de un aula T-44 Mostrar al tutor solo sus estudiantes

T-45 Reglas de Firestore que bloquean el acceso a estudiantes no asignados T-46 Reglas de Firestore que limitan las funciones según el rol T-47 Mostrar un aviso de acceso denegado T-48 Ver el perfil de un estudiante T-49 Editar el nombre

T-50 Editar el lugar de residencia

T-51 Añadir o cambiar la fotografía del estudiante T-52 Editar “qué le calma” T-53 Editar “qué necesita”

T-54 Elegir el formato del contenido: pictogramas, imágenes reales o texto T-55 Activar o desactivar el sonido T-56 Activar o desactivar la voz

T-57 Activar o desactivar los botones grandes T-58 Elegir los colores T-59 Elegir la tipografía

T-60 Elegir el tamaño de letra

T-61 Elegir la posición de menús y botones T-62 Guardar las preferencias en Firestore

T-63 Aplicar las preferencias visuales al tema de la app

T-64 Aplicar los botones grandes en la interfaz del estudiante T-65 Listar las tareas de un estudiante T-66 Crear una tarea con nombre

T-67 Asignar la tarea a uno o varios estudiantes o a un aula T-68 Añadir una descripción a la tarea T-69 Elegir el tipo de tarea

T-70 Asociar un pictograma a la tarea T-71 Indicar la hora de inicio T-72 Indicar la hora de fin T-74 Añadir un paso T-75 Editar un paso T-76 Eliminar un paso T-77 Reordenar los pasos

T-78 Validar los campos obligatorios T-79 Editar una tarea T-80 Eliminar una tarea

T-81 Obtener las tareas del estudiante para el día actual T-82 Ordenar las tareas por hora

T-83 Crear la tarjeta de tarea (pictograma, nombre y hora) T-84 Mostrar la lista de tareas del día T-85 Abrir el detalle de una tarea T-86 Mostrar los pasos en el detalle

T-87 Mostrar un aviso si no hay tareas hoy T-88 Actualizar la agenda en tiempo real

T-89 Boceto del acceso de tutor, administrador y estudiante T-90 Boceto del listado y formularios de cuentas

T-91 Boceto de gestión de aulas, estudiantes y tutores T-92 Boceto del perfil y preferencias de accesibilidad T-93 Boceto de creación y edición de tareas

T-94 Boceto de la agenda diaria y detalle de tarea T-95 Distinguir y actualizar la siguiente tarea

T-96 Confirmar y registrar el inicio o fin de una tarea Pruebas, accesibilidad, correcciones y cierre **Entrega iteración 1**

Figura 1: Cronograma reprogramado: desarrollo hasta el 07/11 y colchón de cierre del 08/11 al 11/11

### 2.5 Planificación real y comparativa

La secuencia de cierre se reconstruye de forma aproximada, priorizando las dependencias necesarias para integrar las funcionalidades. Las fechas con asterisco son estimaciones y deben contrastarse con Jira; las fechas de los bocetos T-89–T-94 (05/11) sí están confirmadas.

| ID | Tarea | Fin previsto | Fin real | H. prev. | H. real estim. |
| --- | --- | --- | --- | --- | --- |
| T-01 | Generar las plataformas Android e iOS del proyecto Flutter | 29/10 | 24/10* | 0.98 | 1.47 |
| T-02 | Actualizar las dependencias del pubspec.yaml | 29/10 | 24/10* | 0.66 | 0.98 |
| T-03 | Crear el proyecto de Firebase | 29/10 | 24/10* | 0.66 | 0.98 |
| T-04 | Añadir al equipo como miembros del proyecto de Firebase | 29/10 | 25/10* | 0.33 | 0.49 |
| T-05 | Activar Authentication con email y contraseña | 29/10 | 25/10* | 0.33 | 0.49 |
| T-06 | Crear la base de datos Firestore en una región de la UE | 29/10 | 26/10* | 0.66 | 0.98 |
| T-07 | Conectar la app con Firebase (flutterfire configure) | 29/10 | 27/10* | 1.31 | 1.97 |
| T-08 | Inicializar Firebase en main.dart | 29/10 | 28/10* | 0.98 | 1.47 |
| T-89 | Boceto del acceso de tutor, administrador y estudiante | 29/10 | 05/11 | 1 | 0.5 |
| T-90 | Boceto del listado y formularios de cuentas | 29/10 | 05/11 | 1 | 0.5 |
| T-91 | Boceto de gestión de aulas, estudiantes y tutores | 29/10 | 05/11 | 1 | 0.5 |
| T-92 | Boceto del perfil y preferencias de accesibilidad | 29/10 | 05/11 | 1 | 0.5 |
| T-93 | Boceto de creación y edición de tareas | 29/10 | 05/11 | 1 | 0.5 |
| T-94 | Boceto de la agenda diaria y detalle de tarea | 29/10 | 05/11 | 1 | 0.5 |
| T-09 | Crear las colecciones de Firestore según el modelo de datos | 29/10 | 05/11* | 1.97 | 2.95 |
| T-13 | Pantalla de login de tutor y administrador | 02/11 | 05/11* | 2.29 | 1.15 |
| T-14 | Iniciar sesión con email y contraseña | 02/11 | 05/11* | 1.64 | 0.82 |
| T-15 | Mostrar un error claro si las credenciales son incorrectas | 02/11 | 05/11* | 0.66 | 0.33 |
| T-16 | Recuperar la contraseña por email | 02/11 | 05/11* | 0.98 | 0.49 |
| T-17 | Cerrar sesión | 02/11 | 05/11* | 0.66 | 0.33 |
| T-18 | Redirigir tras el login según el rol | 02/11 | 05/11* | 0.98 | 0.49 |
| T-10 | Crear el usuario administrador inicial | 29/10 | 06/11* | 0.98 | 1.47 |
| T-11 | Cargar los datos de prueba | 29/10 | 06/11* | 1.31 | 1.97 |
| T-12 | Crear el archivo inicial de reglas de seguridad | 29/10 | 06/11* | 1.64 | 2.46 |
| T-19 | Pantalla para que el estudiante elija su foto | 02/11 | 06/11* | 0.98 | 0.49 |
| T-20 | Mostrar el método de acceso configurado para ese estudiante | 02/11 | 06/11* | 0.66 | 0.33 |
| T-21 | Login del estudiante con PIN | 02/11 | 06/11* | 1.31 | 0.66 |
| T-22 | Login del estudiante con secuencia de pictogramas | 02/11 | 06/11* | 2.29 | 1.15 |
| T-23 | Login del estudiante con contraseña | 02/11 | 06/11* | 1.31 | 0.66 |
| T-24 | Listar las cuentas | 04/11 | 06/11* | 0.98 | 0.49 |
| T-25 | Crear una cuenta de tutor | 04/11 | 06/11* | 1.31 | 0.66 |
| T-26 | Crear una cuenta de estudiante | 04/11 | 06/11* | 2.29 | 1.15 |
| T-27 | Editar los datos de una cuenta | 04/11 | 06/11* | 0.98 | 0.49 |
| T-29 | Asignar un rol a una cuenta | 04/11 | 06/11* | 0.66 | 0.33 |
| T-30 | Impedir crear una cuenta duplicada | 04/11 | 06/11* | 0.98 | 0.49 |
| T-31 | Configurar el método de acceso del estudiante | 04/11 | 07/11* | 0.98 | 0.49 |
| T-32 | Configurar el PIN o la secuencia de pictogramas del estudiante | 04/11 | 07/11* | 1.64 | 0.82 |
| T-33 | Asignar un tutor a un estudiante | 04/11 | 07/11* | 0.98 | 0.49 |
| T-34 | Desasignar un tutor de un estudiante | 04/11 | 07/11* | 0.66 | 0.33 |
| T-35 | Indicar si el tutor es del centro o familiar | 04/11 | 07/11* | 0.66 | 0.33 |
| T-36 | Ver los tutores asignados a un estudiante | 04/11 | 07/11* | 0.66 | 0.33 |
| T-37 | Listar las aulas | 04/11 | 07/11* | 0.66 | 0.33 |
| T-38 | Crear un aula | 04/11 | 07/11* | 0.98 | 0.49 |
| T-39 | Editar un aula | 04/11 | 07/11* | 0.66 | 0.33 |
| T-40 | Eliminar un aula | 04/11 | 07/11* | 0.66 | 0.33 |
| T-41 | Añadir un estudiante a un aula | 04/11 | 07/11* | 0.98 | 0.49 |
| T-42 | Quitar un estudiante de un aula | 04/11 | 07/11* | 0.66 | 0.33 |
| T-43 | Asignar el tutor responsable de un aula | 04/11 | 07/11* | 0.98 | 0.49 |
| T-44 | Mostrar al tutor solo sus estudiantes | 04/11 | 08/11* | 1.31 | 0.66 |
| T-45 | Reglas de Firestore que bloquean el acceso a estudiantes no asignados | 04/11 | 08/11* | 2.29 | 1.15 |
| T-46 | Reglas de Firestore que limitan las funciones según el rol | 04/11 | 08/11* | 1.31 | 0.66 |
| T-47 | Mostrar un aviso de acceso denegado | 04/11 | 08/11* | 0.66 | 0.33 |
| T-48 | Ver el perfil de un estudiante | 04/11 | 08/11* | 0.98 | 0.49 |
| T-49 | Editar el nombre | 04/11 | 08/11* | 0.66 | 0.33 |
| T-50 | Editar el lugar de residencia | 04/11 | 08/11* | 0.66 | 0.33 |
| T-51 | Añadir o cambiar la fotografía del estudiante | 04/11 | 08/11* | 0.98 | 0.49 |
| T-52 | Editar “qué le calma” | 04/11 | 08/11* | 0.66 | 0.33 |
| T-53 | Editar “qué necesita” | 04/11 | 08/11* | 0.66 | 0.33 |
| T-54 | Elegir el formato del contenido: pictogramas, imágenes reales o texto | 04/11 | 09/11* | 0.98 | 0.49 |
| T-55 | Activar o desactivar el sonido | 04/11 | 09/11* | 0.66 | 0.33 |
| T-56 | Activar o desactivar la voz | 04/11 | 09/11* | 0.66 | 0.33 |
| T-57 | Activar o desactivar los botones grandes | 04/11 | 09/11* | 0.66 | 0.33 |
| T-58 | Elegir los colores | 04/11 | 09/11* | 0.66 | 0.33 |
| T-59 | Elegir la tipografía | 04/11 | 09/11* | 0.66 | 0.33 |
| T-60 | Elegir el tamaño de letra | 04/11 | 09/11* | 0.66 | 0.33 |
| T-61 | Elegir la posición de menús y botones | 04/11 | 09/11* | 0.98 | 0.49 |
| T-62 | Guardar las preferencias en Firestore | 04/11 | 09/11* | 1.64 | 0.82 |
| T-63 | Aplicar las preferencias visuales al tema de la app | 04/11 | 09/11* | 1.64 | 0.82 |
| T-64 | Aplicar los botones grandes en la interfaz del estudiante | 04/11 | 09/11* | 0.98 | 0.49 |
| T-65 | Listar las tareas de un estudiante | 07/11 | 09/11* | 0.98 | 0.49 |
| T-66 | Crear una tarea con nombre | 07/11 | 09/11* | 1.64 | 0.82 |
| T-67 | Asignar la tarea a uno o varios estudiantes o a un aula | 07/11 | 09/11* | 1.64 | 0.82 |
| T-68 | Añadir una descripción a la tarea | 07/11 | 09/11* | 0.66 | 0.33 |
| T-69 | Elegir el tipo de tarea | 07/11 | 09/11* | 0.66 | 0.33 |
| T-70 | Asociar un pictograma a la tarea | 07/11 | 09/11* | 0.98 | 0.49 |
| T-71 | Indicar la hora de inicio | 07/11 | 09/11* | 0.66 | 0.33 |
| T-72 | Indicar la hora de fin | 07/11 | 09/11* | 0.66 | 0.33 |
| T-74 | Añadir un paso | 07/11 | 10/11* | 0.98 | 0.49 |
| T-75 | Editar un paso | 07/11 | 10/11* | 0.66 | 0.33 |
| T-76 | Eliminar un paso | 07/11 | 10/11* | 0.66 | 0.33 |
| T-77 | Reordenar los pasos | 07/11 | 10/11* | 0.98 | 0.49 |
| T-78 | Validar los campos obligatorios | 07/11 | 10/11* | 0.98 | 0.49 |
| T-79 | Editar una tarea | 07/11 | 10/11* | 1.64 | 0.82 |
| T-80 | Eliminar una tarea | 07/11 | 10/11* | 0.98 | 0.49 |
| T-81 | Obtener las tareas del estudiante para el día actual | 07/11 | 10/11* | 1.31 | 0.66 |
| T-82 | Ordenar las tareas por hora | 07/11 | 10/11* | 0.66 | 0.33 |
| T-83 | Crear la tarjeta de tarea (pictograma, nombre y hora) | 07/11 | 10/11* | 1.31 | 0.66 |
| T-84 | Mostrar la lista de tareas del día | 07/11 | 10/11* | 1.31 | 0.66 |
| T-85 | Abrir el detalle de una tarea | 07/11 | 10/11* | 0.98 | 0.49 |
| T-86 | Mostrar los pasos en el detalle | 07/11 | 10/11* | 0.98 | 0.49 |
| T-87 | Mostrar un aviso si no hay tareas hoy | 07/11 | 10/11* | 0.66 | 0.33 |
| T-88 | Actualizar la agenda en tiempo real | 07/11 | 10/11* | 1.64 | 0.82 |
| T-95 | Distinguir y actualizar la siguiente tarea | 07/11 | 10/11* | 1.31 | 0.66 |
| T-96 | Confirmar y registrar el inicio o fin de una tarea | 07/11 | 10/11* Total estimado | 1.31 96.51 | 0.66 60.10 |

**Comparativa:** los bocetos T-89–T-94 se planificaron para el 29/10 y quedaron terminados el 05/11 tras una semana de reprogramación interna, sin afectar la fecha de entrega; para cada uno se estima una hora prevista y media hora real. A partir del 05/11, la secuencia aproximada prioriza el acceso y las cuentas, continúa con aulas, permisos, perfiles y preferencias, y termina con tareas, agenda y registro de actividad el 10/11, dejando el 11/11 para la revisión funcional. Las fechas con asterisco son una reconstrucción orientativa, no un registro contrastado de Jira. La estimación de esfuerzo por tareas se ha recalibrado a 96.51 horas-persona previstas y 60.10 horas-persona reales estimadas, coherente con una dedicación global aproximada de 60 horas-persona que se resume en el registro de horas. HU-13 y HU-14 quedan fuera del alcance

de la iteración 1 y se mantienen previstas para la iteración 2.

## 3 Análisis y diseño (iteración 1)

### 3.1 Arquitectura del sistema

AVA se ejecuta en tabletas Android e iOS y se desarrolla con Flutter. La capa cliente presenta las vistas de administración, tutoría y alumnado junto con controles accesibles. La autenticación y persistencia se apoyan en Firebase: Firebase Authentication gestiona identidades; Cloud Firestore almacena los datos documentales; Cloud Storage se reserva para recursos multimedia. La configuración comunicada por el equipo corresponde al proyecto `proyecto-ava-54b58`, con Firestore en una región de la Unión Europea. Los pictogramas se obtienen de ARASAAC conforme a sus condiciones de uso.

Figura 2: Arquitectura lógica de AVA

### 3.2 Identidad y autenticación

Las cuentas de administración y tutoría usan Firebase Authentication con correo y contraseña. El alumnado accede mediante una identidad interna de Firebase Authentication asociada a su identificador de estudiante; la interfaz puede ofrecer PIN, secuencia pictográfica o contraseña. Las credenciales y sus secretos se gestionan mediante Authentication y no se guardan en texto claro ni como campos de Firestore.

Al iniciar AVA sin una identidad de usuario, `prepararTableta()` abre una sesión anónima de Firebase Authentication. Esta sesión permite consultar solo los datos mínimos de selección de aula y estudiante necesarios para presentar la pantalla inicial. Tras elegir estudiante, la sesión se sustituye por su identidad autenticada. Las reglas distinguen esa identidad comprobando si existe el documento de estudiante cuyo identificador coincide con el UID autenticado. La colección de selección no debe contener información sensible; el acceso a la ficha completa queda sujeto a reglas de autorización.

### 3.3 Modelo de datos y esquema Firestore v2

El modelo conceptual distingue las entidades **USUARIO**, **AULA**, **ESTUDIANTE**, **TAREA**, **PASO** y **REGISTRO**. En el modelo físico documental, los apoyos y preferencias se embeben en el documento del estudiante, mientras que los pasos y registros se guardan en subcolecciones.

No existe una colección independiente `perfil` ni una entidad física `Asignación`.

| Ruta documental | Campos principales | Uso y reglas |
| --- | --- | --- |
| usuarios/{uid} | nombre, email, rol (admin o tutor), tipoTutor (centro, familiar o nulo), creadoEn (timestamp) | Cuenta de gestión; UID de |
| aulas/{aulaId} | nombre, color pastel, pictograma, tutorResponsable (UID), creadoEn (timestamp) | Authentication. Aula y tutor responsable |
| acceso/{estudianteId} | nombre, usuario, aulaId, fotoUrl, metodoLogin | principal. Datos mínimos para seleccionar estudiante antes del |
| estudiantes/ {estudianteId} | nombre, usuario, aulaId, lugarResidencia, fotoUrl, tutores (UIDs), intereses, queLeCalma, queNecesita, observaciones, puedeCambiarPreferencias, puedeGestionarTareas, | acceso individual. Ficha protegida; preferencias en mapas embebidos. |
| estudiantes/ {estudianteId}/ registros/ {registroId} | color, preferencias (comunicacion, visual, ava) tareaId, fecha (yyyy-MM-dd), inicio (timestamp), fin (timestamp o nulo) | Historial de inicio y finalización (HU-12). |
| tareas/{tareaId} | nombre, descripcion, pictogramaUrl; tipo (colegio/personal), categoria (escolar, personal, ocio, casa, encargoCentro); horaInicio y horaFin (HH:mm); diasSemana (1–7) o fecha | Tareas personales, escolares y encargos (HU-04–HU-08). |
| tareas/ {tareaId}/ pasos/ {pasoId} | (yyyy-MM-dd); creadaPor, estudiantes (UIDs), aulaId (opcional) orden (entero), texto, imagenUrl opcional | Pasos consultados por orden (HU-07). |

**Relaciones conceptuales y cardinalidades**

M:N, tutores asignados

1:N, responsable | 1:N | 1:N

**USUARIO (tutor)** | **AULA** | **ESTUDIANTE** | **REGISTRO**

M:N, agenda

**TAREA** | **PASO** 1:N

Figura 3: Modelo entidad-relación lógico. La cardinalidad física se implementa con documentos, campos y subcolecciones.

Un tutor puede ser responsable de cero o varias aulas y cada aula tiene un único tutor responsable principal (USUARIO 1:N AULA). La relación entre tutores y estudiantes es M:N: un estudiante puede tener varios tutores del centro o familiares, y cada tutor puede estar vinculado a varios estudiantes. Un aula agrupa estudiantes y cada estudiante pertenece a un aula (AULA 1:N ESTUDIANTE). Cada estudiante genera varios registros de actividad (ESTUDIANTE 1:N REGISTRO). Una tarea puede desglosarse en cero o varios pasos ordenados (TAREA 1:N PASO), y una tarea puede asignarse a varios estudiantes mientras cada estudiante tiene varias tareas (TAREA M:N ESTUDIANTE).

En una base relacional, la última relación requeriría una entidad asociativa `Asignación`. En Firestore se elimina deliberadamente esa tabla y se almacena el array `estudiantes` en cada tarea. Para tareas asignadas individualmente, el filtro `arrayContains` permite recuperar las tareas asociadas al UID del alumno. En encargos de aula (HU-08), `aulaId` identifica el grupo destinatario; la consulta de agenda debe combinar los encargos del aula con las asignaciones individuales. Así, un alumno que se incorpora posteriormente al aula puede recibir esos encargos sin crear una asignación individual por cada tarea.

Las reglas de Firestore deben validar identidad, rol y vínculo con el alumno solicitado. La sesión anónima solo habilita las lecturas mínimas de selección; no concede acceso a perfiles completos, tareas privadas ni registros. Se aplica el principio de mínimo privilegio y se usan datos ficticios en pruebas.

### 3.4 Análisis funcional y casos de uso

**Actores**
- **Estudiante:** alumno del programa PTVAL que consulta su agenda e interactúa con los controles adaptados.
- **Tutor del centro:** docente responsable de un aula y de la planificación curricular.
- **Tutor familiar:** padre, madre o tutor legal que coordina actividades domésticas, consulta tareas del hogar y configura apoyos accesibles acordados.
- **Administrador:** perfil con permisos globales para gestionar cuentas, aulas y asignaciones.

**Casos de uso de agenda y ejecución**

**CU-10: Consultar agenda diaria y semanal** Actores: estudiante y tutor. Presenta las actividades por bloques temporales en la vista diaria y permite recorrer los siete días en la vista semanal.

**CU-11: Consultar la siguiente tarea («Ahora y después»)** Actor: estudiante. Muestra la actividad actual y la inmediatamente posterior con apoyos visuales de anticipación, evitando sobrecargar la pantalla.

**CU-12: Registrar inicio y fin de actividad** Actor: estudiante. Los controles accesibles registran el inicio y el fin en la subcolección de registros y presentan el refuerzo positivo definido para la finalización.

**CU-13: Asignar horario o encargo** Actor: tutor del centro. Crea horarios o encargos rotativos y los asigna a uno o varios estudiantes o a un aula completa.

El administrador gestiona cuentas, aulas y asignaciones de tutoría. El tutor del centro y el tutor familiar acceden solo al alumnado autorizado y gestionan las actividades permitidas por su perfil. El estudiante accede mediante el método adaptado configurado y consulta su agenda.

### 3.5 Bocetos de la interfaz

Los siguientes bocetos muestran los flujos principales de acceso, navegación y consulta de la agenda del estudiante, así como la selección de aula y alumno y la visualización de las tareas.

Selección de aula | Selección de estudiante

Figura 4: Bocetos de selección de aula y estudiante

Inicio de sesión de tutor o administrador | Inicio de sesión del estudiante

Figura 5: Bocetos de inicio de sesión

Configuración de una secuencia pictográfica | Acceso mediante pictogramas

Figura 6: Bocetos de acceso adaptado mediante pictogramas

Menú principal del estudiante | Controles de navegación de la agenda

Figura 7: Bocetos de navegación del estudiante y su agenda

Detalle de una tarea | Lista de tareas del día

Figura 8: Bocetos de consulta de tareas y agenda diaria

## 4 Implementación

### 4.1 Identidades, persistencia y seguridad

La implementación se apoya en Firebase Authentication y Cloud Firestore v2. El profesorado y la administración usan cuentas estándar de correo y contraseña; el alumnado dispone de identidades internas de Authentication para no exigir una dirección de correo real. La aplicación permite el acceso del alumnado mediante PIN, secuencia pictográfica o contraseña, sin persistir el secreto ni la contraseña en Firestore.

Al arrancar sin una persona identificada, `prepararTableta()` inicia una sesión anónima de Firebase Authentication para cargar los datos mínimos de selección de aula y alumno. Las reglas distinguen a un estudiante autenticado por la existencia de su documento en `estudiantes` bajo el UID de la sesión. La sesión anónima no debe habilitar lecturas de fichas completas, registros ni tareas privadas.

### 4.2 Trazabilidad de historias, requisitos y componentes

La siguiente matriz usa la numeración oficial del equipo. La columna «HU (MDA0)» conserva la clave original previa al desdoblamiento de la historia de cuentas. Los RF mantienen la identificación adoptada para esta iteración; los módulos indicados son los componentes de referencia asociados al incremento.

| HU (equipo) | Historia de usuario | HU (MDA0) | RF (DGP0) | Módulo / componente en código |
| --- | --- | --- | --- | --- |
| HU-01 | Crear cuentas del centro y familias | HU-01 | RF-01, RF-02 | features/autenticacion/ (RepositorioCuentas) |
| HU-02 | Editar cuentas de usuarios | HU-01 | RF-01 | features/autenticacion/ (RepositorioCuentas) |
| HU-03 | Roles de acceso (admin, tutor, familiar) | HU-02 | RF-01, RF-02, RF-06 | core/servicios/autenticacion.dart, Permisos |
| HU-04 | Gestión de tareas personales del alumno | HU-03 | RF-15, RF-18 | features/tareas/ (pantalla_nueva_tarea_estudiante) |
| HU-05 | Horario y duración de la actividad | HU-04 | RF-15, RF-17 | features/tareas/ (SelectorHorario, validación) |
| HU-06 | Información accesible (pictogramas y fotos) | HU-05 | RF-13, RF-19 | core/widgets/pictograma.dart, ARASAAC |
| HU-07 | Instrucciones paso a paso de la tarea | HU-06 | RF-15, RF-20, RF-21 | features/tareas/ (EditorPasos, pasos de tarea) |
| HU-08 | Encargos del centro para alumnos/aulas | HU-07 | RF-15, RF-16 | features/tareas/ (pantalla_encargos.dart) |
| HU-09 | Inicio de sesión accesible del estudiante | HU-08 | RF-03 | features/autenticacion/ (PIN, pictos, clave) |
| HU-10 | Consulta de agenda diaria o semanal | HU-09 | RF-22, RF-23, RF-24 | features/agenda/ (vistas Hoy y Semana) |
| HU-11 | Anticipación («Ahora y después») | HU-10 | RF-22, RF-24 | features/agenda/ (CalculosAgenda, Ahora/Después) |
| HU-12 | Registro accesible de inicio y fin con refuerzo | HU-11 | RF-26, RF-28 | features/tareas/ (marcado en registros/) |
| HU-15 | Configuración de preferencias de accesibilidad | HU-14 | RF-08, RF-09, RF-12 | features/perfil/ (AjustesInterfaz, preferencias.ava) |
| HU-16 | Administración de aulas y asignación de tutores | HU-15 | RF-04, RF-05 | features/aulas/ (RepositorioAulas) |
| HU-17 | Restricción de visibilidad a alumnos asignados | HU-16 | RF-06 | core/servicios/base_datos.dart, firestore.rules |
| HU-18 | Inicio de sesión y recuperación para profesorado | HU-17 | RF-02 | features/autenticacion/ (Firebase Authentication) |
| HU-19 | Ficha y perfil integral del estudiante | HU-18 | RF-07, RF-10, RF-11 | features/perfil/ (estudiantes, calma y apoyos) |

### 4.3 Requisitos funcionales de agenda en la implementación

La matriz funcional de agenda conserva los identificadores RF y explicita su alcance en el incremento:

| Requisito | Definición funcional | HU |
| --- | --- | --- |
| RF-22 | Agenda diaria visual, organizada por momentos del día con pictogramas y texto legible. | HU-10 |
| RF-23 | Consulta semanal de siete días con colores pastel y etiquetas identificables. | HU-10 |
| RF-24 | Modo de anticipación «Ahora y después»: tarea actual y tarea siguiente, sin información secundaria. | HU-10, HU-11 |
| RF-26 | Confirmación accesible del inicio y finalización de una tarea. | HU-12 |
| RF-28 | Refuerzo visual tranquilo al completar la tarea y audio opcional. | HU-12 |

RF-24 se usa aquí para el modo «Ahora y después» conforme a la definición operativa indicada en la sección de requisitos. Su discrepancia con la redacción original de la línea base queda pendiente de aprobación mediante el control de cambios.

### 4.4 Estructura y componentes

La organización funcional separa autenticación, aulas, tareas, agenda y perfil. Los repositorios encapsulan la lectura y escritura de Firestore; los servicios aplican las reglas de negocio y permisos; las pantallas y widgets presentan las acciones adaptadas a cada rol. Las preferencias se mantienen dentro del documento del estudiante, los pasos en la subcolección de tareas y las marcas temporales en la subcolección de registros.

El código fuente de la aplicación está disponible en el repositorio de GitHub: `https://github.` `com/Leonin04/AVA`.

### 4.5 Capturas de la aplicación

Las capturas siguientes ilustran las pantallas y flujos de la aplicación incluidos en el incremento. Se presentan como evidencia visual complementaria; la aceptación de cada historia depende también de sus criterios y pruebas.

**Acceso del profesorado** | **Acceso del estudiante con pictogramas**

**Acceso del estudiante mediante PIN** | **Selección de aula**

**Selección del estudiante en el aula** | **Panel de administración**

**Formulario de creación de cuenta** | **Inicio del perfil de estudiante**

**Inicio del perfil con preferencias visuales** | **Preferencias de accesibilidad**

**Opciones de consulta de agenda** | **Agenda diaria**

**Agenda semanal** | **Vista «Ahora y después»**

**Selección del tipo de tarea** | **Configuración de horario y día**

**Detalle e instrucciones de una tarea** El estado de cada HU y de sus criterios de aceptación debe registrarse en esta memoria al cierre de la iteración. La existencia de un componente no implica por sí sola que la historia esté aceptada: se requiere integración, revisión y comprobación de los criterios.

## 5 Verificación y pruebas

La calidad se comprueba a partir de los criterios de aceptación y de las características de accesibilidad de cada historia. Según los resultados de integración comunicados por el equipo, se ejecutaron con éxito **91 pruebas automáticas** mediante `flutter test`. El conjunto se distribuye entre pruebas unitarias, de lógica de negocio, de integración y de widgets accesibles. La memoria registra el resultado informado por el equipo; el código y el registro de ejecución no están incluidos en este entorno de edición, por lo que aquí no se reproduce una ejecución independiente.

Figura 9: Ejecución de `flutter test`: 91 pruebas superadas.

Las pruebas automáticas incluyen la comprobación de que ninguna pantalla del estudiante requiere desplazamiento vertical u horizontal para acceder a sus controles en los tamaños de tableta contemplados. La interfaz se dispone con cuadrículas autoadaptables mediante `CuadriculaAjustada`. Esta verificación debe repetirse en las resoluciones y orientaciones soportadas y no sustituye las pruebas con usuarios ni la inspección manual de accesibilidad.

### 5.1 Cobertura de accesibilidad y pruebas por historia

La siguiente matriz relaciona las historias, la funcionalidad y los ficheros de prueba reportados. Las referencias WCAG, COGA y UNE identifican criterios o principios considerados en el diseño y la verificación; su presencia en esta tabla no constituye por sí sola una declaración de conformidad o certificación.

| Historia de usuario | Funcionalidad verificada en la interfaz | Archivo de prueba automatizada (test/) | Pautas / criterios considerados |
| --- | --- | --- | --- |
| HU-01 Crear cuentas | Panel, cuentas, formulario de nueva cuenta | gestion_test.dart | WCAG 2.4.7, foco visible; COGA, campos claros |
| HU-02 Editar cuentas | Panel, cuentas, modificación de datos | gestion_test.dart | WCAG 3.3.2, etiquetas claras; prevención de errores |
| HU-03 Roles de acceso | Control de permisos por rol en navegación | gestion_test.dart; widget_test.dart | Seguridad por rol y control de acceso |
| HU-04 Tareas personales | Ficha del alumno (tutor) y asistente (alumno) | tareas_test.dart | COGA: una pregunta por paso (qué, cuándo y confirmar) |
| HU-05 Horario de tarea | Validación de hora final posterior a la inicial | tareas_test.dart | WCAG 3.3.1, avisos de error comprensibles y no punitivos |
| HU-06 Información accesible | Selector de pictogramas ARASAAC y fotografías | tareas_test.dart | RNF-04, RNF-12; licencia CC BY-NC-SA y atribución de ARASAAC |
| HU-07 Instrucciones paso a paso | Secuencia reordenable sin depender de arrastrar | tareas_test.dart | WCAG 2.5.7, alternativa a movimientos de arrastre |
| HU-08 Encargos del centro | Encargos asignados a un aula o a varios alumnos | tareas_test.dart | RNF-01, gestión colectiva eficiente |
| HU-09 Inicio de sesión accesible | Teclado adaptado de pictogramas, PIN o contraseña | login_estudiante_ controlador_test.dart; widget_test.dart | WCAG 2.5.8; objetivo táctil del proyecto de al menos 64 px, sin teclado QWERTY obligatorio |
| HU-10 Agenda diaria y semanal | Pantallas Hoy y Semana con los siete días | calculos_agenda_test.dart; widget_test.dart | WCAG 1.4.1; color acompañado por pictograma y texto |
| HU-11 Siguiente tarea | Vista «Ahora y después» | calculos_agenda_test.dart | COGA, reducción de carga cognitiva para alumnado TEA |
| HU-12 Inicio y fin de tarea | Botones «Empezar» y «He terminado», con refuerzo | tareas_test.dart | RNF-11, refuerzo positivo tranquilo y no estridente |
| HU-15 Preferencias de accesibilidad | Ajustes de letra, contraste, modo oscuro, voz y menús | perfil_test.dart; widget_test.dart | WCAG AA/AAA como objetivos de contraste; Atkinson Hyperlegible |
| HU-16 Aulas y tutores | Administración de clases escolares y docentes | perfil_test.dart | RF-04, RF-05; asignaciones de tutoría |
| HU-17 Alumnos asignados | Restricción de visibilidad por tutor | perfil_test.dart; tareas_test.dart; widget_test.dart | Privacidad y protección de datos de menores |
| HU-18 Acceso de tutores y recuperación | Inicio con correo/contraseña y recuperación | gestion_test.dart; widget_test.dart | WCAG 2.4.7, foco; seguridad de Firebase Authentication |
| HU-19 Perfil integral del alumno | Ficha de intereses, apoyos y elementos de calma | perfil_test.dart | DCU, diseño centrado en las personas y perfiles persona |

El objetivo táctil de 64 px es un umbral interno de diseño del equipo, no una medida que se atribuya literalmente a WCAG 2.5.8. Del mismo modo, las referencias a contraste AA/AAA expresan objetivos que deben verificarse con mediciones sobre los colores y estados reales de la interfaz. La validación final incluye revisión manual con TalkBack y pruebas en tabletas físicas.

### 5.2 Pruebas de aceptación funcional

Las pruebas funcionales complementan la suite automatizada y recorren la creación y edición de cuentas, los permisos por rol, la asignación de tutores, las aulas, los perfiles, las preferencias, las tareas y la agenda, utilizando exclusivamente datos ficticios.

Además de las pruebas automatizadas, el equipo realizó un uso simulado de la aplicación, reproduciendo tareas habituales de los usuarios finales y recorriendo sus principales flujos. Durante estas sesiones se detectaron errores funcionales y defectos visuales, que se corrigieron durante la iteración. No se dispone de capturas ni de un registro individual de las incidencias, por lo que la validación manual se describe de forma cualitativa.

## 6 Informe de seguimiento

### 6.1 Retrasos

No se produjeron retrasos que comprometieran la fecha de entrega de la iteración, prevista para el 11/11/2026. El equipo reorganizó el orden de algunas tareas según sus dependencias y mantuvo la fecha de cierre. La revisión funcional y la integración final se realizaron en el tramo de cierre previsto.

### 6.2 Cambios en la asignación de recursos

A medida que los diseños quedaron cerrados y se acercó la fecha de entrega, los seis integrantes colaboraron también en tareas de implementación, integración y pruebas, además de sus responsabilidades iniciales. Este apoyo cruzado permitió repartir la carga, evitar que la implementación dependiera de pocas personas y llegar a tiempo a la entrega de la iteración.

### 6.3 Plan de mitigación de riesgos

| Riesgo | Prob. | Impacto | Medida |
| --- | --- | --- | --- |
| Poca experiencia del equipo con Flutter y Firebase | Alta | Medio | Tutoriales la primera semana y programar en parejas las partes más complicadas |
| Coincidencia con entregas de otras asignaturas | Alta | Medio | Dejar dos días de margen al final de la iteración |
| Cambios en los requisitos tras hablar con el cliente | Media | Alto | Aplicar el plan de gestión de cambios del manual |
| Carga de implementación concentrada en pocas personas | Media | Alto | Reasignar apoyo desde otros bloques cuando el diseño esté terminado |
| Caídas o límites de la API de ARASAAC | Baja | Medio | Guardar en caché los pictogramas ya usados |
| Datos personales de menores | Media | Alto | Firestore en región UE, reglas de seguridad por rol y guardar solo los datos necesarios |

Durante la iteración, la carga de implementación concentrada en pocas personas se abordó reasignando apoyo desde otros bloques: los seis integrantes colaboraron en la implementación. Esta medida permitió mantener la fecha de entrega y realizar la revisión funcional del incremento en la sesión de cierre.

### 6.4 Evidencia del tablero al cierre

Las siguientes capturas muestran el estado final del tablero Jira al cierre de la iteración 1 y complementan el resumen de seguimiento.

Figura 10: Tablero Jira al cierre de la iteración 1: vista 1 de 3.

Figura 11: Tablero Jira al cierre de la iteración 1: vista 2 de 3.

Figura 12: Tablero Jira al cierre de la iteración 1: vista 3 de 3.

## 7 Dedicación estimada por miembro

Se contabilizan tres sesiones de clase de 2 horas (6 horas por asistente). Manuel no asistió a la sesión del 29/10, según el acta correspondiente, por lo que suma 4 horas de clase. Los valores fuera de clase son aproximados y no sustituyen el desglose por actividad y fecha.

| Miembro | Clase | Fuera | Total |
| --- | --- | --- | --- |
| David Bacas Posadas Adam Ben Chacha Paula Cobos González Manuel José Fernández Poyatos Alberto David Gómez Gijón Daniel Viloria Prieto Total | 6 6 6 4 6 6 34 | 4 4 5 4 4 5 26 | 10 10 11 8 10 11 60 |

## 8 Actas de reuniones

### 8.1 Acta 07 – Inicio de la iteración 1

| Fecha y hora Lugar o modalidad Asistentes Ausentes Modera / redacta | 22/10/2026, 8:30 – 10:30 Presencial, sesión de prácticas David, Adam, Paula, Manu, Alberto y Daniel Ninguno Manu / Alberto |
| --- | --- |

**Orden del día**
1. Cierre de la primera entrega.
2. Rotación de roles y funciones técnicas de la iteración 1.
3. Requisitos que entran en la iteración.
4. Entregables, calendario y herramientas.

**Desarrollo**

Comentamos cómo había ido la primera entrega y repasamos lo que pide la iteración 1. Recordamos que cada miembro debe asumir uno de los tres bloques técnicos (especificación y diseño, implementación y pruebas, y planificación, gestión y documentación), y que Paula y Adam mantienen su responsabilidad transversal de accesibilidad y calidad. Seleccionamos los requisitos imprescindibles básicos y repasamos la lista de entregables. Organizamos la iteración en tres semanas: la primera para preparar la infraestructura y el diseño, la segunda para el inicio de sesión, las cuentas, las aulas y los perfiles, y la tercera para las tareas, la agenda del día, las pruebas y la documentación. Algunas decisiones quedaron pendientes para cerrarlas por el grupo de WhatsApp o en la siguiente sesión.

**Nota de trazabilidad incorporada al consolidar la memoria**

La identificación histórica de los requisitos acordada en esta sesión se conserva. Para vincularla con el Product Backlog de la iteración, la memoria usa la numeración oficial del equipo: la historia inicial de cuentas se separó en HU-01 (crear) y HU-02 (editar), y las historias posteriores se desplazaron una posición. HU-13 (desactivar cuentas) y HU-14 (repetición semanal avanzada) se reservan para la iteración 2. Esta aclaración no reinterpreta como decisión de esta reunión una numeración consolidada posteriormente.

**Acuerdos y decisiones**
- Requisitos de la iteración 1: RF-01 a RF-09, RF-15 y RF-22.
- Calendario por semanas y lista de entregables según el plan de trabajo de la iteración.
- Código en GitHub con las ramas `main` y `develop`.
- Pendiente de decidir: quién asume cada bloque técnico, qué herramienta usamos para el tablero (Jira, Trello o GitHub Projects), quién crea el repositorio y el proyecto de Firebase, quién monta y sube el documento final y si seguimos con la plantilla de LATEX de la primera entrega.

**Tareas asignadas**

| Tarea | Responsable | Fecha límite |
| --- | --- | --- |
| Cerrar las decisiones pendientes | Todo el equipo | 29/10/2026 |
| Planificación inicial y diagrama de Gantt | David | 27/10/2026 |
| Crear el repositorio, el tablero de tareas y el proyecto de Firebase | Adam | 24/10/2026 |
| Arquitectura, modelo de datos y primeros bocetos | Manu y Alberto | 28/10/2026 |

**Próxima reunión:** 29/10/2026, 8:30, sesión de prácticas.

**Conformidad:** los asistentes dan su conformidad a esta acta.

### 8.2 Acta 08 – Revisión del diseño y comienzo de la implementación

| Fecha y hora Lugar o modalidad Asistentes Ausentes Modera / redacta | 29/10/2026, 8:30 – 10:30 Presencial, sesión de prácticas Alberto, David, Daniel, Paula y Adam Manu (por enfermedad) David / Alberto |
| --- | --- |

**Orden del día**
1. Puesta en común de los primeros bocetos de la aplicación.
2. Organización del tablero de Jira y asignación de tareas.
3. Revisión de la planificación y de los próximos pasos de diseño.

**Desarrollo**

Debido a la ausencia de Manu por enfermedad, David asumió la moderación de la reunión. El equipo revisó los primeros bocetos de la aplicación y puso en común las propuestas de navegación y organización de las pantallas, con especial atención a que la agenda resultara clara y accesible para el alumnado. Mientras Alberto y Daniel organizaron en Jira las tareas previstas y las asignaron a los distintos miembros, el resto del equipo avanzó en las ideas y el diseño de los bocetos. Al final se revisó el reparto para que cada persona tuviera tareas concretas antes de la siguiente sesión.

**Acuerdos y decisiones**
- Se utilizará Jira como tablero común para consultar el estado y la persona responsable de cada tarea.
- Los bocetos se tomarán como base para preparar los diseños de las pantallas en Figma, manteniendo una estructura visual coherente.
- Se revisarán las tareas asignadas en la próxima reunión y se anotarán en el tablero los bloqueos o cambios necesarios.

**Tareas asignadas**

| Tarea | Responsable | Fecha límite |
| --- | --- | --- |
| Organizar las tareas en Jira y asignarlas al equipo | Alberto y Daniel | 05/11/2026 |
| Proponer y diseñar los primeros bocetos de la aplicación | David, Adam y Paula | 05/11/2026 |

**Próxima reunión:** 05/11/2026, 8:30, sesión de prácticas.

**Conformidad:** los asistentes dan su conformidad a esta acta.

### 8.3 Acta 09 – Seguimiento de la implementación

| Fecha y hora Lugar o modalidad Asistentes Ausentes Modera / redacta | 05/11/2026, 8:30 – 10:30 Presencial, sesión de prácticas Alberto, David, Daniel, Paula, Adam y Manu Ninguno Manu / Alberto |
| --- | --- |

**Orden del día**
1. Revisión y cierre de los diseños de la aplicación elaborados en Figma.
2. Inicio de la implementación de la base de datos y sus conexiones.
3. Reparto de tareas y planificación del trabajo hasta la siguiente sesión.

**Desarrollo**

En esta sesión asistió todo el equipo y Manu recuperó el rol de moderador. Se revisaron y dieron por terminados los diseños de las pantallas en Figma el 05/11, procurando mantener una navegación sencilla y consistente. En paralelo, se inició el trabajo de implementación de la base de datos y de las primeras conexiones necesarias para que la aplicación pueda guardar y consultar la información. El equipo repasó cómo coordinar ese trabajo con los diseños ya cerrados.

**Acuerdos y decisiones**
- Los diseños de las pantallas en Figma quedan terminados el 05/11 y sirven de referencia para la implementación.
- La estructura inicial de datos y las primeras conexiones se implementarán tomando como base las necesidades funcionales ya diseñadas.

**Tareas asignadas**

| Tarea | Responsable | Fecha límite |
| --- | --- | --- |
| Preparar la estructura inicial de la base de datos y realizar las primeras conexiones | Daniel y Adam | 11/11/2026 |
| Completar los diseños de las pantallas en Figma (completada) | David, Paula, Manu y Alberto | 05/11/2026 |

**Próxima reunión:** 11/11/2026, revisión funcional y cierre de la iteración.

**Conformidad:** los asistentes dan su conformidad a esta acta.

### 8.4 Acta 10 – Revisión funcional y cierre de la iteración 1

| Fecha y hora | 11/11/2026; 18:00 - 20:30 |
| --- | --- |
| Lugar o modalidad | Llamada |
| Asistentes | David Bacas Posadas, Adam Ben Chacha, Paula Cobos González, Manuel José Fernández Poyatos, Alberto David Gómez Gijón y Daniel Viloria Prieto |
| Ausentes | Ninguno |
| Modera / redacta | Paula / Daniel |

#### Objetivo

Revisar entre todos el funcionamiento del incremento final de la iteración 1, comprobar su correspondencia con las historias y tareas comprometidas, y separar el trabajo efectivamente implementado del que, en su caso, deba quedar aplazado.

**Orden del día**
1. Demostración y comprobación funcional del producto al cierre de la iteración 1.
2. Contraste de las funcionalidades con las historias y criterios de aceptación comprometidos.
3. Identificación y clasificación del trabajo incompleto o no verificable como aplazado.

**Desarrollo**

Asistió todo el equipo. Se revisó el funcionamiento del producto final de la iteración y se contrastó el incremento con el alcance previsto. La revisión sirvió para distinguir las funcionalidades implementadas y comprobadas de cualquier tarea que no pudiera darse por terminada. No se consignan en la información disponible resultados individuales por HU o T ni una relación concreta de elementos aplazados; esos identificadores y motivos deben quedar registrados en el tablero y en la planificación de la iteración siguiente, sin marcar como *Hecho* trabajo no implementado o no verificado.

**Acuerdos y decisiones**
- Una historia o tarea solo se considera completada si está implementada y su funcionamiento se ha comprobado conforme a sus criterios de aceptación.
- Todo elemento que quede pendiente de implementación, integración o comprobación se registra como *Aplazado*; no se contabiliza como terminado en la iteración 1.
- Para cada aplazamiento se anotan la clave HU/T, el trabajo pendiente, el motivo y su propuesta de inclusión en la iteración 2.
- La lista definitiva de historias y tareas aceptadas y aplazadas se completa con los identificadores y resultados observados durante la revisión.

**Próxima reunión:** planificación de la iteración 2; fecha por confirmar.

**Conformidad:** asistió todo el equipo; conformidad registrada.
