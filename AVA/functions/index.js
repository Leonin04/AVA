// Funciones de servidor de AVA (Cloud Functions for Firebase).
//
// cambiarClaveAlumno (HU-34, T-144): pone una contraseña nueva a la cuenta
// de un alumno. Firebase solo permite cambiar la contraseña de otra cuenta
// con el Admin SDK, así que se hace aquí y no en la app. Las credenciales de
// administración nunca salen del servidor.
//
// Solo puede llamarla la administración o un profesor del centro que tenga
// asignado al alumno (está en `estudiantes/{id}.tutores` o es el tutor
// responsable de su aula). La contraseña no se guarda en Firestore ni se
// escribe en los registros.

const { onCall, HttpsError } = require("firebase-functions/v2/https");
const { initializeApp } = require("firebase-admin/app");
const { getAuth } = require("firebase-admin/auth");
const { getFirestore, FieldValue } = require("firebase-admin/firestore");

initializeApp();

/** Si la cuenta [uid] puede cambiar la clave del alumno [estudiante]. */
async function puedeCambiarClave(db, uid, estudiante) {
  const usuario = (await db.doc(`usuarios/${uid}`).get()).data();
  const activa = usuario && usuario.estado !== "desactivada";
  let permitido = false;
  if (activa && usuario.rol === "admin") {
    permitido = true;
  } else if (activa && usuario.rol === "tutor" && usuario.tipoTutor !== "familiar") {
    const tutores = Array.isArray(estudiante.tutores) ? estudiante.tutores : [];
    let esResponsable = false;
    if (typeof estudiante.aulaId === "string" && estudiante.aulaId !== "") {
      const aula = (await db.doc(`aulas/${estudiante.aulaId}`).get()).data();
      esResponsable = !!aula && aula.tutorResponsable === uid;
    }
    permitido = tutores.includes(uid) || esResponsable;
  }
  return permitido;
}

exports.cambiarClaveAlumno = onCall(async (peticion) => {
  const uid = peticion.auth && peticion.auth.uid;
  if (!uid) {
    throw new HttpsError("unauthenticated", "Hay que iniciar sesión.");
  }

  const datos = peticion.data || {};
  const idEstudiante = datos.idEstudiante;
  const contrasena = datos.contrasena;
  if (typeof idEstudiante !== "string" || idEstudiante === "" ||
      typeof contrasena !== "string" || contrasena.length < 6) {
    throw new HttpsError("invalid-argument", "Datos no válidos.");
  }

  const db = getFirestore();
  const estudiante = (await db.doc(`estudiantes/${idEstudiante}`).get()).data();
  if (!estudiante) {
    throw new HttpsError("not-found", "No existe el alumno.");
  }
  if (!(await puedeCambiarClave(db, uid, estudiante))) {
    throw new HttpsError("permission-denied", "Sin permiso.");
  }

  // La cuenta de Authentication del alumno tiene el mismo id que su ficha.
  await getAuth().updateUser(idEstudiante, { password: contrasena });
  return { ok: true };
});

// ---------------------------------------------------------------------------
// Avisos push al profesorado (iteración 4: RF-35, RF-38, RNF-07).
//
// Cada cuenta del personal apunta sus dispositivos en
// `usuarios/{uid}/dispositivos/{token}` al entrar en la app. Estas funciones
// envían el aviso por Firebase Cloud Messaging, así llega aunque la app esté
// en segundo plano o cerrada.
// ---------------------------------------------------------------------------

const { onDocumentCreated } = require("firebase-functions/v2/firestore");
const { onSchedule } = require("firebase-functions/v2/scheduler");
const { getMessaging } = require("firebase-admin/messaging");

const ZONA = "Europe/Madrid";
const MARGEN_MINUTOS = 10; // Igual que PlanificadorAvisos.margenRetraso.

/** Cuentas que reciben avisos de un alumno (sus tutores y el de su aula). */
async function tutoresDe(db, estudiante, { soloCentro }) {
  const ids = new Set(Array.isArray(estudiante.tutores) ? estudiante.tutores : []);
  if (typeof estudiante.aulaId === "string" && estudiante.aulaId !== "") {
    const aula = (await db.doc(`aulas/${estudiante.aulaId}`).get()).data();
    if (aula && typeof aula.tutorResponsable === "string" && aula.tutorResponsable !== "") {
      ids.add(aula.tutorResponsable);
    }
  }
  const destinatarios = [];
  for (const id of ids) {
    const usuario = (await db.doc(`usuarios/${id}`).get()).data();
    const activa = usuario && usuario.estado !== "desactivada";
    const vale = activa && (!soloCentro || usuario.tipoTutor !== "familiar");
    if (vale) destinatarios.push(id);
  }
  return destinatarios;
}

/**
 * Envía un aviso a cada cuenta de [uids] y lo guarda en
 * `usuarios/{uid}/notificaciones/{id}` (RI06: tipo, destinatario, momento de
 * envío, formato y estado). La app lo marca como «leida» al abrirlo. Quita los
 * dispositivos que ya no existen.
 */
async function enviar(db, uids, titulo, cuerpo, datos) {
  let enviados = 0;
  for (const uid of uids) {
    const registro = await db.collection(`usuarios/${uid}/notificaciones`).add({
      tipo: datos.tipo,
      destinatario: uid,
      titulo,
      cuerpo,
      formato: "texto",
      estado: "enviada",
      enviadaEn: FieldValue.serverTimestamp(),
      ...datos,
    });
    const dispositivos = await db.collection(`usuarios/${uid}/dispositivos`).get();
    const tokens = dispositivos.docs.map((d) => d.id);
    if (tokens.length === 0) continue;
    const respuesta = await getMessaging().sendEachForMulticast({
      tokens,
      notification: { title: titulo, body: cuerpo },
      data: { ...datos, idNotificacion: registro.id },
      android: { priority: "high", notification: { channelId: "avisos" } },
    });
    enviados += respuesta.successCount;
    const caducados = [];
    respuesta.responses.forEach((r, i) => {
      const codigo = r.error && r.error.code;
      if (codigo === "messaging/registration-token-not-registered" ||
          codigo === "messaging/invalid-registration-token") {
        caducados.push(db.doc(`usuarios/${uid}/dispositivos/${tokens[i]}`).delete());
      }
    });
    await Promise.all(caducados);
  }
  return enviados;
}

