import 'package:flutter/material.dart';
import '../../../core/theme/app_colores.dart';
import '../models/modelos_inicio.dart';
import '../widgets/tarjeta_estadistica.dart';
import '../widgets/tarjeta_evento.dart';
import '../widgets/tarjeta_acceso_rapido.dart';
import '../widgets/tarjeta_noticia.dart';

class VistaDashboard extends StatefulWidget {
  const VistaDashboard({super.key});

  @override
  State<VistaDashboard> createState() => _VistaDashboardState();
}

class _VistaDashboardState extends State<VistaDashboard> {
  final String _nombreUsuario = 'María García';
  final String _carrera = 'Ing. en Sistemas Computacionales';
  final String _generacion = '2020';

  final List<ModeloEvento> _eventosProximos = [
    ModeloEvento(
      id: '1',
      titulo: 'Networking: Conecta con líderes de la industria tech',
      descripcion: 'Evento de networking con empresas de tecnología',
      fecha: DateTime.now().add(const Duration(days: 5)),
      ubicacion: 'Auditorio Central ITO',
      imagenUrl: '',
      tipo: TipoEvento.networking,
      asistentes: 45,
    ),
    ModeloEvento(
      id: '2',
      titulo: 'Conferencia: El futuro de la IA en México',
      descripcion: 'Conferencia magistral sobre inteligencia artificial',
      fecha: DateTime.now().add(const Duration(days: 12)),
      ubicacion: 'Virtual - Zoom',
      imagenUrl: '',
      tipo: TipoEvento.conferencia,
      asistentes: 128,
    ),
    ModeloEvento(
      id: '3',
      titulo: 'Taller: Desarrollo de Apps con Flutter',
      descripcion: 'Taller práctico de desarrollo móvil',
      fecha: DateTime.now().add(const Duration(days: 20)),
      ubicacion: 'Lab. de Cómputo 3',
      imagenUrl: '',
      tipo: TipoEvento.taller,
      asistentes: 25,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColores.background,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // AppBar
            SliverToBoxAdapter(
              child: _construirAppBar(),
            ),
            // Contenido
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  const SizedBox(height: 20),
                  _construirSaludoBienvenida(),
                  const SizedBox(height: 24),
                  _construirEstadisticas(),
                  const SizedBox(height: 24),
                  _construirAccesosRapidos(),
                  const SizedBox(height: 24),
                  _construirSeccionEventos(),
                  const SizedBox(height: 24),
                  _construirSeccionNoticias(),
                  const SizedBox(height: 24),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _construirAppBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: AppColores.primary,
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Center(
              child: Icon(
                Icons.school,
                color: Colors.white,
                size: 20,
              ),
            ),
          ),
          const SizedBox(width: 10),
          const Text(
            'AlumniConnect',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColores.primary,
            ),
          ),
          const Spacer(),
          IconButton(
            onPressed: () {},
            icon: Stack(
              children: [
                const Icon(
                  Icons.notifications_outlined,
                  color: AppColores.primary,
                ),
                Positioned(
                  right: 0,
                  top: 0,
                  child: Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(
                      color: Color(0xFFEF4444),
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 4),
          const CircleAvatar(
            radius: 18,
            backgroundImage: NetworkImage(
              'https://i.pravatar.cc/150?img=47',
            ),
          ),
        ],
      ),
    );
  }

