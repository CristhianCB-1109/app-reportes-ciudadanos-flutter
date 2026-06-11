# Sistema de Reportes Ciudadanos - Flutter

Aplicación móvil desarrollada en Flutter que permite a los ciudadanos reportar incidencias (riñas, alcohol, vandalismo, etc.) y visualizar el seguimiento de sus reportes en tiempo real. También incluye un módulo de Serenazgo para la gestión de incidentes mediante una API REST.

La aplicación funciona como cliente del backend desarrollado en NestJS, consumiendo sus endpoints para el registro, consulta y actualización de reportes.

# Requisitos previos

Antes de ejecutar el proyecto asegúrate de tener instalado:

Flutter SDK >= 3.x  
Dart SDK incluido con Flutter  

# Levantar el proyecto

1. Instalar dependencias
flutter pub get

2. Configurar conexión con el backend

En el archivo reporte_service.dart configurar la URL base de la API:
Para desarrollo local (emulador o misma PC)
http://localhost:3000

3. Ejecutar la aplicación
flutter run

Funcionalidades
  Módulo ciudadano
      Registro de incidencias en tiempo real
      Captura de ubicación GPS automática
      Resolución de dirección mediante geocoding
      Adjuntar evidencia fotográfica (simulada o real)
      Envío de reportes al backend
  Módulo de seguimiento
      Lista de reportes enviados
      Visualización de estado:
      Pendiente
      En Atención
      Atendido
      Detalle completo del reporte
  Módulo Serenazgo
      Visualización de reportes en mapa
      Marcadores por ubicación
      Gestión de estados de reportes
      Panel de control de incidentes

Conexion al Backend:
Endpoints utilizados:  
    GET /reportes
    POST /reportes
    GET /reportes/usuario/:id
    PATCH /reportes/:id/estado
    POST /reportes/imagen


Configuración de la API en caso de error

Toda la conexión entre Flutter y el backend se maneja desde el servicio:

lib/services/reporte_service.dart


Archivo principal a revisar

Si la aplicación no carga datos, no muestra reportes o no conecta con el backend, debes revisar este archivo:

lib/services/reporte_service.dart


Qué debes verificar ahí

1. URL del backend

Es la causa más común de error.

static const String baseUrl = "http://localhost:3000";



2. Verificar endpoints

Asegúrate que coincidan con el backend:

GET /reportes

POST /reportes

PATCH /reportes/:id/estado