# Sistema de Reportes Ciudadanos - Flutter

Aplicación móvil desarrollada en Flutter que permite a los ciudadanos reportar incidencias y a Serenazgo gestionarlas en tiempo real mediante una API REST.

# Tecnologías utilizadas

- Flutter
- Dart
- HTTP (consumo de API)
- Flutter Map (mapas)
- Geolocator (GPS)
- Geocoding (direcciones)
- Connectivity Plus (estado de red)

# Funcionalidades

## Ciudadano
- Reportar incidencias (Riña, Alcohol, Vandalismo, etc.)
- Captura de ubicación GPS automática
- Visualización de dirección aproximada
- Simulación de evidencia fotográfica
- Envío de reportes a la API

## Serenazgo
- Visualización de reportes en lista
- Mapa con ubicación de incidentes
- Cambio de estado:
  - Pendiente
  - En Atención
  - Atendido
- Visualización de detalle de cada reporte

# Conexión con Backend

La aplicación consume una API REST externa desarrollada en NestJS.

Base URL (configurar en services):

http://localhost:3000

En dispositivos físicos debe cambiarse por la IP del servidor:

http://IP-DE-TU-PC:3000

# Estructura del proyecto

lib/
├── models/
│   └── reporte.dart
├── services/
│   └── reporte_service.dart
├── screens/
│   ├── reportar_screen.dart
│   ├── mis_reportes_screen.dart
│   └── serenazgo_screen.dart
└── main.dart

# Pantallas principales

## Reportar incidencia
Permite seleccionar tipo de incidente, obtener ubicación GPS y enviar reporte.

## Mis reportes
Lista los reportes enviados por el usuario con seguimiento de estado.

## Central Serenazgo
Panel para visualizar todos los reportes en mapa y lista, además de actualizar estados.

# Mapa

El sistema utiliza Flutter Map + OpenStreetMap para mostrar:

- Ubicación de reportes
- Marcadores por estado:
  - Pendiente
  - En Atención
  - Atendido

# Instalación

git clone https://github.com/CristhianCB-1109/app-reportes-ciudadanos-flutter.git
cd app-reportes-ciudadanos-flutter
flutter pub get
flutter run

# Permisos necesarios

Android:
- Ubicación precisa (GPS)
- Internet

# Flujo del sistema

Flutter App → API REST → Backend NestJS → PostgreSQL

# Autor

Aplicación móvil desarrollada como parte de un sistema de reportes ciudadanos para gestión de incidencias en tiempo real.
