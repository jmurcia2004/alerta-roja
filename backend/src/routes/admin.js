// src/routes/admin.js
const express = require('express');
const router = express.Router();

const requireAdmin = require('../middleware/requireAdmin');
const admin = require('../controllers/adminController');

// Todo lo que está aquí exige token de Admin
router.use(requireAdmin);

// ───────── Bomberos ─────────
router.post('/bomberos', admin.crearBombero);
router.get('/bomberos', admin.listarBomberos);
router.put('/bomberos/:id/reset-password', admin.resetPasswordBombero);

// ───────── Tipos de emergencia ─────────
router.post('/tipos', admin.crearTipo);
router.get('/tipos', admin.listarTipos);

// ───────── Emergencias (gestión) ─────────
// Nota: rutas más específicas primero para evitar colisiones
router.get('/emergencias/:id/evidencias', admin.listarEvidenciasEmergencia);

router.get('/emergencias', admin.listarEmergencias);
router.put('/emergencias/:id/estado', admin.actualizarEstadoEmergencia);
router.post('/emergencias/:id/asignar', admin.asignarBombero);

module.exports = router;

