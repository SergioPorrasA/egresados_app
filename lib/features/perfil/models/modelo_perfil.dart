class ModeloExperiencia {
  final String id;
  final String puesto;
  final String empresa;
  final String tipoEmpleo;
  final DateTime fechaInicio;
  final DateTime? fechaFin;
  final String? descripcion;
  final String? logoUrl;

  const ModeloExperiencia({
    required this.id,
    required this.puesto,
    required this.empresa,
    required this.tipoEmpleo,
    required this.fechaInicio,
    this.fechaFin,
    this.descripcion,
    this.logoUrl,
  });

  String get duracion {
    final fin = fechaFin ?? DateTime.now();
    final diferencia = fin.difference(fechaInicio);
    final anios = diferencia.inDays ~/ 365;
    final meses = (diferencia.inDays % 365) ~/ 30;
    
    if (anios > 0 && meses > 0) {
      return '$anios ${anios == 1 ? "AÑO" : "AÑOS"}, $meses ${meses == 1 ? "MES" : "MESES"}';
    } else if (anios > 0) {
      return '$anios ${anios == 1 ? "AÑO" : "AÑOS"}';
    } else {
      return '$meses ${meses == 1 ? "MES" : "MESES"}';
    }
  }

  String get periodo {
    final mesInicio = _nombreMes(fechaInicio.month);
    final anioInicio = fechaInicio.year;
    
    if (fechaFin == null) {
      return '$mesInicio $anioInicio - PRESENTE';
    }
    
    final mesFin = _nombreMes(fechaFin!.month);
    final anioFin = fechaFin!.year;
    return '$mesInicio $anioInicio - $mesFin $anioFin';
  }

  String _nombreMes(int mes) {
    const meses = ['ENE', 'FEB', 'MAR', 'ABR', 'MAY', 'JUN', 
                   'JUL', 'AGO', 'SEP', 'OCT', 'NOV', 'DIC'];
    return meses[mes - 1];
  }
}

class ModeloEducacion {
  final String id;
  final String institucion;
  final String titulo;
  final int? anioGraduacion;
  final String? logoUrl;

  const ModeloEducacion({
    required this.id,
    required this.institucion,
    required this.titulo,
    this.anioGraduacion,
    this.logoUrl,
  });
}

class ModeloPerfil {
  final String id;
  final String nombre;
  final int generacion;
  final String carrera;
  final String puestoActual;
  final String empresaActual;
  final String ubicacion;
  final int conexiones;
  final String descripcion;
  final List<ModeloExperiencia> experiencia;
  final List<ModeloEducacion> educacion;
  final List<String> habilidades;
  final String? fotoUrl;

  const ModeloPerfil({
    required this.id,
    required this.nombre,
    required this.generacion,
    required this.carrera,
    required this.puestoActual,
    required this.empresaActual,
    required this.ubicacion,
    required this.conexiones,
    required this.descripcion,
    required this.experiencia,
    required this.educacion,
    required this.habilidades,
    this.fotoUrl,
  });
}
