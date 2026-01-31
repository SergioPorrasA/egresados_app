class ModeloEvento {
  final String id;
  final String titulo;
  final String descripcion;
  final DateTime fecha;
  final String ubicacion;
  final String imagenUrl;
  final TipoEvento tipo;
  final int asistentes;

  ModeloEvento({
    required this.id,
    required this.titulo,
    required this.descripcion,
    required this.fecha,
    required this.ubicacion,
    required this.imagenUrl,
    required this.tipo,
    this.asistentes = 0,
  });
}

enum TipoEvento {
  networking,
  conferencia,
  taller,
  reunion,
  feria,
}

class ModeloNoticia {
  final String id;
  final String titulo;
  final String resumen;
  final DateTime fecha;
  final String imagenUrl;
  final String categoria;

  ModeloNoticia({
    required this.id,
    required this.titulo,
    required this.resumen,
    required this.fecha,
    required this.imagenUrl,
    required this.categoria,
  });
}

class ModeloEstadistica {
  final String titulo;
  final String valor;
  final String icono;
  final double? cambio;

  ModeloEstadistica({
    required this.titulo,
    required this.valor,
    required this.icono,
    this.cambio,
  });
}
