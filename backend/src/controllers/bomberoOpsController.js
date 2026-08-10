// src/controllers/bomberoOpsController.js
const db = require('../config/db');
const path = require('path');

// GET /api/bombero/mis-emergencias
exports.misEmergencias = async (req, res) => {
  try {
    const idBombero = req.user?.id_bombero;
    if (!idBombero) return res.status(401).json({ message: 'No autenticado' });

    const sql = `
      SELECT e.id_emergencia,
             e.fecha_hora,
             e.direccion,
             e.latitud,
             e.longitud,
             e.estado,
             e.id_tipo,
             t.nombre_tipo
      FROM Emergencia e
      JOIN Emergencia_Bombero eb ON eb.id_emergencia = e.id_emergencia
      JOIN TipoEmergencia t ON t.id_tipo = e.id_tipo
      WHERE eb.id_bombero = ?
      ORDER BY e.fecha_hora DESC
    `;
    const [rows] = await db.query(sql, [idBombero]);
    res.json(rows);
  } catch (e) {
    console.error(e);
    res.status(500).json({ message: 'Error listando emergencias' });
  }
};

// PUT /api/bombero/emergencias/:id/estado
exports.cambiarEstadoPropio = async (req, res) => {
  try {
    const idBombero = req.user?.id_bombero;
    const { id } = req.params;
    const { estado } = req.body; // 'En curso' | 'Atendida' | 'Cerrada'...

    if (!idBombero) return res.status(401).json({ message: 'No autenticado' });
    if (!estado) return res.status(400).json({ message: 'estado requerido' });

    // Verificar que esa emergencia esté asignada a este bombero
    const [asig] = await db.query(
      `SELECT 1 FROM Emergencia_Bombero WHERE id_emergencia=? AND id_bombero=? LIMIT 1`,
      [id, idBombero]
    );
    if (asig.length === 0) {
      return res.status(403).json({ message: 'No tienes esta emergencia asignada' });
    }

    const [r] = await db.query(
      `UPDATE Emergencia SET estado=? WHERE id_emergencia=?`,
      [estado, id]
    );
    if (r.affectedRows === 0) return res.status(404).json({ message: 'Emergencia no encontrada' });
    res.json({ ok: true });
  } catch (e) {
    console.error(e);
    res.status(500).json({ message: 'Error actualizando estado' });
  }
};

// GET /api/bombero/evidencias[?id_emergencia=8]
exports.misEvidencias = async (req, res) => {
  try {
    const idBombero = req.user?.id_bombero;
    if (!idBombero) return res.status(401).json({ message: 'No autenticado' });

    const { id_emergencia } = req.query;
    const params = [idBombero];
    let where = 'WHERE eb.id_bombero = ?';

    if (id_emergencia) {
      where += ' AND ev.id_emergencia = ?';
      params.push(id_emergencia);
    }

    const sql = `
      SELECT ev.id_evidencia,
             ev.id_emergencia,
             ev.archivo,
             ev.observaciones,
             ev.fecha
      FROM Evidencia ev
      JOIN Emergencia_Bombero eb
        ON eb.id_emergencia = ev.id_emergencia
      ${where}
      ORDER BY ev.fecha DESC, ev.id_evidencia DESC
    `;
    const [rows] = await db.query(sql, params);

    // Construir URL pública basada en /uploads
    const base = `${req.protocol}://${req.get('host')}`;
    const data = rows.map(r => {
      const fileName = path.basename(r.archivo || '');
      const url = fileName ? `${base}/uploads/${encodeURIComponent(fileName)}` : null;
      return { ...r, url };
    });

    res.json(data);
  } catch (e) {
    console.error(e);
    res.status(500).json({ message: 'Error listando evidencias del bombero' });
  }
};

/* ===========================
   OPCIONAL (NO ROMPE NADA)
   GET /api/bombero/emergencias/:id (detalle propio)
   Devuelve la emergencia con lat/lon SOLO si está asignada al bombero.
   Útil si en el app quieres abrir un detalle directo con coordenadas seguras.
   =========================== */
exports.detallePropio = async (req, res) => {
  try {
    const idBombero = req.user?.id_bombero;
    const { id } = req.params;

    if (!idBombero) return res.status(401).json({ message: 'No autenticado' });

    // Verifica asignación
    const [asig] = await db.query(
      `SELECT 1 FROM Emergencia_Bombero WHERE id_emergencia=? AND id_bombero=? LIMIT 1`,
      [id, idBombero]
    );
    if (asig.length === 0) {
      return res.status(403).json({ message: 'No tienes esta emergencia asignada' });
    }

    // Trae detalle con lat/lon
    const [rows] = await db.query(`
      SELECT e.id_emergencia,
             e.fecha_hora,
             e.direccion,
             e.latitud,
             e.longitud,
             e.estado,
             e.id_tipo,
             t.nombre_tipo
      FROM Emergencia e
      JOIN TipoEmergencia t ON t.id_tipo = e.id_tipo
      WHERE e.id_emergencia = ?
      LIMIT 1
    `, [id]);

    if (rows.length === 0) return res.status(404).json({ message: 'Emergencia no encontrada' });
    res.json(rows[0]);
  } catch (e) {
    console.error(e);
    res.status(500).json({ message: 'Error obteniendo detalle' });
  }
};
