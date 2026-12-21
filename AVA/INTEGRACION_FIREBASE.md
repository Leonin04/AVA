# Conexión de la interfaz con Firebase

La interfaz (pantallas del alumno y del profesorado) usa la base de datos de
`database/README.md` **sin cambiar su esquema ni sus reglas**. Esta nota es
para quien mantiene la base de datos.

## Cómo está conectado

Las pantallas solo conocen unos repositorios. En `lib/main.dart` se arranca
Firebase y `AplicacionAva(conFirebase: true)` usa las versiones de Firebase,
que trabajan con los servicios `BaseDatos`, `Autenticacion` y
`Almacenamiento`:

| Repositorio | Fichero |
|---|---|
| Aulas | `features/aulas/dominio/repositorio_aulas_firebase.dart` |
| Estudiantes y preferencias | `features/perfil/dominio/repositorio_estudiantes_firebase.dart` |
| Inicio de sesión | `features/autenticacion/dominio/repositorio_autenticacion_firebase.dart` |
| Cuentas | `features/autenticacion/dominio/repositorio_cuentas_firebase.dart` |
| Tareas, pasos y registros | `features/tareas/dominio/repositorio_tareas_firebase.dart` |

La conversión entre los documentos y los modelos de la interfaz está en
`features/perfil/dominio/conversion_firestore.dart`.

Las pruebas automáticas (`flutter test`) usan versiones simuladas en memoria
de los mismos repositorios, así que no tocan la base de datos real.

## Campos nuevos (opcionales)

Las reglas los permiten tal como están. Si un documento no los tiene, la
interfaz usa un valor por defecto.

| Documento | Campo | Para qué |
|---|---|---|
| `aulas/{id}` | `color`, `pictograma` | Reconocer cada clase en la tableta |
| `estudiantes/{id}` | `color` | Color de su tarjeta |
| `estudiantes/{id}` | `observaciones` | Notas de progreso del tutor (HU-19) |
| `estudiantes/{id}` | `puedeGestionarTareas` | Si puede crear y borrar sus tareas (HU-04) |
| `estudiantes/{id}.preferencias.ava` | `color`, `modoOscuro`, `botonEscuchar`, `filtroAntitemblor`, `vistasAgenda` | Preferencias de accesibilidad que no tenía el esquema (HU-15) |
| `tareas/{id}` | `categoria` | Tipo de tarea con su color: clase, personal, ocio, casa o encargo |

`BaseDatos.actualizarPreferencias` solo cambia `comunicacion` y `visual`, así
que no borra `preferencias.ava`.

## Iteración 2

**Hay que publicar las reglas nuevas** (`firestore.rules`) con
`firebase deploy --only firestore:rules`. Sin ellas, el tutor no puede
confirmar tareas ni nombrar al encargado, y el comedor y las dietas dan
`permission-denied`. Conviene probarlas antes con el emulador de Firebase.

| Documento | Campo o colección | Para qué |
|---|---|---|
| `usuarios/{uid}` | `estado` (`activa` / `desactivada`), `desactivadaEn` | Cuentas desactivadas (HU-13), como pide el entregable |
| `estudiantes/{id}` y `acceso/{id}` | `estado`, `desactivadaEn` | Lo mismo para los alumnos, que no están en `usuarios`; la tableta no muestra a los desactivados |
| `tareas/{id}` | `diasSemana` (ya existía) | Ahora se puede elegir y cambiar al editar (HU-14) |
| `tareas/{id}` | `temporizador`, `avisoMinutos` | Temporizador (HU-22) y antelación del aviso previo (HU-28) |
| `tareas/{id}/pasos/{id}` | `imagenUrl` (ya existía) | Ahora se usa: pictograma o foto de cada paso (HU-20) |
| `estudiantes/{id}/registros/{id}` | `estado`, `pasoActual` | Estado de cada día y paso por el que va (HU-21, HU-26) |
| `estudiantes/{id}/registros/{id}/historial/{id}` | `estadoAnterior`, `estadoNuevo`, `fechaHora`, `actorUid`, `origen` | Historial de cambios, solo se añaden (HU-27), como pide el entregable |
| `ajustes/comedor` | `encargado` | Alumno encargado del comedor de todo el centro: pasa la lista de todas las clases (HU-23). **Documento nuevo** |
| `comedor/{aulaId}_{yyyy-MM-dd}` | `aulaId`, `fecha`, `asistencia.{estudianteId}` | Quién come cada día (HU-23). **Colección nueva** |
| `dietas/{estudianteId}` y `dietas/{id}/cambios/{id}` | `tipo`, `alergias`, `indicaciones` y cada cambio | Dietas protegidas (HU-24) y su registro (T-118). **Colección nueva** |

El estado de los registros sigue usando los valores que ya había
(`pendiente`, `iniciada`, `terminada`), no los del entregable (`pendiente`,
`en curso`, `completada`), para no romper los datos guardados.

