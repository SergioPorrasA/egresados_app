import 'package:flutter/material.dart';
import '../../../core/theme/app_colores.dart';
import '../models/modelo_empleo.dart';
import '../widgets/tarjeta_empleo.dart';
import '../widgets/chip_filtro.dart';
import '../widgets/barra_busqueda.dart';
import 'vista_detalle_vacante.dart';

class VistaInicio extends StatefulWidget {
  const VistaInicio({super.key});

  @override
  State<VistaInicio> createState() => _VistaInicioState();
}

class _VistaInicioState extends State<VistaInicio> {
  final TextEditingController _controladorBusqueda = TextEditingController();

  final List<ModeloEmpleo> _empleos = [
    ModeloEmpleo(
      id: '1',
      titulo: 'Ingeniero de Software Senior',
      empresa: 'Global Tech Solutions',
      ubicacion: 'Hibrido - Madrid, ES',
      logoUrl: '',
      salarioMin: '45k',
      salarioMax: '75k',
      etiquetas: [
        EtiquetaEmpleo(texto: 'Vacante Abierta', tipo: TipoEtiquetaEmpleo.abierta),
        EtiquetaEmpleo(texto: 'Tiempo Completo', tipo: TipoEtiquetaEmpleo.tiempoCompleto),
      ],
      egresadosTrabajando: 6,
      fechaPublicacion: DateTime.now().subtract(const Duration(days: 2)),
      empresaVerificada: true,
      descripcion: 'Buscamos un Ingeniero de Software Senior con vision de futuro para unirse a nuestro nucleo de ingenieria. Desempenaras un papel fundamental en la arquitectura de la proxima generacion de nuestra plataforma global, centrandote en sistemas de alta concurrencia y experiencias de usuario excepcionales.',
      requisitos: [
        'Disenar e implementar microservicios escalables utilizando Node.js y TypeScript.',
        'Mentoria a desarrolladores junior y liderazgo de sesiones de diseno tecnico.',
        'Optimizar el rendimiento y la fiabilidad de la aplicacion para millones de usuarios.',
      ],
      beneficios: [
        'Seguro Medico',
        'Teletrabajo',
        'Gimnasio',
        'Plan Formacion',
      ],
      fechaPostulacion: DateTime(2023, 10, 24),
    ),
    ModeloEmpleo(
      id: '2',
      titulo: 'Gerente de Marketing',
      empresa: 'Brandly',
      ubicacion: 'Guadalajara, JAL',
      logoUrl: '',
      salarioMin: '35k',
      salarioMax: '45k',
      etiquetas: [
        EtiquetaEmpleo(texto: 'Ultimos dias', tipo: TipoEtiquetaEmpleo.ultimosDias),
        EtiquetaEmpleo(texto: 'Hibrido', tipo: TipoEtiquetaEmpleo.hibrido),
      ],
      egresadosTrabajando: 2,
      fechaPublicacion: DateTime.now().subtract(const Duration(days: 5)),
      empresaVerificada: true,
      descripcion: 'Buscamos un Gerente de Marketing creativo y estrategico para liderar nuestras campanas digitales y de marca.',
      requisitos: [
        'Experiencia minima de 5 anos en marketing digital.',
        'Conocimiento avanzado de herramientas de analytics.',
        'Capacidad de liderazgo de equipos multidisciplinarios.',
      ],
      beneficios: [
        'Seguro Medico',
        'Bonos trimestrales',
        'Horario flexible',
      ],
    ),
    ModeloEmpleo(
      id: '3',
      titulo: 'Analista Financiero',
      empresa: 'Global Equity',
      ubicacion: 'Monterrey, NL',
      logoUrl: '',
      salarioMin: '40k',
      salarioMax: '55k',
      etiquetas: [
        EtiquetaEmpleo(texto: 'Referencia Disponible', tipo: TipoEtiquetaEmpleo.referencia),
        EtiquetaEmpleo(texto: 'Tiempo Completo', tipo: TipoEtiquetaEmpleo.tiempoCompleto),
      ],
      tieneReferencia: true,
      fechaPublicacion: DateTime.now().subtract(const Duration(days: 1)),
      empresaVerificada: false,
      descripcion: 'Unete a nuestro equipo de finanzas como Analista Financiero y contribuye al crecimiento de la empresa.',
      requisitos: [
        'Licenciatura en Finanzas, Economia o afin.',
        'Experiencia en modelado financiero.',
        'Dominio de Excel y herramientas de BI.',
      ],
      beneficios: [
        'Seguro Medico',
        'Fondo de ahorro',
        'Capacitacion continua',
      ],
    ),
  ];

  @override
  void dispose() {
    _controladorBusqueda.dispose();
    super.dispose();
  }

  void _navegarADetalle(ModeloEmpleo empleo) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => VistaDetalleVacante(empleo: empleo),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColores.background,
      body: SafeArea(
        child: Column(
          children: [
            _construirAppBar(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 16),
                    _construirEncabezado(),
                    const SizedBox(height: 16),
                    BarraBusqueda(
                      controlador: _controladorBusqueda,
                    ),
                    const SizedBox(height: 16),
                    _construirFiltros(),
                    const SizedBox(height: 20),
                    _construirEncabezadoResultados(),
                    const SizedBox(height: 12),
                    ..._empleos.map((empleo) => TarjetaEmpleo(
                      empleo: empleo,
                      alPresionar: () => _navegarADetalle(empleo),
                    )),
                    const SizedBox(height: 20),
                  ],
                ),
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
            icon: const Icon(
              Icons.notifications_outlined,
              color: AppColores.primary,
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

  Widget _construirEncabezado() {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Bolsa de Trabajo',
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: AppColores.textPrimary,
          ),
        ),
        SizedBox(height: 4),
        Text(
          'Oportunidades exclusivas para egresados',
          style: TextStyle(
            fontSize: 14,
            color: AppColores.textSecondary,
          ),
        ),
      ],
    );
  }

  Widget _construirFiltros() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          const BotonFiltros(),
          const SizedBox(width: 8),
          ChipFiltro(
            texto: 'Área',
            alPresionar: () {},
          ),
          const SizedBox(width: 8),
          ChipFiltro(
            texto: 'Ubicación',
            alPresionar: () {},
          ),
          const SizedBox(width: 8),
          ChipFiltro(
            texto: 'Tipo de empleo',
            alPresionar: () {},
          ),
        ],
      ),
    );
  }

  Widget _construirEncabezadoResultados() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          '${_empleos.length * 82 + 2} VACANTES ENCONTRADAS',
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: AppColores.textSecondary,
            letterSpacing: 0.5,
          ),
        ),
        const Row(
          children: [
            Text(
              'Recientes',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: AppColores.navActive,
              ),
            ),
            SizedBox(width: 4),
            Icon(
              Icons.arrow_downward,
              size: 16,
              color: AppColores.navActive,
            ),
          ],
        ),
      ],
    );
  }
}
