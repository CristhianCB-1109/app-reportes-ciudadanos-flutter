import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import '../../services/reporte_service.dart';
import '../../models/reporte.dart';

class SerenazgoScreen extends StatefulWidget {
  const SerenazgoScreen({super.key});

  @override
  State<SerenazgoScreen> createState() => _SerenazgoScreenState();
}

class _SerenazgoScreenState extends State<SerenazgoScreen> {
  final MapController mapController = MapController();

  List<Reporte> reportes = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    cargarReportes();
  }

  Future<void> cargarReportes() async {
    try {
      final data = await ReportesService.obtenerReportes();

      setState(() {
        reportes = data;
        loading = false;
      });
    } catch (e) {
      setState(() => loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final pendientes =
        reportes.where((r) => r.estado == "Pendiente").length;

    final enAtencion =
        reportes.where((r) => r.estado == "En Atención").length;

    final atendidos =
        reportes.where((r) => r.estado == "Atendido").length;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Central Serenazgo"),
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                /// 🗺️ MAPA
                SizedBox(
                  height: 250,
                  child: FlutterMap(
                    mapController: mapController,
                    options: MapOptions(
                      initialCenter:
                          LatLng(-18.0146, -70.2536),
                      initialZoom: 13,
                    ),
                    children: [
                      TileLayer(
                        urlTemplate:
                            "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
                        userAgentPackageName: 'com.example.app',
                      ),
                      MarkerLayer(
                        markers: reportes.map((r) {
                          return Marker(
                            width: 40,
                            height: 40,
                            point: LatLng(
                                r.latitud, r.longitud),
                            child: Icon(
                              Icons.location_on,
                              color: colorEstado(r.estado),
                              size: 35,
                            ),
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                ),

                /// 📊 ESTADÍSTICAS
                Container(
                  padding: const EdgeInsets.all(15),
                  child: Row(
                    children: [
                      Expanded(
                        child: estadisticaCard(
                          "Pendientes",
                          pendientes.toString(),
                          Colors.orange,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: estadisticaCard(
                          "En Atención",
                          enAtencion.toString(),
                          Colors.blue,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: estadisticaCard(
                          "Atendidos",
                          atendidos.toString(),
                          Colors.green,
                        ),
                      ),
                    ],
                  ),
                ),

                /// 📋 LISTA
                Expanded(
                  child: reportes.isEmpty
                      ? const Center(
                          child: Text("No existen reportes"),
                        )
                      : ListView.builder(
                          itemCount: reportes.length,
                          itemBuilder: (context, index) {
                            final reporte = reportes[index];

                            return Card(
                              margin: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 5,
                              ),
                              child: ListTile(
                                leading: Icon(
                                  Icons.report,
                                  color:
                                      colorEstado(reporte.estado),
                                ),
                                title: Text(reporte.tipo),
                                subtitle:
                                    Text(reporte.direccion),
                                trailing:
                                    Text(reporte.estado),
                                onTap: () =>
                                    mostrarDetalle(reporte),
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
    );
  }

  Widget estadisticaCard(
    String titulo,
    String valor,
    Color color,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Text(
              valor,
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            Text(titulo),
          ],
        ),
      ),
    );
  }

  Color colorEstado(String estado) {
    switch (estado) {
      case "Pendiente":
        return Colors.orange;
      case "En Atención":
        return Colors.blue;
      case "Atendido":
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  /// 📌 DETALLE + CAMBIO DE ESTADO REAL
  void mostrarDetalle(Reporte reporte) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("Reporte #${reporte.id}"),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("Tipo: ${reporte.tipo}"),
              const SizedBox(height: 10),
              Text("Dirección:\n${reporte.direccion}"),
              const SizedBox(height: 10),
              Text("Latitud: ${reporte.latitud}"),
              const SizedBox(height: 10),
              Text("Longitud: ${reporte.longitud}"),
              const SizedBox(height: 10),
              Text("Estado actual: ${reporte.estado}"),
              const SizedBox(height: 20),

              const Text(
                "Cambiar Estado",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              ElevatedButton(
                onPressed: () =>
                    actualizarEstado(reporte, "Pendiente"),
                child: const Text("Pendiente"),
              ),
              ElevatedButton(
                onPressed: () =>
                    actualizarEstado(reporte, "En Atención"),
                child: const Text("En Atención"),
              ),
              ElevatedButton(
                onPressed: () =>
                    actualizarEstado(reporte, "Atendido"),
                child: const Text("Atendido"),
              ),
            ],
          ),
        ),
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cerrar"),
          ),
        ],
      ),
    );
  }

  /// 🔥 PATCH REAL AL BACKEND
  Future<void> actualizarEstado(
    Reporte reporte,
    String nuevoEstado,
  ) async {
    try {
      await ReportesService.actualizarEstado(
        reporte.id,
        nuevoEstado,
      );

      setState(() {
        reporte.estado = nuevoEstado;
      });

      Navigator.pop(context);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content:
              Text("Estado actualizado a $nuevoEstado"),
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Error al actualizar estado"),
        ),
      );
    }
  }
}