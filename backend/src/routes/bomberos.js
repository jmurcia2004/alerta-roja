// src/routes/bomberos.js
const express = require('express');
const router = express.Router();
const { crearBombero } = require('../controllers/bomberoController');
const auth = require('../middleware/auth');
const admin = require('../middleware/admin');

// Crear bombero (solo admin)
router.post('/', auth, admin, crearBombero);

module.exports = router;