// RF-38: el profesor del centro recibe un aviso cuando el alumno le escribe
// por el chat. La familia no tiene chat.
exports.avisarMensajeChat = onDocumentCreated(
  { document: "chats/{estudianteId}/mensajes/{mensajeId}", region: "europe-west1" },
  async (evento) => {
    const mensaje = evento.data && evento.data.data();
    if (!mensaje || mensaje.deEstudiante !== true) return;
    const db = getFirestore();
    const estudiante = (await db.doc(`estudiantes/${evento.params.estudianteId}`).get()).data();
    if (!estudiante) return;
    const destinatarios = await tutoresDe(db, estudiante, { soloCentro: true });
    const nombre = mensaje.nombreAutor || estudiante.nombre || "Tu alumno";
    await enviar(db, destinatarios, `Mensaje de ${nombre}`, mensaje.texto || "", {
      tipo: "chat",
      idEstudiante: evento.params.estudianteId,
    });
  },
);

/** Fecha «yyyy-MM-dd», día de la semana (1 = lunes) y minuto del día en Madrid. */
function ahoraEnMadrid(fecha) {
  const partes = Object.fromEntries(
    new Intl.DateTimeFormat("en-GB", {
      timeZone: ZONA, year: "numeric", month: "2-digit", day: "2-digit",
      hour: "2-digit", minute: "2-digit", weekday: "short", hour12: false,
    }).formatToParts(fecha).map((p) => [p.type, p.value]),
  );
  const dias = { Mon: 1, Tue: 2, Wed: 3, Thu: 4, Fri: 5, Sat: 6, Sun: 7 };
  return {
    fecha: `${partes.year}-${partes.month}-${partes.day}`,
    diaSemana: dias[partes.weekday],
    minuto: (Number(partes.hour) % 24) * 60 + Number(partes.minute),
  };
}

function minutos(hora) {
  const [h, m] = String(hora || "").split(":").map(Number);
  return Number.isFinite(h) && Number.isFinite(m) ? h * 60 + m : null;
}

// RF-35, HU-29: cada 5 minutos, avisa a los tutores de las tareas de hoy que
// no se han empezado o no se han terminado a tiempo (10 minutos de margen).
// Cada aviso se envía una sola vez (`avisos_enviados`, T-135) y solo si el
// retraso es de la última hora, para no enviar avisos antiguos de golpe.
exports.avisarRetrasos = onSchedule(
  { schedule: "every 5 minutes", timeZone: ZONA, region: "europe-west1" },
  async () => {
    const db = getFirestore();
    const hoy = ahoraEnMadrid(new Date());
    const estudiantes = await db.collection("estudiantes").get();
    for (const docEstudiante of estudiantes.docs) {
      const estudiante = docEstudiante.data();
      if (estudiante.estado === "desactivada") continue;
      const id = docEstudiante.id;
      const consultas = [db.collection("tareas").where("estudiantes", "array-contains", id).get()];
      if (typeof estudiante.aulaId === "string" && estudiante.aulaId !== "") {
        consultas.push(db.collection("tareas").where("aulaId", "==", estudiante.aulaId).get());
      }
      const tareas = new Map();
      for (const resultado of await Promise.all(consultas)) {
        resultado.forEach((t) => tareas.set(t.id, t.data()));
      }
      for (const [tareaId, tarea] of tareas) {
        const tocaHoy = Array.isArray(tarea.diasSemana) && tarea.diasSemana.length > 0
          ? tarea.diasSemana.includes(hoy.diaSemana)
          : tarea.fecha === hoy.fecha;
        const inicio = minutos(tarea.horaInicio);
        const fin = minutos(tarea.horaFin);
        if (!tocaHoy || inicio === null || fin === null) continue;
        const registro = (await db.doc(`estudiantes/${id}/registros/${hoy.fecha}_${tareaId}`).get()).data();
        const estado = (registro && registro.estado) || "pendiente";
        let tipo = null;
        let limite = null;
        if (estado === "pendiente") {
          tipo = "noIniciada";
          limite = inicio + MARGEN_MINUTOS;
        } else if (estado === "iniciada") {
          tipo = "noTerminada";
          limite = fin + MARGEN_MINUTOS;
        }
        const reciente = limite !== null && hoy.minuto > limite && hoy.minuto <= limite + 60;
        if (!tipo || !reciente) continue;
        const clave = `${id}_${tareaId}_${hoy.fecha}_${tipo}`;
        try {
          await db.doc(`avisos_enviados/${clave}`).create({ enviadoEn: new Date() });
        } catch (error) {
          continue; // Ya se avisó de este retraso.
        }
        const destinatarios = await tutoresDe(db, estudiante, { soloCentro: false });
        const texto = tipo === "noIniciada" ? "No ha empezado" : "No ha terminado";
        await enviar(
          db,
          destinatarios,
          `${estudiante.nombre || "Un alumno"}: ${texto}`,
          `«${tarea.nombre || "Tarea"}» (${tarea.horaInicio}–${tarea.horaFin})`,
          { tipo: "retraso", idEstudiante: id, idTarea: tareaId },
        );
      }
    }
  },
);
