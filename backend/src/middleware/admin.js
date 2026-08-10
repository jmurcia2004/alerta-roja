// src/middleware/admin.js
// Requiere que auth ya haya validado y puesto req.user
module.exports = (req, res, next) => {
  if (!req.user) return res.status(401).json({ message: 'No autorizado' });
  if (req.user.role !== 'admin') return res.status(403).json({ message: 'Requiere rol admin' });
  next();
};
