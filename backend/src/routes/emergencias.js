// src/routes/emergencias.js
const express = require('express');
const router = express.Router();
const auth = require('../middleware/auth');
const {
  crearEmergencia,
  listarEmergencias,
  detalleEmergencia,
  cambiarEstado,
  asignarBombero
} = require('../controllers/emergenciaController');

const multer = require('multer');
const path = require('path');
const fs = require('fs');

// Asegurar carpeta uploads existe
const uploadDir = path.join(__dirname, '..', '..', 'uploads');
if (!fs.existsSync(uploadDir)) fs.mkdirSync(uploadDir, { recursive: true });

// Config multer
const storage = multer.diskStorage({
  destination(req, file, cb) {
    cb(null, uploadDir);
  },
  filename(req, file, cb) {
    const unique = `${Date.now()}-${file.originalname}`; // <- backticks
    cb(null, unique);
  }
});

// `any()` permite que las solicitudes JSON pasen sin multipart;
// si envías foto con multipart/form-data también funciona.
const upload = multer({ storage });

/**
 * Añadido: normaliza lat/lon para que el controller pueda usar Number o null
 * - En multipart/form-data, los fields llegan como string. Aquí los convertimos.
 * - Si no vienen, se dejan como null (no rompe registros antiguos).
 */
function normalizeLatLon(req, _res, next) {
  // Solo normaliza si existen en body (sea JSON o multipart)
  if (req.body) {
    const rawLat = req.body.lat ?? req.body.latitude ?? req.body.latitud;
    const rawLon = req.body.lon ?? req.body.longitude ?? req.body.longitud;

    // Normaliza a número o null
    const latNum = (rawLat !== undefined && rawLat !== null && `${rawLat}`.trim() !== '')
      ? Number(rawLat)
      : null;
    const lonNum = (rawLon !== undefined && rawLon !== null && `${rawLon}`.trim() !== '')
      ? Number(rawLon)
      : null;

    // Solo asigna si son números válidos; si no, deja null
    req.body.lat = Number.isFinite(latNum) ? latNum : null;
    req.body.lon = Number.isFinite(lonNum) ? lonNum : null;
  }
  next();
}

// POST público para reportar emergencia (con o sin foto)
// Añadido: normalizeLatLon entre multer y el controller (no rompe nada)
router.post('/', upload.any(), normalizeLatLon, crearEmergencia);

// GET protegido para listar (bomberos)
router.get('/', auth, listarEmergencias);

// GET detalle protegido
router.get('/:id', auth, detalleEmergencia);

// PUT estado protegido
router.put('/:id/estado', auth, cambiarEstado);

// POST asignar bombero protegido
router.post('/:id/asignar', auth, asignarBombero);

module.exports = router;
