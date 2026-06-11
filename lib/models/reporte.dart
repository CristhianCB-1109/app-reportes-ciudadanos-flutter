class Reporte {
  final int id;
  final int usuarioId;

  final String tipo;
  final String direccion;

  final double latitud;
  final double longitud;

  final String? foto;

  String estado;

  final String? fecha;

  Reporte({
    required this.id,
    required this.usuarioId,
    required this.tipo,
    required this.direccion,
    required this.latitud,
    required this.longitud,
    this.foto,
    required this.estado,
    this.fecha,
  });

  factory Reporte.fromJson(Map<String, dynamic> json) {
    return Reporte(
      id: json["id"],
      usuarioId: json["usuario_id"] ?? 0,
      tipo: json["tipo"] ?? json["tipo_incidencia"] ?? "",
      direccion: json["direccion"] ?? "",
      latitud: (json["latitud"] ?? 0).toDouble(),
      longitud: (json["longitud"] ?? 0).toDouble(),
      foto: json["foto"],
      estado: json["estado"] ?? "Pendiente",
      fecha: json["fecha"],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "usuario_id": usuarioId,
      "tipo_incidencia": tipo,
      "direccion": direccion,
      "latitud": latitud,
      "longitud": longitud,
      "foto": foto,
    };
  }
}