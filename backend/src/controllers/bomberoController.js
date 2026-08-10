// src/controllers/bomberoController.js
const { createBombero } = require('../models/bomberoModel');
const { hashPassword } = require('../utils/hash');

const crearBombero = async (req, res) => {
  try {
    const { nombre, usuario_login, contrasena, estacion, telefono } = req.body;
    if (!nombre || !usuario_login || !contrasena) {
      return res.status(400).json({ message: 'Faltan datos' });
    }

    const hashed = await hashPassword(contrasena);
    const id = await createBombero({
      nombre,
      usuario_login,
      contrasena: hashed,
      estacion,
      telefono
    });

    res.status(201).json({ message: 'Bombero creado', id_bombero: id });
  } catch (err) {
    console.error(err);
    res.status(500).json({ message: 'Error al crear bombero' });
  }
};

module.exports = { crearBombero };
