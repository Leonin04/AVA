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
const { getFirestore } = require("firebase-admin/firestore");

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
