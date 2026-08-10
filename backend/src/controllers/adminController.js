const db = require('../config/db');
const { hashPassword } = require('../utils/hash');

// ---- BOMBEROS ----
exports.crearBombero = async (req, res) => {
  try {
    const { nombre, usuario_login, contrasena, estacion, telefono } = req.body;
    if (!nombre || !usuario_login || !contrasena) {
      return res.status(400).json({ message: 'nombre, usuario_login y contrasena son obligatorios' });
    }
    const hash = await hashPassword(contrasena);
    const [r] = await db.query(
      `INSERT INTO Bombero (nombre, usuario_login, contrasena, estacion, telefono)
       VALUES (?, ?, ?, ?, ?)`,
      [nombre, usuario_login, hash, estacion || null, telefono || null]
    );
    res.status(201).json({ id_bombero: r.insertId });
  } catch (e) {
    if (e.code === 'ER_DUP_ENTRY') {
      return res.status(409).json({ message: 'usuario_login ya existe' });
    }
    console.error(e);
    res.status(500).json({ message: 'Error creando bombero' });
  }
};

exports.listarBomberos = async (_req, res) => {
  try {
    const [rows] = await db.query(
      `SELECT id_bombero, nombre, usuario_login, estacion, telefono
       FROM Bombero
       ORDER BY id_bombero DESC`
    );
    res.json(rows);
  } catch (e) {
    console.error(e);
    res.status(500).json({ message: 'Error listando bomberos' });
  }
};

exports.resetPasswordBombero = async (req, res) => {
  try {
    const { id } = req.params;
    const { nueva_contrasena } = req.body;
    if (!nueva_contrasena) return res.status(400).json({ message: 'nueva_contrasena requerida' });
    const hash = await hashPassword(nueva_contrasena);
    const [r] = await db.query(`UPDATE Bombero SET contrasena=? WHERE id_bombero=?`, [hash, id]);
    if (r.affectedRows === 0) return res.status(404).json({ message: 'Bombero no encontrado' });
    res.json({ ok: true });
  } catch (e) {
    console.error(e);
    res.status(500).json({ message: 'Error reseteando contraseña' });
  }
};

// ---- TIPOS DE EMERGENCIA ----
exports.crearTipo = async (req, res) => {
  try {
    const { nombre_tipo, descripcion } = req.body;
    if (!nombre_tipo) return res.status(400).json({ message: 'nombre_tipo requerido' });
    const [r] = await db.query(
      `INSERT INTO TipoEmergencia (nombre_tipo, descripcion) VALUES (?, ?)`,
      [nombre_tipo, descripcion || null]
    );
    res.status(201).json({ id_tipo: r.insertId });
  } catch (e) {
    console.error(e);
    res.status(500).json({ message: 'Error creando tipo' });
  }
};

exports.listarTipos = async (_req, res) => {
  try {
    const [rows] = await db.query(`SELECT id_tipo, nombre_tipo, descripcion FROM TipoEmergencia ORDER BY nombre_tipo`);
    res.json(rows);
  } catch (e) {
    console.error(e);
    res.status(500).json({ message: 'Error listando tipos' });
  }
};

// ---- EMERGENCIAS ----
exports.listarEmergencias = async (req, res) => {
  try {
    const { estado } = req.query; // opcional
    const sql = `
      SELECT e.id_emergencia, e.id_tipo, t.nombre_tipo, e.fecha_hora,
             e.direccion, e.latitud, e.longitud, e.estado
      FROM Emergencia e
      JOIN TipoEmergencia t ON t.id_tipo = e.id_tipo
      ${estado ? 'WHERE e.estado=?' : ''}
      ORDER BY e.fecha_hora DESC
    `;
    const params = estado ? [estado] : [];
    const [rows] = await db.query(sql, params);
    res.json(rows);
  } catch (e) {
    console.error(e);
    res.status(500).json({ message: 'Error listando emergencias' });
  }
};

exports.actualizarEstadoEmergencia = async (req, res) => {
  try {
    const { id } = req.params;
    const { estado } = req.body; // 'Pendiente' | 'En curso' | 'Atendida' | 'Cerrada'
    if (!estado) return res.status(400).json({ message: 'estado requerido' });

    const [r] = await db.query(`UPDATE Emergencia SET estado=? WHERE id_emergencia=?`, [estado, id]);
    if (r.affectedRows === 0) return res.status(404).json({ message: 'Emergencia no encontrada' });
    res.json({ ok: true });
  } catch (e) {
    console.error(e);
    res.status(500).json({ message: 'Error actualizando estado' });
  }
};

exports.asignarBombero = async (req, res) => {
  try {
    const { id } = req.params; // id_emergencia
    const { id_bombero } = req.body;
    if (!id_bombero) return res.status(400).json({ message: 'id_bombero requerido' });

    await db.query(
      `INSERT IGNORE INTO Emergencia_Bombero (id_emergencia, id_bombero) VALUES (?, ?)`,
      [id, id_bombero]
    );
    // opcional: poner estado "En curso"
    await db.query(`UPDATE Emergencia SET estado='En curso' WHERE id_emergencia=?`, [id]);

    res.json({ ok: true });
  } catch (e) {
    console.error(e);
    res.status(500).json({ message: 'Error asignando bombero' });
  }
};

// ---- NUEVO: Evidencias por emergencia ----
exports.listarEvidenciasEmergencia = async (req, res) => {
  try {
    const { id } = req.params; // id_emergencia

    const [rows] = await db.query(
      `SELECT id_evidencia, id_emergencia, archivo, fecha, observaciones
       FROM Evidencia
       WHERE id_emergencia = ?
       ORDER BY id_evidencia DESC`,
      [id]
    );

    // Construye URL pública si el archivo está bajo /uploads
    const base = `${req.protocol}://${req.get('host')}`;
    const data = rows.map(r => {
      let url = null;
      if (r.archivo) {
        const normalized = String(r.archivo).replace(/\\/g, '/'); // Windows -> forward slashes
        if (normalized.startsWith('uploads/')) {
          url = `${base}/${normalized}`;
        } else {
          const parts = normalized.split('uploads/');
          if (parts.length > 1) {
            url = `${base}/uploads/${parts[1]}`;
          }
        }
      }
      return { ...r, url };
    });

    res.json(data);
  } catch (e) {
    console.error(e);
    res.status(500).json({ message: 'Error listando evidencias' });
  }
};
