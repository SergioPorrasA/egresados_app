import 'package:flutter/material.dart';
import '../../../core/theme/app_colores.dart';
import '../models/modelo_empleo.dart';

class TarjetaEmpleo extends StatelessWidget {
  final ModeloEmpleo empleo;
  final VoidCallback? alPresionar;

  const TarjetaEmpleo({
    super.key,
    required this.empleo,
    this.alPresionar,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: alPresionar,
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _construirLogoEmpresa(),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            empleo.titulo,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: AppColores.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${empleo.empresa} • ${empleo.ubicacion}',
                            style: const TextStyle(
                              fontSize: 13,
                              color: AppColores.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  'Sueldo: ${empleo.salarioMin} - ${empleo.salarioMax}',
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: AppColores.textPrimary,
                  ),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: empleo.etiquetas.map((etiqueta) => _construirEtiqueta(etiqueta)).toList(),
                ),
                if (empleo.egresadosTrabajando > 0 || empleo.tieneReferencia) ...[
                  const SizedBox(height: 12),
                  _construirPie(),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _construirLogoEmpresa() {
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        color: _obtenerColorFondoLogo(),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Center(
        child: Text(
          empleo.empresa.substring(0, 1).toUpperCase(),
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: _obtenerColorTextoLogo(),
          ),
        ),
      ),
    );
  }

  Color _obtenerColorFondoLogo() {
    final colores = [
      const Color(0xFFDBEAFE),
      const Color(0xFFDCFCE7),
      const Color(0xFFFFF7ED),
      const Color(0xFFF3E8FF),
      const Color(0xFFFEE2E2),
    ];
    return colores[empleo.empresa.length % colores.length];
  }

  Color _obtenerColorTextoLogo() {
    final colores = [
      const Color(0xFF2563EB),
      const Color(0xFF16A34A),
      const Color(0xFFEA580C),
      const Color(0xFF9333EA),
      const Color(0xFFDC2626),
    ];
    return colores[empleo.empresa.length % colores.length];
  }

  Widget _construirEtiqueta(EtiquetaEmpleo etiqueta) {
    Color colorFondo;
    Color colorTexto;

    switch (etiqueta.tipo) {
      case TipoEtiquetaEmpleo.abierta:
        colorFondo = AppColores.tagGreen;
        colorTexto = AppColores.tagGreenText;
        break;
      case TipoEtiquetaEmpleo.tiempoCompleto:
      case TipoEtiquetaEmpleo.mediaTiempo:
        colorFondo = AppColores.tagBlue;
        colorTexto = AppColores.tagBlueText;
        break;
      case TipoEtiquetaEmpleo.ultimosDias:
        colorFondo = AppColores.tagOrange;
        colorTexto = AppColores.tagOrangeText;
        break;
      case TipoEtiquetaEmpleo.remoto:
      case TipoEtiquetaEmpleo.hibrido:
        colorFondo = AppColores.tagBlue;
        colorTexto = AppColores.tagBlueText;
        break;
      case TipoEtiquetaEmpleo.referencia:
        colorFondo = AppColores.tagPurple;
        colorTexto = AppColores.tagPurpleText;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: colorFondo,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        etiqueta.texto,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: colorTexto,
        ),
      ),
    );
  }

  Widget _construirPie() {
    if (empleo.tieneReferencia) {
      return Row(
        children: [
          Icon(
            Icons.person_outline,
            size: 16,
            color: AppColores.textSecondary.withValues(alpha: 0.7),
          ),
          const SizedBox(width: 4),
          Text(
            'Referido por un egresado',
            style: TextStyle(
              fontSize: 12,
              color: AppColores.textSecondary.withValues(alpha: 0.8),
            ),
          ),
        ],
      );
    }
    
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(2),
          decoration: BoxDecoration(
            color: AppColores.tagGreen,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const CircleAvatar(
                radius: 8,
                backgroundColor: Color(0xFF16A34A),
                child: Icon(Icons.person, size: 10, color: Colors.white),
              ),
              if (empleo.egresadosTrabajando > 1) ...[
                const SizedBox(width: 2),
                CircleAvatar(
                  radius: 8,
                  backgroundColor: Colors.grey.shade400,
                  child: const Icon(Icons.person, size: 10, color: Colors.white),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(width: 8),
        Text(
          '${empleo.egresadosTrabajando} egresados trabajan aquí',
          style: const TextStyle(
            fontSize: 12,
            color: AppColores.tagGreenText,
          ),
        ),
      ],
    );
  }
}