  Widget _construirSaludoBienvenida() {
    final hora = DateTime.now().hour;
    String saludo;
    IconData iconoSaludo;
    
    if (hora >= 5 && hora < 12) {
      saludo = 'Buenos días';
      iconoSaludo = Icons.wb_sunny_outlined;
    } else if (hora >= 12 && hora < 19) {
      saludo = 'Buenas tardes';
      iconoSaludo = Icons.wb_sunny;
    } else {
      saludo = 'Buenas noches';
      iconoSaludo = Icons.nightlight_round;
    }

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColores.primary,
            AppColores.primary.withValues(alpha: 0.85),
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColores.primary.withValues(alpha: 0.3),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                iconoSaludo,
                color: Colors.white.withValues(alpha: 0.9),
                size: 20,
              ),
              const SizedBox(width: 8),
              Text(
                saludo,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.white.withValues(alpha: 0.9),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            '¡Hola, ${_nombreUsuario.split(' ')[0]}!',
            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.school_outlined,
                  color: Colors.white,
                  size: 14,
                ),
                const SizedBox(width: 6),
                Text(
                  '$_carrera · Gen $_generacion',
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.verified_outlined,
                        color: Colors.white,
                        size: 18,
                      ),
                      SizedBox(width: 8),
                      Text(
                        'Perfil verificado',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.qr_code,
                  color: Colors.white,
                  size: 20,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _construirEstadisticas() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Tu actividad',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColores.textPrimary,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: TarjetaEstadistica(
                titulo: 'Conexiones',
                valor: '156',
                icono: Icons.people_outline,
                colorIcono: const Color(0xFF6366F1),
                cambio: 12,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: TarjetaEstadistica(
                titulo: 'Vistas perfil',
                valor: '48',
                icono: Icons.visibility_outlined,
                colorIcono: const Color(0xFF0EA5E9),
                cambio: 8,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: TarjetaEstadistica(
                titulo: 'Empleos guardados',
                valor: '12',
                icono: Icons.bookmark_outline,
                colorIcono: const Color(0xFFF59E0B),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: TarjetaEstadistica(
                titulo: 'Postulaciones',
                valor: '5',
                icono: Icons.send_outlined,
                colorIcono: const Color(0xFF10B981),
                cambio: 25,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _construirAccesosRapidos() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Accesos rápidos',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColores.textPrimary,
          ),
        ),
        const SizedBox(height: 12),
        GridView.count(
          crossAxisCount: 4,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 0.75,
          children: [
            TarjetaAccesoRapido(
              titulo: 'Empleos',
              icono: Icons.work_outline,
              colorFondo: AppColores.tagBlue,
              colorIcono: AppColores.tagBlueText,
              badge: '248',
              alPresionar: () {},
            ),
            TarjetaAccesoRapido(
              titulo: 'Directorio',
              icono: Icons.contacts_outlined,
              colorFondo: AppColores.tagPurple,
              colorIcono: AppColores.tagPurpleText,
              alPresionar: () {},
            ),
            TarjetaAccesoRapido(
              titulo: 'Eventos',
              icono: Icons.event_outlined,
              colorFondo: AppColores.tagOrange,
              colorIcono: AppColores.tagOrangeText,
              badge: '3',
              alPresionar: () {},
            ),
            TarjetaAccesoRapido(
              titulo: 'Mentoría',
              icono: Icons.psychology_outlined,
              colorFondo: AppColores.tagGreen,
              colorIcono: AppColores.tagGreenText,
              alPresionar: () {},
            ),
          ],
        ),
      ],
    );
  }

  Widget _construirSeccionEventos() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Próximos eventos',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColores.textPrimary,
              ),
            ),
            TextButton(
              onPressed: () {},
              child: const Text(
                'Ver todos',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: AppColores.navActive,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        SizedBox(
          height: 240,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: _eventosProximos.length,
            itemBuilder: (context, index) {
              return TarjetaEvento(
                evento: _eventosProximos[index],
                alPresionar: () {},
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _construirSeccionNoticias() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Noticias de la comunidad',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColores.textPrimary,
              ),
            ),
            TextButton(
              onPressed: () {},
              child: const Text(
                'Ver más',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: AppColores.navActive,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        TarjetaNoticia(
          titulo: 'Egresado del ITO lidera proyecto de IA en Google',
          resumen: 'Juan Pérez, generación 2015, fue nombrado líder del equipo de Machine Learning en Google México.',
          categoria: 'Logros',
          fecha: 'Hace 2 días',
          alPresionar: () {},
        ),
        TarjetaNoticia(
          titulo: 'Nueva convocatoria de becas para posgrado',
          resumen: 'CONACYT abre convocatoria exclusiva para egresados de tecnológicos. Fecha límite: 15 de marzo.',
          categoria: 'Oportunidades',
          fecha: 'Hace 5 días',
          alPresionar: () {},
        ),
      ],
    );
  }
}
