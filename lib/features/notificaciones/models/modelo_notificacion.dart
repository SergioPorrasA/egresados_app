enum TipoNotificacion {
  vacante,
  postulacion,
  evento,
  contacto,
  mensaje,
  sistema,
}

class ModeloNotificacion {
  final String id;
  final String titulo;
  final String descripcion;
  final TipoNotificacion tipo;
  final DateTime fecha;
  final bool leida;
  final String? accionPrimaria;
  final String? accionSecundaria;
  final String? imagenUrl;

  ModeloNotificacion({
    required this.id,
    required this.titulo,
    required this.descripcion,
    required this.tipo,
    required this.fecha,
    this.leida = false,
    this.accionPrimaria,
    this.accionSecundaria,
    this.imagenUrl,
  });

  ModeloNotificacion copiarCon({
    String? id,
    String? titulo,
    String? descripcion,
    TipoNotificacion? tipo,
    DateTime? fecha,
    bool? leida,
    String? accionPrimaria,
    String? accionSecundaria,
    String? imagenUrl,
  }) {
    return ModeloNotificacion(
      id: id ?? this.id,
      titulo: titulo ?? this.titulo,
      descripcion: descripcion ?? this.descripcion,
      tipo: tipo ?? this.tipo,
      fecha: fecha ?? this.fecha,
      leida: leida ?? this.leida,
      accionPrimaria: accionPrimaria ?? this.accionPrimaria,
      accionSecundaria: accionSecundaria ?? this.accionSecundaria,
      imagenUrl: imagenUrl ?? this.imagenUrl,
    );
  }
}
