// src/models/evidenciaModel.js
const db = require('../config/db');

async function createEvidencia({ id_emergencia, archivo, observaciones = null }) {
  const [result] = await db.query(
    'INSERT INTO Evidencia (id_emergencia, archivo, observaciones) VALUES (?,?,?)',
    [id_emergencia, archivo, observaciones]
  );
  return result.insertId;
}

async function getEvidenciasByEmergencia(id_emergencia) {
  const [rows] = await db.query('SELECT * FROM Evidencia WHERE id_emergencia = ?', [id_emergencia]);
  return rows;
}

module.exports = { createEvidencia, getEvidenciasByEmergencia };
