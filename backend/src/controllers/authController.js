// src/controllers/authController.js
const jwt = require('jsonwebtoken');
const { getBomberoByLogin } = require('../models/bomberoModel');
const { comparePassword } = require('../utils/hash');
require('dotenv').config();

const loginBombero = async (req, res) => {
  try {
    const { usuario_login, contrasena } = req.body;
    if (!usuario_login || !contrasena) return res.status(400).json({ message: 'usuario_login y contrasena requeridos' });

    const bombero = await getBomberoByLogin(usuario_login);
    if (!bombero) return res.status(401).json({ message: 'Credenciales inválidas' });

    const match = await comparePassword(contrasena, bombero.contrasena);
    if (!match) return res.status(401).json({ message: 'Credenciales inválidas' });

    const token = jwt.sign({ id_bombero: bombero.id_bombero, nombre: bombero.nombre, role: 'bombero', usuario_login: bombero.usuario_login }, process.env.JWT_SECRET, { expiresIn: process.env.JWT_EXPIRES });
    res.json({ token, bombero: { id: bombero.id_bombero, nombre: bombero.nombre } });
  } catch (err) {
    console.error(err);
    res.status(500).json({ message: 'Error en login' });
  }
};

// Admin login (crea token admin a partir de credenciales en .env)
const loginAdmin = async (req, res) => {
  try {
    const { username, password } = req.body;
    if (username === process.env.ADMIN_USER && password === process.env.ADMIN_PASS) {
      const token = jwt.sign({ user: username, role: 'admin' }, process.env.JWT_SECRET, { expiresIn: process.env.JWT_EXPIRES });
      return res.json({ token });
    }
    return res.status(401).json({ message: 'Credenciales inválidas' });
  } catch (err) {
    console.error(err);
    res.status(500).json({ message: 'Error en admin login' });
  }
};

module.exports = { loginBombero, loginAdmin };
