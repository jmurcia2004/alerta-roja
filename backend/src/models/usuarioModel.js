// src/models/usuarioModel.js
const db = require('../config/db');

async function createUsuario({ nombre, correo, telefono }) {
  const [result] = await db.query(
    'INSERT INTO Usuario (nombre, correo, telefono) VALUES (?,?,?)',
    [nombre, correo, telefono]
  );
  return result.insertId;
}

async function getUsuarioById(id) {
  const [rows] = await db.query('SELECT * FROM Usuario WHERE id_usuario = ?', [id]);
  return rows[0];
}

module.exports = { createUsuario, getUsuarioById };
