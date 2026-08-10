// src/models/emergenciaModel.js
const db = require('../config/db');

async function createEmergencia({ id_usuario = null, id_tipo, direccion, latitud, longitud }) {
  const [result] = await db.query(
    `INSERT INTO Emergencia (id_usuario, id_tipo, direccion, latitud, longitud) VALUES (?,?,?,?,?)`,
    [id_usuario, id_tipo, direccion, latitud, longitud]
  );
  return result.insertId;
}

async function getEmergencias() {
  const [rows] = await db.query(`
    SELECT e.*, t.nombre_tipo,
      (SELECT archivo FROM Evidencia ev WHERE ev.id_emergencia = e.id_emergencia LIMIT 1) AS foto
    FROM Emergencia e
    JOIN TipoEmergencia t ON t.id_tipo = e.id_tipo
    ORDER BY e.fecha_hora DESC
  `);
  return rows;
}

async function getEmergenciaById(id) {
  const [rows] = await db.query('SELECT * FROM Emergencia WHERE id_emergencia = ?', [id]);
  return rows[0];
}

async function updateEstado(id_emergencia, estado) {
  const [result] = await db.query('UPDATE Emergencia SET estado = ? WHERE id_emergencia = ?', [estado, id_emergencia]);
  return result.affectedRows;
}

async function assignBombero(id_emergencia, id_bombero) {
  const [result] = await db.query(
    'INSERT INTO Emergencia_Bombero (id_emergencia, id_bombero) VALUES (?,?)',
    [id_emergencia, id_bombero]
  );
  return result;
}

module.exports = { createEmergencia, getEmergencias, getEmergenciaById, updateEstado, assignBombero };
