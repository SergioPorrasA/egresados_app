import 'package:flutter/material.dart';
import '../../../core/theme/app_colores.dart';
import '../models/modelo_perfil.dart';
import '../widgets/tarjeta_experiencia.dart';
import '../widgets/tarjeta_educacion.dart';
import '../widgets/chip_habilidad.dart';

class VistaPerfil extends StatelessWidget {
  const VistaPerfil({super.key});

  ModeloPerfil get _perfilUsuario => ModeloPerfil(
    id: '1',
    nombre: 'Marcus Sterling',
    generacion: 2018,
    carrera: 'Lic. en Ciencias de la Computación',
    puestoActual: 'Ingeniero de Software Senior',
    empresaActual: 'TechCorp',
    ubicacion: 'San Francisco, CA',
    conexiones: 500,
    descripcion: 'Ingeniero de software apasionado con más de 6 años de experiencia en la creación de aplicaciones web escalables. Egresado universitario orgulloso y activo en mentorías y redes tecnológicas. Enfocado en sistemas distribuidos y rendimiento frontend.',
    fotoUrl: 'https://i.pravatar.cc/150?img=68',
    experiencia: [
      ModeloExperiencia(
        id: '1',
        puesto: 'Ingeniero de Software Senior',
        empresa: 'TechCorp',
        tipoEmpleo: 'Tiempo completo',
        fechaInicio: DateTime(2021, 1),
        fechaFin: null,
        descripcion: 'Liderando el equipo central de API. Reducción de latencia en un 60% mediante estrategias de cache con Go y Redis.',
      ),
      ModeloExperiencia(
        id: '2',
        puesto: 'Ingeniero de Software',
        empresa: 'InnovateX',
        tipoEmpleo: 'Tiempo completo',
        fechaInicio: DateTime(2019, 6),
        fechaFin: DateTime(2020, 12),
        descripcion: 'Desarrollo de interfaces responsivas en React para tableros de visualización de datos.',
      ),
    ],
    educacion: [
      ModeloEducacion(
        id: '1',
        institucion: 'Instituto Tecnologico de Oaxaca',
        titulo: 'Ingenieria en Sistemas Computacionales',
        anioGraduacion: 2018,
      ),
    ],
    habilidades: [
      'TypeScript',
      'React.js',
      'Go (Golang)',
      'Cloud & AWS',
      'Diseño de Sistemas',
      'Metodologías Agile',
    ],
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColores.background,
      body: SingleChildScrollView(
        child: Column(
          children: [
            _construirHeader(context),
            _construirInfoPrincipal(),
            _construirBotones(),
            _construirSeccionDatosPersonales(),
            _construirSeccionExperiencia(),
            _construirSeccionEducacion(),
            _construirSeccionHabilidades(),
            const SizedBox(height: 100), // Espacio para la barra de navegación
          ],
        ),
      ),
    );
  }

  Widget _construirHeader(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: AppColores.primary,
      ),
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            // Título superior
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Text(
                'PERFIL DEL EGRESADO',
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.8),
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.2,
                ),
              ),
            ),
            // Área de foto
            Container(
              width: double.infinity,
              height: 120,
              alignment: Alignment.center,
              child: Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 3),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.2),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: ClipOval(
                  child: _perfilUsuario.fotoUrl != null
                      ? Image.network(
                          _perfilUsuario.fotoUrl!,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) => 
                              _construirAvatarPorDefecto(),
                        )
                      : _construirAvatarPorDefecto(),
                ),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _construirAvatarPorDefecto() {
    return Container(
      color: AppColores.primary.withValues(alpha: 0.3),
      child: const Icon(
        Icons.person,
        size: 50,
        color: Colors.white,
      ),
    );
  }

  Widget _construirInfoPrincipal() {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Text(
            _perfilUsuario.nombre,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppColores.textPrimary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Generación ${_perfilUsuario.generacion} • ${_perfilUsuario.carrera}',
            style: TextStyle(
              fontSize: 13,
              color: AppColores.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            '${_perfilUsuario.puestoActual} en ${_perfilUsuario.empresaActual}',
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: AppColores.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.location_on_outlined,
                size: 16,
                color: AppColores.textSecondary,
              ),
              const SizedBox(width: 4),
              Text(
                _perfilUsuario.ubicacion,
                style: TextStyle(
                  fontSize: 13,
                  color: AppColores.textSecondary,
                ),
              ),
              const SizedBox(width: 16),
              Icon(
                Icons.people_outline,
                size: 16,
                color: AppColores.textSecondary,
              ),
              const SizedBox(width: 4),
              Text(
                '+${_perfilUsuario.conexiones} conexiones',
                style: TextStyle(
                  fontSize: 13,
                  color: AppColores.textSecondary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _construirBotones() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          Expanded(
            child: ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.person_add_alt_1, size: 18),
              label: const Text('Conectar'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColores.navActive,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColores.textPrimary,
                padding: const EdgeInsets.symmetric(vertical: 12),
                side: BorderSide(color: Colors.grey.shade300),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text('Editar Perfil'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _construirSeccionDatosPersonales() {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Datos Personales',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColores.textPrimary,
                ),
              ),
              Icon(
                Icons.tune,
                size: 20,
                color: AppColores.textSecondary,
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            _perfilUsuario.descripcion,
            style: TextStyle(
              fontSize: 13,
              color: AppColores.textSecondary,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _construirSeccionExperiencia() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Experiencia laboral',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColores.textPrimary,
                ),
              ),
              Icon(
                Icons.add,
                size: 20,
                color: AppColores.textSecondary,
              ),
            ],
          ),
          const SizedBox(height: 16),
          ..._perfilUsuario.experiencia.map(
            (exp) => TarjetaExperiencia(experiencia: exp),
          ),
        ],
      ),
    );
  }

  Widget _construirSeccionEducacion() {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Educación',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppColores.textPrimary,
            ),
          ),
          const SizedBox(height: 16),
          ..._perfilUsuario.educacion.map(
            (edu) => TarjetaEducacion(educacion: edu),
          ),
        ],
      ),
    );
  }

  Widget _construirSeccionHabilidades() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Habilidades',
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
            children: _perfilUsuario.habilidades.map(
              (hab) => ChipHabilidad(habilidad: hab),
            ).toList(),
          ),
        ],
      ),
    );
  }
}
