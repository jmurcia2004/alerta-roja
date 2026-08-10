// src/models/bomberoModel.js
const db = require('../config/db');

async function createBombero({ nombre, usuario_login, contrasena, estacion, telefono }) {
  const [result] = await db.query(
    'INSERT INTO Bombero (nombre, usuario_login, contrasena, estacion, telefono) VALUES (?,?,?,?,?)',
    [nombre, usuario_login, contrasena, estacion, telefono]
  );
  return result.insertId;
}

async function getBomberoByLogin(usuario_login) {
  const [rows] = await db.query('SELECT * FROM Bombero WHERE usuario_login = ?', [usuario_login]);
  return rows[0];
}

async function getBomberoById(id) {
  const [rows] = await db.query('SELECT * FROM Bombero WHERE id_bombero = ?', [id]);
  return rows[0];
}

module.exports = { createBombero, getBomberoByLogin, getBomberoById };
