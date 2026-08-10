// src/routes/tipos.js
const express = require('express');
const router = express.Router();

const auth = require('../middleware/auth');
const { adminOnly } = require('../middleware/roles');
const db = require('../config/db');

// GET público: lista de tipos (para el combo en la app)
router.get('/', async (_req, res) => {
  try {
    const [rows] = await db.query(
      'SELECT id_tipo, nombre_tipo, descripcion FROM TipoEmergencia ORDER BY nombre_tipo'
    );
    res.json(rows);
  } catch (e) {
    console.error(e);
    res.status(500).json({ message: 'Error listando tipos' });
  }
});

// POST admin: crear nuevo tipo
router.post('/', auth, adminOnly, async (req, res) => {
  try {
    const { nombre_tipo, descripcion } = req.body;
    if (!nombre_tipo || !nombre_tipo.trim()) {
      return res.status(400).json({ message: 'nombre_tipo requerido' });
    }
    const [r] = await db.query(
      'INSERT INTO TipoEmergencia (nombre_tipo, descripcion) VALUES (?, ?)',
      [nombre_tipo.trim(), descripcion || null]
    );
    res.status(201).json({ id_tipo: r.insertId });
  } catch (e) {
    console.error(e);
    res.status(500).json({ message: 'Error creando tipo' });
  }
});

module.exports = router;
