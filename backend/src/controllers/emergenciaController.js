// src/controllers/emergenciaController.js
const {
  createEmergencia,
  getEmergencias,
  getEmergenciaById,
  updateEstado,
  assignBombero
} = require('../models/emergenciaModel');
const { createEvidencia } = require('../models/evidenciaModel');
const path = require('path');

// Normaliza a número (o null) cualquier valor entrante
const normalizarNumero = (v) => {
  if (v === undefined || v === null || v === '') return null;
  const n = typeof v === 'number' ? v : parseFloat(v);
  return Number.isFinite(n) ? n : null;
};

const crearEmergencia = async (req, res) => {
  try {
    // Si vino multipart (multer.any()) o JSON, los campos estarán en req.body (string casi siempre).
    const { id_usuario, id_tipo, direccion, descripcion } = req.body;

    if (!id_tipo) {
      return res.status(400).json({ message: 'id_tipo requerido' });
    }

    // Acepta distintos alias desde el frontend
    // (latitud/longitud preferidos, pero también lat/lon/lng/long)
    const latRaw =
      req.body.latitud ?? req.body.lat ?? req.body.latitude ?? null;
    const lonRaw =
      req.body.longitud ?? req.body.lon ?? req.body.lng ?? req.body.long ?? req.body.longitude ?? null;

    const latitud  = normalizarNumero(latRaw);
    const longitud = normalizarNumero(lonRaw);

    // Fuerza que haya coordenadas para que el mapa funcione siempre
    if (latitud === null || longitud === null) {
      return res.status(400).json({ message: 'latitud/longitud requeridas' });
    }

    const idEmergencia = await createEmergencia({
      id_usuario: id_usuario || null,
      id_tipo,
      direccion: direccion || null,
      latitud,
      longitud,
      descripcion: descripcion || null
    });

    // Si se subió un archivo (por ejemplo "archivo" o "foto"), guarda evidencia asociada
    if (req.files && req.files.length > 0) {
      const f = req.files[0]; // tomamos el primero; puedes iterar si manejas múltiples
      // Ruta consistente entre Windows/Unix:
      const archivo = f.path.split(path.sep).join('/');
      await createEvidencia({
        id_emergencia: idEmergencia,
        archivo,
        observaciones: null
      });
    }

    return res.status(201).json({
      message: 'Emergencia registrada',
      id_emergencia: idEmergencia
    });
  } catch (err) {
    console.error('❌ crearEmergencia error:', err);
    return res.status(500).json({ message: 'Error al crear emergencia' });
  }
};

const listarEmergencias = async (_req, res) => {
  try {
    const rows = await getEmergencias();
    return res.json(rows);
  } catch (err) {
    console.error('❌ listarEmergencias error:', err);
    return res.status(500).json({ message: 'Error al listar emergencias' });
  }
};

const detalleEmergencia = async (req, res) => {
  try {
    const { id } = req.params;
    const e = await getEmergenciaById(id);
    if (!e) return res.status(404).json({ message: 'No encontrada' });
    return res.json(e);
  } catch (err) {
    console.error('❌ detalleEmergencia error:', err);
    return res.status(500).json({ message: 'Error' });
  }
};

const cambiarEstado = async (req, res) => {
  try {
    const { id } = req.params;
    const { estado } = req.body;
    if (!estado) return res.status(400).json({ message: 'estado requerido' });

    await updateEstado(id, estado);
    return res.json({ message: 'Estado actualizado' });
  } catch (err) {
    console.error('❌ cambiarEstado error:', err);
    return res.status(500).json({ message: 'Error al actualizar estado' });
  }
};

const asignarBombero = async (req, res) => {
  try {
    const { id } = req.params;    // id_emergencia
    const { id_bombero } = req.body;
    if (!id_bombero) return res.status(400).json({ message: 'id_bombero requerido' });

    await assignBombero(id, id_bombero);
    return res.json({ message: 'Bombero asignado' });
  } catch (err) {
    console.error('❌ asignarBombero error:', err);
    return res.status(500).json({ message: 'Error al asignar bombero' });
  }
};

module.exports = {
  crearEmergencia,
  listarEmergencias,
  detalleEmergencia,
  cambiarEstado,
  asignarBombero
};