## Iteración 3

Hay que publicar **las reglas** y **la función de servidor**:

```
firebase deploy --only firestore:rules
cd functions && npm install && cd ..
firebase deploy --only functions
```

La función necesita el plan Blaze (de pago por uso); el uso de AVA entra en
la cuota gratuita. Sin ella, cambiar la clave de un alumno avisa de que el
servicio de claves no está activado.

| Documento | Campo o colección | Para qué |
|---|---|---|
| `tareas_centro/{id}` | `nombre`, `pictograma`, `color`, `encargado`, `conPeticiones` | Otras tareas del centro (HU-35). Reprografía (`reprografia`) existe siempre y no se puede borrar (HU-33). **Colección nueva** |
| `tareas_centro_dias/{idTarea}_{yyyy-MM-dd}` | `idTarea`, `fecha`, `participacion.{estudianteId}` | Quién va a cada tarea ese día (T-155, T-153). **Colección nueva** |
| `peticiones_centro/{id}` | `idTarea`, `texto`, `idAula`, `nombreAula`, `copias`, `entregarA`, `paraDia`, `observaciones`, `creadaEn`, `idSolicitante`, `nombreSolicitante`, `hecha`, `hechaPor` | Encargos de reprografía u otras tareas, con sus pasos (clase, copias y a quién llevárselas); el encargado solo puede marcarlos como hechos (T-143). **Colección nueva** |
| `chats/{estudianteId}/mensajes/{id}` | `idAutor`, `nombreAutor`, `deEstudiante`, `texto`, `pictograma`, `enviadoEn`, `leido` | Chat accesible (HU-30). Solo lo ven el alumno, sus profesores del centro y la administración; la familia no tiene chat. **Colección nueva** |
| `estudiantes/{id}.preferencias.ava` | `vistasAgendaVersion` | Formato nuevo de las vistas de «Mi agenda» (T-158): con datos antiguos, «Semana» activa también «Fin de semana» |
| Función `cambiarClaveAlumno` | — | Pone la clave nueva de un alumno con el Admin SDK (HU-34). Comprueba en el servidor que quien la pide es la administración o un profesor del centro del alumno. No guarda la clave |

## Android y avisos (rama `feature/android-notificaciones`)

Ver `ANDROID_Y_AVISOS.md`. Hay que publicar otra vez las reglas y las
funciones (`firebase deploy --only firestore:rules,functions`).

| Documento | Campo o colección | Para qué |
|---|---|---|
| `usuarios/{uid}/dispositivos/{token}` | `token`, `actualizadoEn` | Dispositivos donde un tutor o la administración recibe avisos push. Solo los escribe su dueño. **Colección nueva** |
| `usuarios/{uid}/notificaciones/{id}` | `tipo`, `destinatario`, `titulo`, `cuerpo`, `formato`, `estado` (`enviada` o `leida`), `enviadaEn`, `leidaEn`, `idEstudiante`, `idTarea` | Registro de cada aviso al profesorado (RI06). Lo crea el servidor; su dueño solo puede marcarlo como leído. **Colección nueva** |
| `avisos_enviados/{estudiante}_{tarea}_{yyyy-MM-dd}_{tipo}` | `enviadoEn` | Retrasos ya avisados, para no repetir (T-135). Solo la usa el servidor. **Colección nueva** |
| Función `avisarMensajeChat` | — | Push a los profesores del centro cuando el alumno escribe en el chat (RF-38) |
| Función `avisarRetrasos` | — | Cada 5 minutos, push a los tutores si una tarea de hoy no se ha empezado o terminado a tiempo (RF-35, HU-29) |

## Correspondencias

- **Preferencias:** `comunicacion.pictogramas/texto/voz` ↔ ver dibujos,
  ver palabras, leer en voz alta; `visual.colores` ↔ alto contraste o
  claro; `visual.tamanoLetra` ↔ letra normal (22), grande (27,5) o muy
  grande (33). `visual.tipografia` y `visual.posicionMenus` se guardan
  siempre como «Atkinson Hyperlegible» y «abajo»: en AVA son fijos.
- **Tareas:** la agenda trabaja con la tarea de cada día. Su identificador
  es `{idTarea}|{yyyy-MM-dd}` y su estado sale de `registros`.
- **Clave de pictogramas:** las mismas seis palabras que
  `Autenticacion.pictogramasClave`. Como la base de datos no guarda cuántos
  pictogramas tiene la clave, el alumno pulsa «Entrar» al terminar.

## Limitaciones (las mismas de `database/README.md`)

- La clave de un alumno solo se puede cambiar con la función de servidor
  `cambiarClaveAlumno` publicada (HU-34).
- La contraseña de tutores y administradores la cambia cada persona con
  «¿Has olvidado la contraseña?».
