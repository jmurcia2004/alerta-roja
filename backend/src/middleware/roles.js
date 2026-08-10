// src/middleware/roles.js
module.exports.adminOnly = (req, res, next) => {
  try {
    if (!req.user || req.user.role !== 'admin') {
      return res.status(403).json({ message: 'Acceso solo para administradores' });
    }
    next();
  } catch (e) {
    next(e);
  }
};

module.exports.bomberoOnly = (req, res, next) => {
  try {
    if (!req.user || req.user.role !== 'bombero') {
      return res.status(403).json({ message: 'Acceso solo para bomberos' });
    }
    next();
  } catch (e) {
    next(e);
  }
};
