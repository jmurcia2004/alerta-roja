const express = require('express');
const router = express.Router();

const auth = require('../middleware/auth');
const { bomberoOnly } = require('../middleware/roles');
const ctrl = require('../controllers/bomberoOpsController');

// Listar emergencias asignadas al bombero autenticado
router.get('/mis-emergencias', auth, bomberoOnly, ctrl.misEmergencias);

// Cambiar estado de una emergencia asignada
router.put('/emergencias/:id/estado', auth, bomberoOnly, ctrl.cambiarEstadoPropio);

// Listar evidencias de las emergencias asignadas al bombero autenticado
router.get('/evidencias', auth, bomberoOnly, ctrl.misEvidencias);

module.exports = router;
