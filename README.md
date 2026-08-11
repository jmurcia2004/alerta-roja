# 🚨 ALERTA ROJA

## Sistema de gestión y atención de emergencias

Alerta Roja es una plataforma desarrollada para facilitar el registro, gestión y atención de emergencias reportadas por ciudadanos y atendidas por bomberos.

El sistema está compuesto por una aplicación móvil desarrollada con Flutter y un backend desarrollado con Node.js y Express.js, conectado a una base de datos MySQL.

---

# 📋 DESCRIPCIÓN

Alerta Roja permite registrar emergencias desde una aplicación móvil, incluyendo información del incidente, tipo de emergencia, ubicación GPS y evidencias fotográficas.

Los bomberos pueden consultar las emergencias asignadas, visualizar su ubicación, actualizar el estado de atención y registrar evidencias relacionadas con la atención del incidente.

El módulo administrativo permite gestionar usuarios, bomberos, tipos de emergencia y asignaciones.

---

# 👥 ROLES DEL SISTEMA

## 👤 CIUDADANO

El ciudadano puede:

- Registrar emergencias.
- Seleccionar el tipo de emergencia.
- Registrar la ubicación mediante GPS.
- Adjuntar evidencias fotográficas.
- Enviar la información de la emergencia al sistema.

## 🚒 BOMBERO

El bombero puede:

- Iniciar sesión.
- Consultar emergencias asignadas.
- Visualizar información de las emergencias.
- Consultar la ubicación mediante mapas.
- Actualizar el estado de las emergencias.
- Registrar evidencias de atención.

## 🔐 ADMINISTRADOR

El administrador puede:

- Gestionar bomberos.
- Gestionar usuarios.
- Gestionar tipos de emergencia.
- Asignar bomberos a emergencias.
- Consultar y administrar emergencias.
- Gestionar información necesaria para el funcionamiento del sistema.

---

# 🏗️ TECNOLOGÍAS UTILIZADAS

## 📱 FRONTEND

- Flutter
- Dart
- Android
- Google Maps
- API REST

## 🖥️ BACKEND

- Node.js
- Express.js
- JavaScript
- MySQL
- JSON Web Token (JWT)
- bcrypt
- Multer
- CORS
- Helmet
- Express Rate Limit

---

# 📁 ESTRUCTURA DEL PROYECTO

La estructura general del proyecto se encuentra organizada de la siguiente manera:

~~~text
Alerta-roja/
│
├── backend/
│   ├── src/
│   ├── uploads/
│   ├── package.json
│   ├── package-lock.json
│   └── .env.example
│
└── frontend/
    ├── lib/
    ├── assets/
    ├── android/
    ├── ios/
    ├── web/
    └── pubspec.yaml
~~~

---

# ⚙️ INSTALACIÓN DEL BACKEND

Primero se debe ingresar a la carpeta del backend:

~~~bash
cd backend
~~~

Después se deben instalar las dependencias:

~~~bash
npm install
~~~

Para ejecutar el servidor en modo desarrollo:

~~~bash
npm run dev
~~~

También puede ejecutarse mediante:

~~~bash
npm start
~~~

El servidor estará disponible normalmente en:

~~~text
http://localhost:3000
~~~

---

# 📱 INSTALACIÓN DEL FRONTEND

Primero se debe ingresar a la carpeta del frontend:

~~~bash
cd frontend
~~~

Después se deben instalar las dependencias de Flutter:

~~~bash
flutter pub get
~~~

Para ejecutar la aplicación:

~~~bash
flutter run
~~~

---

# 🔐 CONFIGURACIÓN DEL BACKEND

El proyecto utiliza variables de entorno para almacenar información de configuración y datos sensibles.

Se debe utilizar como referencia el archivo:

~~~text
backend/.env.example
~~~

A partir de este archivo se debe crear localmente:

~~~text
backend/.env
~~~

El archivo `.env` no debe ser publicado en GitHub debido a que puede contener credenciales y claves privadas.

---

# 📱 GENERAR APK

Para generar la versión de producción de la aplicación Android se puede utilizar:

~~~bash
flutter build apk --release
~~~

El APK generado normalmente estará ubicado en:

~~~text
frontend/build/app/outputs/flutter-apk/app-release.apk
~~~

---

# 🔐 SEGURIDAD

El sistema implementa autenticación mediante JSON Web Tokens (JWT) para proteger los recursos que requieren usuarios autenticados.

También se utiliza un sistema de autorización basado en roles para controlar las operaciones disponibles para administradores y bomberos.

El backend incorpora mecanismos adicionales de seguridad como:

- Hash de contraseñas mediante bcrypt.
- Variables de entorno.
- CORS.
- Helmet.
- Limitación de solicitudes mediante Express Rate Limit.
- Middleware de verificación de tokens.

---

# 🗺️ UBICACIÓN Y MAPAS

El sistema utiliza información de ubicación geográfica para registrar el lugar donde ocurre cada emergencia.

La aplicación móvil obtiene las coordenadas correspondientes y las envía al backend.

La ubicación puede ser visualizada mediante mapas para facilitar la identificación del lugar donde debe realizarse la atención.

---

# 📷 EVIDENCIAS

El sistema permite adjuntar fotografías como evidencias relacionadas con las emergencias.

Las imágenes son enviadas desde la aplicación móvil hacia el backend y almacenadas para su posterior consulta.

El backend utiliza Multer para gestionar la recepción de archivos.

Las evidencias se almacenan en:

~~~text
backend/uploads/
~~~

---

# 🔄 API REST

El frontend se comunica con el backend mediante una API REST.

Entre los principales recursos disponibles se encuentran:

~~~text
/auth
/api/tipos
/api/emergencias
/api/usuarios
/api/bomberos
/api/admin
/api/bombero
~~~

Algunos recursos requieren autenticación mediante JWT y permisos correspondientes al rol del usuario.

---

# 🧪 PRUEBAS

Durante el desarrollo del proyecto se realizaron pruebas de los diferentes endpoints de la API utilizando herramientas como Postman.

Las pruebas permitieron verificar el correcto funcionamiento de:

- Inicio de sesión.
- Autenticación mediante JWT.
- Consulta de tipos de emergencia.
- Registro de emergencias.
- Consulta de emergencias.
- Gestión de usuarios.
- Gestión de bomberos.
- Asignación de emergencias.
- Actualización de estados.
- Carga de evidencias.
- Control de acceso según roles.

---

# 🗄️ BASE DE DATOS

El backend utiliza MySQL para almacenar la información principal del sistema.

Entre los datos administrados se encuentran:

- Usuarios.
- Bomberos.
- Emergencias.
- Tipos de emergencia.
- Evidencias.
- Asignaciones.
- Estados de las emergencias.

La conexión con la base de datos se configura mediante las variables de entorno del backend.

---

# 📌 ESTADO DEL PROYECTO

**Versión:** 1.0.0

**Estado:** Finalizado.

Alerta Roja fue desarrollado como proyecto académico para proporcionar una solución tecnológica orientada al registro, gestión y atención de emergencias.

---

# 👨‍💻 AUTOR

**Proyecto Alerta Roja**

Sistema desarrollado con fines académicos.

---
