import 'package:flutter/material.dart';

import '../../services/reporte_service.dart';
import '../../models/reporte.dart';

class MisReportesScreen extends StatefulWidget {
  const MisReportesScreen({super.key});

  @override
  State<MisReportesScreen> createState() => _MisReportesScreenState();
}

class _MisReportesScreenState extends State<MisReportesScreen> {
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
      setState(() {
        loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Mis Reportes"),
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : reportes.isEmpty
              ? const Center(
                  child: Text("No existen reportes"),
                )
              : ListView.builder(
                  itemCount: reportes.length,
                  itemBuilder: (context, index) {
                    final reporte = reportes[index];

                    return Card(
                      margin: const EdgeInsets.all(10),
                      child: ListTile(
                        leading: Icon(
                          Icons.report,
                          color: obtenerColorEstado(reporte.estado),
                        ),
                        title: Text(reporte.tipo),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(reporte.estado),
                            Text(
                              reporte.direccion,
                              style: const TextStyle(fontSize: 12),
                            ),
                          ],
                        ),
                        trailing: const Icon(Icons.arrow_forward_ios),
                        onTap: () {
                          mostrarDetalleReporte(context, reporte);
                        },
                      ),
                    );
                  },
                ),
    );
  }

  Color obtenerColorEstado(String estado) {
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

  void mostrarDetalleReporte(
    BuildContext context,
    Reporte reporte,
  ) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("Reporte #${reporte.id}"),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("Tipo: ${reporte.tipo}"),
              const SizedBox(height: 10),
              Text("Ubicación:\n${reporte.direccion}"),
              const SizedBox(height: 10),
              Text("Latitud:\n${reporte.latitud}"),
              const SizedBox(height: 10),
              Text("Longitud:\n${reporte.longitud}"),
              const SizedBox(height: 10),
              Text("Evidencia:\n${reporte.foto ?? 'Sin evidencia'}"),
              const SizedBox(height: 10),
              Text("Fecha:\n${reporte.fecha}"),
              const SizedBox(height: 20),

              const Text(
                "Seguimiento",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),

              const SizedBox(height: 15),

              seguimientoItem("Pendiente", reporte.estado),
              seguimientoItem("En Atención", reporte.estado),
              seguimientoItem("Atendido", reporte.estado),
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

  Widget seguimientoItem(
    String etapa,
    String estadoActual,
  ) {
    bool completado = false;

    if (estadoActual == "Pendiente") {
      completado = etapa == "Pendiente";
    }

    if (estadoActual == "En Atención") {
      completado =
          etapa == "Pendiente" || etapa == "En Atención";
    }

    if (estadoActual == "Atendido") {
      completado = true;
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Icon(
            completado
                ? Icons.check_circle
                : Icons.radio_button_unchecked,
            color: completado ? Colors.green : Colors.grey,
          ),
          const SizedBox(width: 10),
          Text(etapa),
        ],
      ),
    );
  }
}