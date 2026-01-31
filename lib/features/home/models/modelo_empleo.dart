class ModeloEmpleo {
  final String id;
  final String titulo;
  final String empresa;
  final String ubicacion;
  final String logoUrl;
  final String salarioMin;
  final String salarioMax;
  final List<EtiquetaEmpleo> etiquetas;
  final int egresadosTrabajando;
  final bool tieneReferencia;
  final DateTime fechaPublicacion;
  final String? descripcion;
  final List<String>? requisitos;
  final List<String>? beneficios;
  final DateTime? fechaPostulacion;
  final bool? empresaVerificada;

  ModeloEmpleo({
    required this.id,
    required this.titulo,
    required this.empresa,
    required this.ubicacion,
    required this.logoUrl,
    required this.salarioMin,
    required this.salarioMax,
    required this.etiquetas,
    this.egresadosTrabajando = 0,
    this.tieneReferencia = false,
    required this.fechaPublicacion,
    this.descripcion,
    this.requisitos,
    this.beneficios,
    this.fechaPostulacion,
    this.empresaVerificada,
  });

  String get tiempoPublicacion {
    final diferencia = DateTime.now().difference(fechaPublicacion);
    if (diferencia.inDays > 0) {
      return 'Publicado hace ${diferencia.inDays}d';
    } else if (diferencia.inHours > 0) {
      return 'Publicado hace ${diferencia.inHours}h';
    } else {
      return 'Publicado recientemente';
    }
  }
}

class EtiquetaEmpleo {
  final String texto;
  final TipoEtiquetaEmpleo tipo;

  EtiquetaEmpleo({required this.texto, required this.tipo});
}

enum TipoEtiquetaEmpleo {
  abierta,
  tiempoCompleto,
  mediaTiempo,
  remoto,
  hibrido,
  ultimosDias,
  referencia,
}
