// src/models/tipoModel.js
const db = require('../config/db');

async function getAllTipos() {
  const [rows] = await db.query('SELECT * FROM TipoEmergencia ORDER BY nombre_tipo');
  return rows;
}

async function createTipo({ nombre_tipo, descripcion }) {
  const [result] = await db.query(
    'INSERT INTO TipoEmergencia (nombre_tipo, descripcion) VALUES (?,?)',
    [nombre_tipo, descripcion]
  );
  return result.insertId;
}

module.exports = { getAllTipos, createTipo };
