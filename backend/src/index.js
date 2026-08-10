// src/index.js
require('dotenv').config();
const express = require('express');
const cors = require('cors');
const helmet = require('helmet');
const rateLimit = require('express-rate-limit');
const path = require('path');

const app = express();
const PORT = process.env.PORT || 3000;

// Middlewares base
app.use(helmet());
app.use(cors());
app.use(express.json());

// 🖼️ Servir archivos subidos (fotos/evidencias)
app.use('/uploads', express.static(path.join(__dirname, '..', 'uploads')));

// Rate limit básico
const limiter = rateLimit({ windowMs: 15 * 60 * 1000, max: 200 });
app.use(limiter);

// ✅ Rutas públicas (NO requieren token)
// - Ciudadano: reportar emergencias (POST) y listar tipos (GET)
app.use('/auth', require('./routes/auth'));             // login admin/bombero
app.use('/api/tipos', require('./routes/tipos'));       // GET público de tipos
app.use('/api/emergencias', require('./routes/emergencias')); // POST público (y dentro protege lo que toque)

// ✅ Middleware de verificación de token (para el resto)
const verifyToken = require('./middleware/verifyToken');

// ✅ Rutas protegidas (SÍ requieren token)
app.use('/api/usuarios', verifyToken, require('./routes/usuarios'));
app.use('/api/bomberos', verifyToken, require('./routes/bomberos'));
app.use('/api/admin', verifyToken, require('./routes/admin'));
app.use('/api/bombero', verifyToken, require('./routes/bomberoOps'));

// Ruta de prueba simple
app.get('/', (_req, res) => res.send('🚨 API Alerta Roja - Backend funcionando'));

// ✅ Conexión a la base de datos
const db = require('./config/db');

async function start() {
  try {
    await db.query('SELECT 1');
    app.listen(PORT, '0.0.0.0', () => {
      console.log(`✅ Servidor en http://localhost:${PORT}`);
    });
  } catch (err) {
    console.error('❌ Error conectando a la BD:', err.message);
    process.exit(1);
  }
}

start();

