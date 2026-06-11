import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/reporte.dart';

class ReportesService {
  static const String baseUrl = "http://localhost:3000";


  static Future<List<Reporte>> obtenerReportes() async {
    final response =
        await http.get(Uri.parse("$baseUrl/reportes"));

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);

      return data.map((e) => Reporte.fromJson(e)).toList();
    } else {
      throw Exception("Error al obtener reportes");
    }
  }

  static Future<void> crearReporte(Reporte reporte) async {
    final response = await http.post(
      Uri.parse("$baseUrl/reportes"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(reporte.toJson()),
    );

    if (response.statusCode != 201) {
      throw Exception("Error al crear reporte");
    }
  }

  static Future<void> actualizarEstado(
    int id,
    String estado,
  ) async {
    final response = await http.patch(
      Uri.parse("$baseUrl/reportes/$id/estado"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "reporte_id": id,
        "estado": estado,
      }),
    );

    if (response.statusCode != 200) {
      throw Exception("Error al actualizar estado");
    }
  }
}