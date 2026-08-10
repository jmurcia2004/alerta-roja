# 🚨 Alerta Roja

## Sistema de Gestión y Atención de Emergencias

**Alerta Roja** es una plataforma tecnológica desarrollada para facilitar el registro, gestión, asignación, seguimiento y atención de emergencias reportadas por la ciudadanía y gestionadas por el cuerpo de bomberos.

El sistema está compuesto por una aplicación móvil desarrollada en Flutter y un backend desarrollado con Node.js y Express, conectado a una base de datos MySQL. La plataforma permite centralizar la información de las emergencias y establecer una comunicación organizada entre ciudadanos, bomberos y administradores.

---

# 📋 Tabla de contenido

- [Descripción del proyecto](#-descripción-del-proyecto)
- [Objetivos](#-objetivos)
- [Características principales](#-características-principales)
- [Arquitectura del sistema](#-arquitectura-del-sistema)
- [Tecnologías utilizadas](#-tecnologías-utilizadas)
- [Estructura del proyecto](#-estructura-del-proyecto)
- [Módulo ciudadano](#-módulo-ciudadano)
- [Módulo de bomberos](#-módulo-de-bomberos)
- [Módulo administrativo](#-módulo-administrativo)
- [Backend](#-backend)
- [Frontend](#-frontend)
- [Autenticación y seguridad](#-autenticación-y-seguridad)
- [Gestión de emergencias](#-gestión-de-emergencias)
- [Evidencias fotográficas](#-evidencias-fotográficas)
- [Ubicación y mapas](#-ubicación-y-mapas)
- [Requisitos](#-requisitos)
- [Instalación del backend](#-instalación-del-backend)
- [Configuración de variables de entorno](#-configuración-de-variables-de-entorno)
- [Instalación del frontend](#-instalación-del-frontend)
- [Ejecución del proyecto](#-ejecución-del-proyecto)
- [API REST](#-api-rest)
- [Roles del sistema](#-roles-del-sistema)
- [Base de datos](#-base-de-datos)
- [Estructura del backend](#-estructura-del-backend)
- [Estructura del frontend](#-estructura-del-frontend)
- [Consideraciones de seguridad](#-consideraciones-de-seguridad)
- [Documentación](#-documentación)
- [Autores](#-autores)
- [Licencia](#-licencia)

---

# 📖 Descripción del proyecto

Alerta Roja es un sistema de información orientado a la gestión de emergencias, cuyo propósito es mejorar el proceso mediante el cual una emergencia es reportada, registrada, asignada y atendida.

La solución permite que un ciudadano registre una emergencia desde una aplicación móvil, indicando el tipo de incidente, descripción, ubicación y evidencias fotográficas. Esta información es enviada al servidor mediante servicios REST y almacenada en la base de datos.

Los bomberos pueden consultar las emergencias disponibles o asignadas, visualizar la información del incidente, consultar su ubicación y actualizar el estado de atención. De esta manera se mantiene un seguimiento del ciclo de vida de cada emergencia.

Por otra parte, el administrador dispone de funcionalidades para gestionar los tipos de emergencia, administrar los usuarios bombero, asignar recursos y consultar información relacionada con las emergencias registradas.

El sistema busca proporcionar una herramienta centralizada que facilite la organización de la información y apoye el proceso de atención de emergencias.

---

# 🎯 Objetivos

## Objetivo general

Desarrollar un sistema de gestión de emergencias que permita registrar, administrar, asignar y realizar seguimiento a los incidentes reportados por la ciudadanía, facilitando la interacción entre ciudadanos, bomberos y administradores.

## Objetivos específicos

- Permitir a los ciudadanos registrar emergencias desde una aplicación móvil.
- Capturar información relevante de cada emergencia.
- Registrar la ubicación geográfica del incidente.
- Permitir el envío de evidencias fotográficas.
- Facilitar a los bomberos la consulta y atención de emergencias.
- Permitir la actualización del estado de una emergencia.
- Proporcionar herramientas administrativas para gestionar usuarios y tipos de emergencia.
- Implementar autenticación y autorización mediante roles.
- Centralizar la información mediante una API REST.
- Almacenar la información de manera estructurada en una base de datos MySQL.

---

# ⭐ Características principales

El sistema cuenta con las siguientes funcionalidades:

- Registro de emergencias.
- Consulta de tipos de emergencia.
- Registro de evidencias fotográficas.
- Captura de ubicación mediante coordenadas.
- Visualización de ubicaciones mediante mapas.
- Inicio de sesión para administradores.
- Inicio de sesión para bomberos.
- Autenticación mediante tokens JWT.
- Control de acceso según el rol del usuario.
- Gestión de usuarios bombero.
- Restablecimiento de contraseñas.
- Gestión de tipos de emergencia.
- Asignación de bomberos a emergencias.
- Consulta de emergencias.
- Actualización del estado de las emergencias.
- Consulta de detalles de las emergencias.
- Comunicación entre la aplicación móvil y el backend mediante API REST.

---

# 🏗️ Arquitectura del sistema

El proyecto utiliza una arquitectura cliente-servidor.

La aplicación móvil funciona como cliente y se encuentra desarrollada utilizando Flutter. Esta aplicación permite interactuar con los diferentes módulos del sistema.

El backend funciona como servidor de aplicaciones y está desarrollado utilizando Node.js y Express. Este componente recibe las solicitudes provenientes del frontend, valida la información, aplica las reglas de negocio y realiza las operaciones correspondientes sobre la base de datos.

La información persistente se almacena en una base de datos MySQL.

La arquitectura general puede representarse de la siguiente manera:

```text
                    ┌─────────────────────┐
                    │      CIUDADANO      │
                    │    App Flutter      │
                    └──────────┬──────────┘
                               │
                               │ API REST
                               ▼
                    ┌─────────────────────┐
                    │       BACKEND       │
                    │   Node.js / Express │
                    └──────────┬──────────┘
                               │
                 ┌─────────────┴─────────────┐
                 │                           │
                 ▼                           ▼
        ┌─────────────────┐        ┌─────────────────┐
        │     MySQL       │        │    Evidencias   │
        │    Base datos   │        │     Archivos    │
        └─────────────────┘        └─────────────────┘
                               ▲
                               │
                         API REST / JWT
                               │
                    ┌──────────┴──────────┐
                    │                     │
             ┌──────┴──────┐       ┌──────┴──────┐
             │   BOMBERO   │       │ADMINISTRADOR│
             │  App Flutter│       │ App Flutter │
             └─────────────┘       └─────────────┘
🛠️ Tecnologías utilizadas
Backend
Node.js
Express.js
MySQL
MySQL2
JSON Web Token (JWT)
bcrypt
Multer
CORS
Helmet
Express Rate Limit
dotenv
Nodemon
Frontend
Flutter
Dart
Material Design
Google Fonts
Google Maps
HTTP/API REST
Android Studio
Base de datos
MySQL
Control de versiones
Git
GitHub
📁 Estructura del proyecto

El proyecto está dividido principalmente en dos componentes:

Alerta-roja/
│
├── backend/
│   ├── src/
│   ├── uploads/
│   ├── package.json
│   ├── package-lock.json
│   └── .env.example
│
├── frontend/
│   ├── android/
│   ├── assets/
│   ├── lib/
│   ├── test/
│   ├── web/
│   ├── windows/
│   ├── pubspec.yaml
│   └── pubspec.lock
│
├── .gitignore
└── README.md
👤 Módulo ciudadano

El módulo ciudadano permite registrar una nueva emergencia desde la aplicación móvil.

El ciudadano puede seleccionar el tipo de emergencia, ingresar información relacionada con el incidente, proporcionar la ubicación y adjuntar evidencias fotográficas.

La información es enviada al backend mediante una solicitud HTTP y posteriormente almacenada en el sistema.

Este módulo busca simplificar el proceso de reporte, permitiendo que la información necesaria para la atención llegue de manera estructurada al sistema.

🚒 Módulo de bomberos

El módulo de bomberos permite a los usuarios autorizados consultar las emergencias que requieren atención.

Después de iniciar sesión, el bombero puede consultar la información disponible, revisar la ubicación del incidente y realizar acciones relacionadas con la atención.

El sistema permite actualizar el estado de las emergencias para representar el avance del proceso de atención.

Los estados utilizados permiten identificar diferentes etapas del ciclo de vida de una emergencia, tales como:

Pendiente
En curso
Atendida
Cerrada

El módulo también permite registrar evidencias relacionadas con la atención realizada.

👨‍💼 Módulo administrativo

El módulo administrativo proporciona las herramientas necesarias para la administración general de la plataforma.

El administrador puede gestionar los usuarios correspondientes al cuerpo de bomberos, administrar los tipos de emergencia y realizar acciones relacionadas con la asignación y gestión de los incidentes.

Entre las funcionalidades principales se encuentran:

Inicio de sesión administrativo.
Consulta de emergencias.
Consulta del detalle de emergencias.
Gestión de bomberos.
Creación de usuarios bombero.
Restablecimiento de contraseñas.
Gestión de tipos de emergencia.
Asignación de bomberos.
Consulta del estado de las emergencias.
⚙️ Backend

El backend se encuentra desarrollado con Node.js y Express.

Su función principal es proporcionar una API REST que permite la comunicación entre la aplicación móvil y los servicios del sistema.

El backend se encarga de:

Procesar solicitudes HTTP.
Validar información.
Gestionar autenticación.
Controlar permisos.
Ejecutar operaciones sobre MySQL.
Gestionar emergencias.
Gestionar usuarios.
Gestionar bomberos.
Administrar tipos de emergencia.
Recibir evidencias.
Proporcionar información al frontend.

El punto de entrada principal del backend es:

backend/src/index.js
📱 Frontend

El frontend corresponde a la aplicación móvil desarrollada utilizando Flutter y Dart.

El código principal de la aplicación se encuentra en:

frontend/lib/

Dentro de esta carpeta se encuentran las pantallas, servicios, modelos y componentes utilizados por la aplicación.

Las principales áreas funcionales son:

frontend/lib/
│
├── core/
├── screens/
│   ├── admin/
│   ├── bombero/
│   └── ciudadano/
│
├── services/
├── widgets/
└── main.dart

El frontend se comunica con el backend mediante solicitudes HTTP hacia los diferentes endpoints de la API.

🔐 Autenticación y seguridad

El sistema utiliza autenticación basada en JSON Web Tokens (JWT).

Cuando un usuario autorizado inicia sesión, el backend valida sus credenciales y genera un token de autenticación.

El token debe ser enviado posteriormente en las solicitudes que requieren autorización.

El sistema también utiliza diferentes mecanismos de seguridad:

JWT para autenticación.
bcrypt para protección de contraseñas.
Middleware para verificar tokens.
Middleware para controlar roles.
Helmet para mejorar la seguridad HTTP.
CORS para controlar solicitudes entre diferentes orígenes.
Express Rate Limit para limitar solicitudes excesivas.
Variables de entorno mediante dotenv.

Las credenciales sensibles no se almacenan directamente en el repositorio.

El archivo utilizado como referencia para configurar las variables de entorno es:

backend/.env.example

El archivo .env local debe mantenerse fuera del repositorio.

🚨 Gestión de emergencias

Las emergencias representan el elemento principal del sistema.

Cada emergencia contiene información relacionada con el incidente, incluyendo datos como:

Tipo de emergencia.
Descripción.
Ubicación.
Coordenadas.
Estado.
Usuario que realizó el reporte.
Bombero asignado.
Evidencias relacionadas.

El sistema permite realizar seguimiento de una emergencia desde su creación hasta su cierre.

El flujo general es:

Reporte ciudadano
        ↓
Registro de emergencia
        ↓
Almacenamiento en MySQL
        ↓
Gestión administrativa
        ↓
Asignación de bombero
        ↓
Atención
        ↓
Actualización del estado
        ↓
Cierre de emergencia
📷 Evidencias fotográficas

El sistema permite adjuntar fotografías como evidencias de una emergencia.

Las imágenes son recibidas por el backend utilizando el middleware correspondiente para la carga de archivos.

Las evidencias se almacenan en:

backend/uploads/

Estas evidencias pueden estar relacionadas tanto con el reporte inicial como con la atención realizada por los bomberos.

📍 Ubicación y mapas

La plataforma utiliza información de ubicación para identificar el lugar donde ocurre una emergencia.

El frontend puede obtener las coordenadas del incidente y utilizar servicios de mapas para facilitar su visualización.

La información de ubicación permite que los bomberos puedan identificar con mayor facilidad el sitio donde debe realizarse la atención.

📦 Requisitos

Para ejecutar el proyecto se recomienda disponer de:

Backend
Node.js 18 o superior.
npm.
MySQL 8 o superior.
Git.
Frontend
Flutter SDK.
Dart.
Android Studio.
Android SDK.
Un dispositivo Android físico o emulador.
🔧 Instalación del backend

Ingresar a la carpeta principal del backend:

cd backend

Instalar las dependencias:

npm install

El proyecto utiliza las dependencias definidas en:

backend/package.json
🔑 Configuración de variables de entorno

El backend utiliza variables de entorno para almacenar información de configuración.

Se debe utilizar el archivo:

backend/.env.example

como referencia.

Crear un archivo:

backend/.env

y configurar los valores correspondientes.

Ejemplo:

PORT=3000

DB_HOST=localhost
DB_USER=usuario_mysql
DB_PASSWORD=contraseña_mysql
DB_NAME=nombre_base_datos
DB_PORT=3306

JWT_SECRET=clave_secreta

Los nombres exactos de las variables deben coincidir con las utilizadas en el proyecto.

Importante: nunca publicar las credenciales reales del archivo .env en GitHub.

🗄️ Base de datos

El sistema utiliza MySQL como sistema gestor de base de datos.

La base de datos almacena información relacionada con:

Usuarios.
Bomberos.
Emergencias.
Tipos de emergencia.
Evidencias.
Relaciones entre los diferentes elementos del sistema.

Antes de ejecutar el backend se debe disponer de la base de datos configurada y accesible mediante las credenciales establecidas en .env.

▶️ Ejecución del backend

Para iniciar el backend en modo desarrollo:

npm run dev

Para iniciar el backend normalmente:

npm start

Si la configuración es correcta, el servidor estará disponible en:

http://localhost:3000

La ruta principal de comprobación es:

http://localhost:3000/

La API debe responder indicando que el backend se encuentra funcionando.

📱 Instalación del frontend

Ingresar a la carpeta del frontend:

cd frontend

Instalar las dependencias de Flutter:

flutter pub get

Verificar la configuración de Flutter:

flutter doctor
▶️ Ejecución del frontend

Para ejecutar la aplicación en un dispositivo o emulador:

flutter run

También puede ejecutarse desde Android Studio seleccionando un dispositivo Android disponible.

📦 Generación del APK

Para generar una versión de lanzamiento de la aplicación:

flutter build apk --release

El APK generado se encuentra normalmente en:

build/app/outputs/flutter-apk/app-release.apk
🌐 API REST

El backend proporciona diferentes rutas para la comunicación con el frontend.

Entre las principales rutas se encuentran:

/auth
/api/auth
/api/tipos
/api/emergencias
/api/usuarios
/api/bomberos
/api/admin
/api/bombero

Las rutas pueden requerir autenticación dependiendo de la funcionalidad.

Las solicitudes protegidas utilizan el token JWT generado durante el proceso de inicio de sesión.

🔑 Roles del sistema

El sistema implementa diferentes niveles de acceso.

Administrador

Tiene permisos para realizar funciones administrativas, incluyendo:

Gestionar bomberos.
Gestionar tipos de emergencia.
Consultar emergencias.
Asignar bomberos.
Restablecer contraseñas.
Administrar información del sistema.
Bombero

Tiene permisos relacionados con la atención de emergencias:

Consultar emergencias asignadas.
Consultar detalles.
Consultar ubicaciones.
Actualizar estados.
Registrar evidencias de atención.
Ciudadano

Puede:

Consultar tipos de emergencia.
Registrar emergencias.
Proporcionar información del incidente.
Compartir ubicación.
Adjuntar evidencias fotográficas.
🗂️ Estructura del backend

La estructura principal del backend es:

backend/
│
├── src/
│   ├── config/
│   │   └── db.js
│   │
│   ├── controllers/
│   │   ├── adminController.js
│   │   ├── authController.js
│   │   ├── bomberoController.js
│   │   ├── bomberoOpsController.js
│   │   ├── emergenciaController.js
│   │   └── usuarioController.js
│   │
│   ├── middleware/
│   │   ├── admin.js
│   │   ├── auth.js
│   │   ├── requireAdmin.js
│   │   ├── roles.js
│   │   └── verifyToken.js
│   │
│   ├── models/
│   │   ├── bomberoModel.js
│   │   ├── emergenciaModel.js
│   │   ├── evidenciaModel.js
│   │   ├── tipoModel.js
│   │   └── usuarioModel.js
│   │
│   ├── routes/
│   │   ├── admin.js
│   │   ├── auth.js
│   │   ├── bomberoOps.js
│   │   ├── bomberos.js
│   │   ├── emergencias.js
│   │   ├── tipos.js
│   │   └── usuarios.js
│   │
│   ├── utils/
│   │   └── hash.js
│   │
│   └── index.js
│
├── uploads/
├── .env.example
├── package.json
└── package-lock.json
📱 Estructura del frontend

La estructura principal del frontend es:

frontend/
│
├── assets/
│
├── lib/
│   ├── core/
│   │   ├── api_client.dart
│   │   ├── config.dart
│   │   └── models.dart
│   │
│   ├── screens/
│   │   ├── admin/
│   │   ├── bombero/
│   │   └── ciudadano/
│   │
│   ├── services/
│   │   ├── admin_service.dart
│   │   ├── auth_service.dart
│   │   ├── bombero_service.dart
│   │   └── ciudadano_service.dart
│   │
│   ├── widgets/
│   │   ├── map_preview.dart
│   │   └── ui.dart
│   │
│   └── main.dart
│
├── android/
├── ios/
├── web/
├── windows/
├── test/
├── pubspec.yaml
└── pubspec.lock
🧩 Organización del código Flutter

El código Flutter se encuentra organizado por responsabilidades.

La carpeta core contiene elementos fundamentales del sistema, como la configuración, modelos y cliente de comunicación con la API.

La carpeta screens contiene las diferentes interfaces de usuario organizadas según el rol y funcionalidad.

La carpeta services contiene las clases encargadas de comunicarse con los endpoints del backend.

La carpeta widgets contiene componentes reutilizables de interfaz.

El archivo main.dart constituye el punto de entrada de la aplicación y se encarga de inicializar la configuración principal y las rutas.

🛡️ Consideraciones de seguridad

Para mantener la seguridad del proyecto se recomienda:

No publicar archivos .env.
No almacenar contraseñas directamente en el código.
No publicar secretos JWT.
No compartir credenciales de la base de datos.
Utilizar contraseñas seguras.
Mantener actualizadas las dependencias.
Utilizar HTTPS cuando el sistema sea desplegado en producción.
Validar la información recibida desde el frontend.
Mantener restringidos los endpoints administrativos.
Controlar correctamente los permisos de los usuarios.
🧪 Pruebas de la API

La API REST puede ser probada utilizando herramientas como Postman.

Las pruebas permiten verificar:

Inicio de sesión.
Generación de tokens.
Consulta de tipos de emergencia.
Registro de emergencias.
Consulta de emergencias.
Gestión de usuarios.
Gestión de bomberos.
Asignación de emergencias.
Actualización de estados.
Carga de evidencias.
Validación de permisos.

Para las rutas protegidas se debe enviar el token JWT obtenido durante el inicio de sesión.

Ejemplo de encabezado:

Authorization: Bearer TOKEN
📚 Documentación del proyecto

La documentación técnica y académica del sistema incluye información relacionada con:

Arquitectura.
Diseño del sistema.
Base de datos.
Backend.
Frontend.
API REST.
Pruebas.
Manual técnico.
Manual de usuario.
Implementación.

La documentación completa puede encontrarse en los materiales asociados al proyecto académico.

👥 Autores

Proyecto: Alerta Roja

Autores:

[Nombre del autor 1]
[Nombre del autor 2]
[Nombre del autor 3]

Institución:

[Nombre de la institución]

Programa académico:

[Nombre del programa]

Año:

2026

🎓 Contexto académico

El sistema Alerta Roja fue desarrollado como proyecto académico con el propósito de aplicar conocimientos relacionados con desarrollo de software, bases de datos, desarrollo móvil, servicios web, arquitectura cliente-servidor, seguridad y gestión de información.

El proyecto integra tecnologías de desarrollo backend y frontend para construir una solución orientada a la gestión de emergencias.

📄 Licencia

Este proyecto fue desarrollado con fines académicos.

Todos los derechos sobre el código y los materiales asociados corresponden a sus respectivos autores.

No se autoriza el uso comercial, redistribución o modificación del proyecto sin la autorización correspondiente de los autores.

🚨 Alerta Roja

Sistema de Gestión y Atención de Emergencias

Desarrollado con:

Flutter + Dart + Node.js + Express + MySQL
