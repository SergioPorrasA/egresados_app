enum TipoContacto {
  egresado,
  mentor,
  reclutador,
}

class ModeloConversacion {
  final String id;
  final String nombre;
  final String cargo;
  final String empresa;
  final String ultimoMensaje;
  final DateTime fechaUltimoMensaje;
  final bool noLeido;
  final bool archivado;
  final TipoContacto tipoContacto;
  final String? imagenUrl;
  final String? iniciales;

  const ModeloConversacion({
    required this.id,
    required this.nombre,
    required this.cargo,
    required this.empresa,
    required this.ultimoMensaje,
    required this.fechaUltimoMensaje,
    this.noLeido = false,
    this.archivado = false,
    this.tipoContacto = TipoContacto.egresado,
    this.imagenUrl,
    this.iniciales,
  });

  ModeloConversacion copiarCon({
    String? id,
    String? nombre,
    String? cargo,
    String? empresa,
    String? ultimoMensaje,
    DateTime? fechaUltimoMensaje,
    bool? noLeido,
    bool? archivado,
    TipoContacto? tipoContacto,
    String? imagenUrl,
    String? iniciales,
  }) {
    return ModeloConversacion(
      id: id ?? this.id,
      nombre: nombre ?? this.nombre,
      cargo: cargo ?? this.cargo,
      empresa: empresa ?? this.empresa,
      ultimoMensaje: ultimoMensaje ?? this.ultimoMensaje,
      fechaUltimoMensaje: fechaUltimoMensaje ?? this.fechaUltimoMensaje,
      noLeido: noLeido ?? this.noLeido,
      archivado: archivado ?? this.archivado,
      tipoContacto: tipoContacto ?? this.tipoContacto,
      imagenUrl: imagenUrl ?? this.imagenUrl,
      iniciales: iniciales ?? this.iniciales,
    );
  }

  String get inicialesGeneradas {
    if (iniciales != null) return iniciales!;
    final partes = nombre.split(' ');
    if (partes.length >= 2) {
      return '${partes[0][0]}${partes[1][0]}'.toUpperCase();
    }
    return nombre.substring(0, 2).toUpperCase();
  }
}
