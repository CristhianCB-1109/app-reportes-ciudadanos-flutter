import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';

import '../../models/reporte.dart';
import '../../services/reporte_service.dart';

class ReportarScreen extends StatefulWidget {
  const ReportarScreen({super.key});

  @override
  State<ReportarScreen> createState() => _ReportarScreenState();
}

class _ReportarScreenState extends State<ReportarScreen> {
  String? incidenciaSeleccionada;

  bool tieneInternet = true;
  bool fotoAdjuntada = false;

  double? latitud;
  double? longitud;

  String direccion = "Obteniendo ubicación...";

  bool loading = false;

  @override
  void initState() {
    super.initState();
    inicializar();
  }

  Future<void> inicializar() async {
    await verificarConexion();
    await obtenerUbicacion();
  }

  Future<void> verificarConexion() async {
    final resultado = await Connectivity().checkConnectivity();

    setState(() {
      tieneInternet = !resultado.contains(ConnectivityResult.none);
    });
  }

  Future<void> obtenerUbicacion() async {
    try {
      bool servicio = await Geolocator.isLocationServiceEnabled();

      if (!servicio) {
        setState(() => direccion = "GPS deshabilitado");
        return;
      }

      LocationPermission permiso = await Geolocator.checkPermission();

      if (permiso == LocationPermission.denied) {
        permiso = await Geolocator.requestPermission();
      }

      Position posicion = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      latitud = posicion.latitude;
      longitud = posicion.longitude;

      if (tieneInternet) {
        try {
          List<Placemark> lugares =
              await placemarkFromCoordinates(latitud!, longitud!);

          final lugar = lugares.first;

          direccion =
              "${lugar.street ?? ''}, ${lugar.locality ?? ''}";
        } catch (_) {
          direccion = "Dirección no disponible";
        }
      }

      setState(() {});
    } catch (_) {
      setState(() {
        direccion = "No fue posible obtener ubicación";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Reportar Incidencia"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Seleccione la incidencia",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                incidenciaCard("Riña", Icons.front_hand),
                incidenciaCard("Alcohol", Icons.local_bar),
                incidenciaCard("Vandalismo", Icons.construction),
                incidenciaCard("Orden Público", Icons.warning),
              ],
            ),

            const SizedBox(height: 30),

            const Text(
              "Ubicación detectada",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),

            const SizedBox(height: 10),

            Card(
              child: ListTile(
                leading: const Icon(Icons.location_on),
                title: Text(
                  tieneInternet ? direccion : "Modo SMS",
                ),
                subtitle: Text(
                  tieneInternet
                      ? "Dirección obtenida automáticamente"
                      : "Lat: ${latitud ?? 0}\nLong: ${longitud ?? 0}",
                ),
              ),
            ),

            const SizedBox(height: 30),

            const Text(
              "Evidencia fotográfica",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),

            const SizedBox(height: 10),

            Card(
              child: ListTile(
                leading: Icon(
                  fotoAdjuntada ? Icons.check_circle : Icons.camera_alt,
                  color: fotoAdjuntada ? Colors.green : Colors.blue,
                ),
                title: Text(
                  fotoAdjuntada ? "Foto adjuntada" : "Sin evidencia",
                ),
              ),
            ),

            const SizedBox(height: 10),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  setState(() => fotoAdjuntada = true);
                },
                icon: const Icon(Icons.camera_alt),
                label: const Text("Simular Foto"),
              ),
            ),

            const SizedBox(height: 40),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: loading ? null : enviarReporte,
                child: loading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : Text(
                        tieneInternet
                            ? "ENVIAR REPORTE"
                            : "ENVIAR SMS",
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget incidenciaCard(String titulo, IconData icono) {
    final seleccionada = incidenciaSeleccionada == titulo;

    return GestureDetector(
      onTap: () {
        setState(() => incidenciaSeleccionada = titulo);
      },
      child: Container(
        width: 160,
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: seleccionada ? Colors.blue.shade100 : Colors.white,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: seleccionada ? Colors.blue : Colors.grey.shade300,
            width: 2,
          ),
        ),
        child: Column(
          children: [
            Icon(icono, size: 40),
            const SizedBox(height: 10),
            Text(titulo, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }

  /// 🚀 ENVÍO REAL AL BACKEND
  Future<void> enviarReporte() async {
    if (incidenciaSeleccionada == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Seleccione una incidencia")),
      );
      return;
    }

    setState(() => loading = true);

    final fecha = DateTime.now().toString().substring(0, 16);

    final reporte = Reporte(
      id: 0,
      usuarioId: 1,
      tipo: incidenciaSeleccionada!,
      direccion: direccion,
      latitud: latitud ?? 0,
      longitud: longitud ?? 0,
      foto: fotoAdjuntada ? "evidencia.jpg" : null,
      estado: "Pendiente",
      fecha: fecha,
    );

    try {
      await ReportesService.crearReporte(reporte);

      if (!mounted) return;

      setState(() => loading = false);

      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text("Reporte Enviado"),
          content: Text(
            "Incidencia: $incidenciaSeleccionada\n"
            "Dirección: $direccion\n"
            "Fecha: $fecha\n"
            "Estado: Pendiente",
          ),
          actions: [
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pop(context);
              },
              child: const Text("Cerrar"),
            ),
          ],
        ),
      );
    } catch (e) {
      setState(() => loading = false);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Error al enviar reporte")),
      );
    }
  }
}