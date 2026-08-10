// src/routes/auth.js
const express = require('express');
const router = express.Router();
const { loginAdmin, loginBombero } = require('../controllers/authController');

// POST /auth/admin-login  -> login de administrador (credenciales desde .env)
router.post('/admin-login', loginAdmin);

// POST /auth/bombero-login -> login de bombero (valida contra la BD con bcrypt)
router.post('/bombero-login', loginBombero);

module.exports = router;
