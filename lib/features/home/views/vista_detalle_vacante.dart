import 'package:flutter/material.dart';
import '../../../core/theme/app_colores.dart';
import '../models/modelo_empleo.dart';

class VistaDetalleVacante extends StatelessWidget {
  final ModeloEmpleo empleo;

  const VistaDetalleVacante({
    super.key,
    required this.empleo,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColores.background,
      appBar: _construirAppBar(context),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (empleo.fechaPostulacion != null) _construirBannerPostulacion(),
            _construirInfoPrincipal(),
            _construirEtiquetas(),
            const SizedBox(height: 24),
            _construirSeccionDescripcion(),
            if (empleo.requisitos != null && empleo.requisitos!.isNotEmpty)
              _construirSeccionRequisitos(),
            if (empleo.beneficios != null && empleo.beneficios!.isNotEmpty)
              _construirSeccionBeneficios(),
            _construirSeccionUbicacion(),
            const SizedBox(height: 100),
          ],
        ),
      ),
      bottomNavigationBar: _construirBotonPostular(),
    );
  }

  PreferredSizeWidget _construirAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios, color: AppColores.textPrimary),
        onPressed: () => Navigator.of(context).pop(),
      ),
      title: const Text(
        'Detalle de la Vacante',
        style: TextStyle(
          color: AppColores.textPrimary,
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
      centerTitle: true,
      actions: [
        IconButton(
          icon: const Icon(Icons.ios_share, color: AppColores.textSecondary),
          onPressed: () {},
        ),
      ],
    );
  }

  Widget _construirBannerPostulacion() {
    final fecha = empleo.fechaPostulacion!;
    final dia = fecha.day.toString().padLeft(2, '0');
    final mes = _nombreMes(fecha.month);
    final anio = fecha.year;
    
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: AppColores.tagGreen.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(
            Icons.check_circle_outline,
            color: AppColores.tagGreen,
            size: 20,
          ),
          const SizedBox(width: 8),
          Text(
            'Postulacion enviada el $dia de $mes, $anio',
            style: TextStyle(
              color: AppColores.tagGreenText,
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  String _nombreMes(int mes) {
    const meses = ['ene', 'feb', 'mar', 'abr', 'may', 'jun', 
                   'jul', 'ago', 'sep', 'oct', 'nov', 'dic'];
    return meses[mes - 1];
  }

  Widget _construirInfoPrincipal() {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          // Logo de la empresa
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              color: AppColores.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(
                empleo.logoUrl,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Icon(
                  Icons.business,
                  color: AppColores.primary,
                  size: 32,
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          // Titulo
          Text(
            empleo.titulo,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColores.textPrimary,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          // Empresa y verificacion
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                empleo.empresa,
                style: TextStyle(
                  fontSize: 14,
                  color: AppColores.navActive,
                  fontWeight: FontWeight.w500,
                ),
              ),
              if (empleo.empresaVerificada == true) ...[
                const SizedBox(width: 4),
                Icon(
                  Icons.verified,
                  color: AppColores.navActive,
                  size: 16,
                ),
              ],
            ],
          ),
          const SizedBox(height: 4),
          // Ubicacion
          Text(
            empleo.ubicacion,
            style: TextStyle(
              fontSize: 13,
              color: AppColores.textSecondary,
            ),
          ),
          const SizedBox(height: 16),
          // Boton ver perfil empresa
          OutlinedButton(
            onPressed: () {},
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColores.textPrimary,
              side: BorderSide(color: Colors.grey.shade300),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            ),
            child: const Text(
              'Ver Perfil de Empresa',
              style: TextStyle(fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }

  Widget _construirEtiquetas() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _construirChipInfo(Icons.schedule, _obtenerTipoEmpleo()),
          const SizedBox(width: 12),
          _construirChipInfo(Icons.euro, '${empleo.salarioMin} - ${empleo.salarioMax}'),
        ],
      ),
    );
  }

  String _obtenerTipoEmpleo() {
    for (var etiqueta in empleo.etiquetas) {
      if (etiqueta.tipo == TipoEtiquetaEmpleo.tiempoCompleto) {
        return 'Tiempo completo';
      } else if (etiqueta.tipo == TipoEtiquetaEmpleo.mediaTiempo) {
        return 'Media tiempo';
      }
    }
    return 'Tiempo completo';
  }

  Widget _construirChipInfo(IconData icono, String texto) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icono, size: 16, color: AppColores.textSecondary),
          const SizedBox(width: 6),
          Text(
            texto,
            style: TextStyle(
              fontSize: 12,
              color: AppColores.textPrimary,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _construirSeccionDescripcion() {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.access_time, size: 14, color: AppColores.textSecondary),
              const SizedBox(width: 6),
              Text(
                empleo.tiempoPublicacion,
                style: TextStyle(
                  fontSize: 12,
                  color: AppColores.textSecondary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Text(
            'Descripcion del puesto',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppColores.textPrimary,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            empleo.descripcion ?? 'Buscamos un ${empleo.titulo} con vision de futuro para unirse a nuestro nucleo de ingenieria. Desempenaras un papel fundamental en la arquitectura de la proxima generacion de nuestra plataforma global, centrandote en sistemas de alta concurrencia y experiencias de usuario excepcionales.',
            style: TextStyle(
              fontSize: 14,
              color: AppColores.textSecondary,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _construirSeccionRequisitos() {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Requisitos',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppColores.textPrimary,
            ),
          ),
          const SizedBox(height: 12),
          ...empleo.requisitos!.map((req) => _construirItemRequisito(req)),
        ],
      ),
    );
  }

  Widget _construirItemRequisito(String requisito) {
    IconData icono;
    if (requisito.toLowerCase().contains('disenar') || 
        requisito.toLowerCase().contains('implementar')) {
      icono = Icons.code;
    } else if (requisito.toLowerCase().contains('mentor') || 
               requisito.toLowerCase().contains('liderazgo')) {
      icono = Icons.people;
    } else {
      icono = Icons.speed;
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icono, size: 18, color: AppColores.primary),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              requisito,
              style: TextStyle(
                fontSize: 13,
                color: AppColores.textSecondary,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _construirSeccionBeneficios() {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Beneficios',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppColores.textPrimary,
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: empleo.beneficios!.map((beneficio) => 
              _construirChipBeneficio(beneficio)
            ).toList(),
          ),
        ],
      ),
    );
  }

  Widget _construirChipBeneficio(String beneficio) {
    IconData icono;
    Color color;
    
    if (beneficio.toLowerCase().contains('medico') || 
        beneficio.toLowerCase().contains('salud')) {
      icono = Icons.medical_services_outlined;
      color = AppColores.tagGreen;
    } else if (beneficio.toLowerCase().contains('teletrabajo') || 
               beneficio.toLowerCase().contains('remoto')) {
      icono = Icons.laptop_mac;
      color = AppColores.tagBlue;
    } else if (beneficio.toLowerCase().contains('gimnasio') || 
               beneficio.toLowerCase().contains('deporte')) {
      icono = Icons.fitness_center;
      color = AppColores.tagOrange;
    } else if (beneficio.toLowerCase().contains('formacion') || 
               beneficio.toLowerCase().contains('capacitacion')) {
      icono = Icons.school_outlined;
      color = AppColores.tagPurple;
    } else {
      icono = Icons.check_circle_outline;
      color = AppColores.primary;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icono, size: 16, color: color),
          const SizedBox(width: 8),
          Text(
            beneficio,
            style: TextStyle(
              fontSize: 12,
              color: AppColores.textPrimary,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _construirSeccionUbicacion() {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Ubicacion',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColores.textPrimary,
                ),
              ),
              TextButton(
                onPressed: () {},
                child: Text(
                  'Ver en mapa',
                  style: TextStyle(
                    fontSize: 13,
                    color: AppColores.tagGreen,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Container(
            height: 120,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(12),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Stack(
                children: [
                  // Placeholder de mapa
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.green.shade100,
                          Colors.green.shade50,
                        ],
                      ),
                    ),
                  ),
                  // Marcador de ubicacion
                  Center(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.1),
                            blurRadius: 4,
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            empleo.empresa,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: AppColores.textPrimary,
                            ),
                          ),
                          const SizedBox(width: 4),
                          Icon(
                            Icons.location_on,
                            size: 14,
                            color: AppColores.navActive,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _construirBotonPostular() {
    final yaPostulado = empleo.fechaPostulacion != null;
    
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(12),
              ),
              child: IconButton(
                icon: Icon(
                  yaPostulado ? Icons.bookmark : Icons.bookmark_border,
                  color: yaPostulado ? AppColores.navActive : AppColores.textSecondary,
                ),
                onPressed: () {},
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ElevatedButton(
                onPressed: yaPostulado ? null : () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: yaPostulado 
                      ? Colors.grey.shade300 
                      : AppColores.navActive,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  disabledBackgroundColor: Colors.grey.shade300,
                ),
                child: Text(
                  yaPostulado ? 'Ya postulado' : 'Postularme ahora',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: yaPostulado ? AppColores.textSecondary : Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
