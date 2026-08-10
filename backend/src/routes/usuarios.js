// src/routes/usuarios.js
const express = require('express');
const router = express.Router();
const { crearUsuario, obtenerUsuario } = require('../controllers/usuarioController');

router.post('/', crearUsuario);
router.get('/:id', obtenerUsuario);

module.exports = router;
