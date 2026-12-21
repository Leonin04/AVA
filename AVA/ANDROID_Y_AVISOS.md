# AVA en Android y avisos con la aplicación cerrada

Rama `feature/android-notificaciones`. Completa lo que la documentación pide
y quedaba pendiente:

- **DGP0 / MDA0:** AVA es para tabletas Android (e iOS) y usa Firebase Cloud
  Messaging para los avisos.
- **RF-25 y T-130:** el alumno recibe un aviso antes de cada tarea, con la
  antelación que elige su tutor.
- **RNF-07:** los avisos llegan aunque la aplicación esté en segundo plano o
  cerrada.
- **RF-35 y HU-29:** el tutor recibe un aviso si una tarea no se empieza o no
  se termina a tiempo.
- **RF-38:** el profesor recibe un aviso cuando el alumno le escribe por el
  chat.
- **RI06:** de cada aviso al profesorado se guarda el tipo, el destinatario,
  el momento de envío, el formato y el estado («enviada» o «leida»).

La estructura y el funcionamiento de la aplicación no cambian: en la web y
en las pruebas automáticas todo sigue igual que antes.

## Qué hace cada parte

| Aviso | Quién lo recibe | Cómo llega |
|---|---|---|
| Antes de cada tarea («Dentro de 10 minutos: Asamblea. Prepárate para empezar.») | El alumno, en su tableta | Lo programa la propia tableta al entrar el alumno. Suena a su hora aunque la app esté cerrada y sigue tras reiniciar |
| Tarea sin empezar o sin terminar (10 minutos de margen) | Sus tutores (centro y familia) y el tutor de su aula | Push desde el servidor (`avisarRetrasos`, cada 5 minutos). Cada retraso se avisa una sola vez |
| Mensaje del alumno en el chat | Sus profesores del centro y el tutor de su aula (la familia no tiene chat) | Push desde el servidor (`avisarMensajeChat`) |

Con la app abierta se siguen viendo también el aviso en pantalla del alumno
(HU-28) y la lista de «Seguimiento» del tutor (HU-29).

### Avisos del alumno (en la tableta)

- `AvisosEstudianteControlador` programa los avisos de los **próximos 7
  días** al entrar el alumno (T-130).
- Se reprograman cada minuto, solo si algo ha cambiado: si el alumno empieza
  una tarea antes de tiempo, su aviso ya no suena.
- Al cerrar la sesión se **quitan todos**: la tableta la comparten varios
  alumnos y cada uno solo debe recibir los suyos.
- Solo se programan las tareas con antelación (`avisoMinutos`) y pendientes,
  con el mismo cálculo que el aviso en pantalla (`PlanificadorAvisos`).

### Avisos del profesorado (push)

- Al entrar un tutor o la administración, `AvisosPersonalControlador` pide
  permiso y apunta el dispositivo en `usuarios/{uid}/dispositivos/{token}`.
  Al salir, lo quita.
- Las funciones del servidor guardan cada aviso en
  `usuarios/{uid}/notificaciones/{id}` (RI06) y lo envían a los dispositivos
  del destinatario. Si un dispositivo ya no existe, lo borran.
- Cuando el tutor ve el aviso con la app abierta, o lo toca para abrirla, la
  app lo marca como «leida» (si aún no ha entrado, al entrar).

## Icono

En Android, AVA usa el logo del equipo (el mismo de la web): icono normal,
icono adaptable de Android 8 o posterior (logo sobre fondo blanco) y una
silueta blanca para la barra de notificaciones (`ic_notificacion`).

## Archivos

| Archivo | Qué es |
|---|---|
| `lib/core/servicios/servicio_notificaciones.dart` | Interfaz de notificaciones y versión en memoria (web y pruebas) |
| `lib/core/servicios/notificaciones_locales.dart` | Notificaciones reales de Android e iOS (`flutter_local_notifications`) |
| `lib/core/servicios/servicio_push.dart` | Interfaz del push y versión desactivada (web, sin conexión y pruebas) |
| `lib/core/servicios/push_firebase.dart` | Push real con Firebase Cloud Messaging |
| `lib/features/avisos/dominio/repositorio_dispositivos.dart` | Dispositivos del personal (Firestore y memoria) |
| `lib/features/avisos/logica/avisos_estudiante_controlador.dart` | Programa los avisos del alumno |
| `lib/features/avisos/logica/avisos_personal_controlador.dart` | Apunta el dispositivo del personal y muestra el push con la app abierta |
| `functions/index.js` | `avisarMensajeChat` y `avisarRetrasos` |
| `android/app/src/main/AndroidManifest.xml` | Permisos de notificaciones y alarmas, y receptores para que los avisos sigan tras reiniciar |
| `test/features/notificaciones_test.dart` | Pruebas de los avisos programados y del push |

`main.dart` elige las versiones reales solo en Android e iOS; en la web se
usan las de memoria, como en las pruebas.

## Cómo compilar y probar en Android

```
flutter build apk --debug                                # con Firebase
flutter build apk --debug -t lib/dev/main_sin_conexion.dart  # datos de ejemplo
flutter install                                          # en la tableta o el emulador conectado
```

Para probar el aviso previo: en el modo sin conexión entra como tutor
(`javier` / `tutor1234`), pon a una tarea de hoy de Diego un aviso de
5 minutos antes y una hora de inicio a 6 minutos vista; entra como Diego,
cierra la app y espera.

## Lo que falta para el push

1. Publicar las reglas y las funciones:
   `firebase deploy --only firestore:rules,functions`. Las funciones
   necesitan el plan **Blaze** (el uso de AVA entra en la cuota gratuita).
   `avisarRetrasos` usa Cloud Scheduler, que se activa solo al publicarla.
2. En iOS hay que subir la clave APNs del equipo de Apple a la consola de
   Firebase (en Android no hace falta nada más).

Sin eso, la aplicación funciona igual: el tutor ve los retrasos y los
mensajes en «Seguimiento» y en el chat al abrirla, y los avisos previos del
alumno funcionan porque no dependen del servidor.
