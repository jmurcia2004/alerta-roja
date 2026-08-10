// src/controllers/usuarioController.js
const { createUsuario, getUsuarioById } = require('../models/usuarioModel');

const crearUsuario = async (req, res) => {
  try {
    const { nombre, correo, telefono } = req.body;
    if (!nombre || !correo) return res.status(400).json({ message: 'nombre y correo requeridos' });

    const id = await createUsuario({ nombre, correo, telefono });
    res.status(201).json({ message: 'Usuario creado', id_usuario: id });
  } catch (err) {
    console.error(err);
    res.status(500).json({ message: 'Error al crear usuario' });
  }
};

const obtenerUsuario = async (req, res) => {
  try {
    const { id } = req.params;
    const usuario = await getUsuarioById(id);
    if (!usuario) return res.status(404).json({ message: 'Usuario no encontrado' });
    res.json(usuario);
  } catch (err) {
    console.error(err);
    res.status(500).json({ message: 'Error al obtener usuario' });
  }
};

module.exports = { crearUsuario, obtenerUsuario };
