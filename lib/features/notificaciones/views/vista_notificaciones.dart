import 'package:flutter/material.dart';
import '../../../core/theme/app_colores.dart';
import '../models/modelo_notificacion.dart';
import '../widgets/tarjeta_notificacion.dart';

class VistaNotificaciones extends StatefulWidget {
  const VistaNotificaciones({super.key});

  @override
  State<VistaNotificaciones> createState() => _VistaNotificacionesState();
}

class _VistaNotificacionesState extends State<VistaNotificaciones>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  
  final List<ModeloNotificacion> _notificaciones = [
    // Recientes
    ModeloNotificacion(
      id: '1',
      titulo: 'Nueva vacante disponible: Senior UX Designer',
      descripcion: 'Una empresa líder busca egresados con tu perfil profesional.',
      tipo: TipoNotificacion.vacante,
      fecha: DateTime.now().subtract(const Duration(minutes: 30)),
      leida: false,
      accionPrimaria: 'Ver vacante',
      accionSecundaria: 'Descartar',
    ),
    ModeloNotificacion(
      id: '2',
      titulo: 'Actualización de postulación',
      descripcion: 'Tu postulación ha sido vista por el reclutador para el puesto de Project Manager.',
      tipo: TipoNotificacion.postulacion,
      fecha: DateTime.now().subtract(const Duration(hours: 4)),
      leida: false,
    ),
    // Ayer
    ModeloNotificacion(
      id: '3',
      titulo: 'Relaciones con Egresados',
      descripcion: 'Hola Sarah, ¡no olvides registrarte para la gala de networking esta viernes!',
      tipo: TipoNotificacion.evento,
      fecha: DateTime.now().subtract(const Duration(days: 1)),
      leida: true,
      accionPrimaria: 'Registrarme ahora',
    ),
    ModeloNotificacion(
      id: '4',
      titulo: 'Nueva solicitud de contacto',
      descripcion: 'Mark Thompson (Generación \'15) quiere conectar contigo.',
      tipo: TipoNotificacion.contacto,
      fecha: DateTime.now().subtract(const Duration(days: 1, hours: 3)),
      leida: true,
    ),
    // Anteriores
    ModeloNotificacion(
      id: '5',
      titulo: 'Nuevo mensaje de TechCorp',
      descripcion: 'El reclutador te ha enviado un mensaje sobre tu postulación.',
      tipo: TipoNotificacion.mensaje,
      fecha: DateTime.now().subtract(const Duration(days: 3)),
      leida: true,
    ),
    ModeloNotificacion(
      id: '6',
      titulo: 'Vacante recomendada: Data Analyst',
      descripcion: 'Basado en tu perfil, esta vacante podría interesarte.',
      tipo: TipoNotificacion.vacante,
      fecha: DateTime.now().subtract(const Duration(days: 5)),
      leida: true,
      accionPrimaria: 'Ver vacante',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  List<ModeloNotificacion> get _notificacionesFiltradas {
    switch (_tabController.index) {
      case 1: // Empleos
        return _notificaciones
            .where((n) => n.tipo == TipoNotificacion.vacante || 
                         n.tipo == TipoNotificacion.postulacion)
            .toList();
      case 2: // Mensajes
        return _notificaciones
            .where((n) => n.tipo == TipoNotificacion.mensaje || 
                         n.tipo == TipoNotificacion.contacto)
            .toList();
      default: // Todas
        return _notificaciones;
    }
  }

  Map<String, List<ModeloNotificacion>> get _notificacionesAgrupadas {
    final ahora = DateTime.now();
    final hoy = DateTime(ahora.year, ahora.month, ahora.day);
    final ayer = hoy.subtract(const Duration(days: 1));

    final recientes = <ModeloNotificacion>[];
    final deAyer = <ModeloNotificacion>[];
    final anteriores = <ModeloNotificacion>[];

    for (final notif in _notificacionesFiltradas) {
      final fechaNotif = DateTime(
        notif.fecha.year, 
        notif.fecha.month, 
        notif.fecha.day
      );
      
      if (fechaNotif.isAtSameMomentAs(hoy)) {
        recientes.add(notif);
      } else if (fechaNotif.isAtSameMomentAs(ayer)) {
        deAyer.add(notif);
      } else {
        anteriores.add(notif);
      }
    }

    return {
      'RECIENTES': recientes,
      'AYER': deAyer,
      'ANTERIORES': anteriores,
    };
  }

  void _marcarTodasComoLeidas() {
    setState(() {
      for (var i = 0; i < _notificaciones.length; i++) {
        _notificaciones[i] = _notificaciones[i].copiarCon(leida: true);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColores.background,
      body: SafeArea(
        child: Column(
          children: [
            _construirAppBar(),
            _construirTabs(),
            Expanded(
              child: _construirListaNotificaciones(),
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
          const Text(
            'Notificaciones',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColores.textPrimary,
            ),
          ),
          const Spacer(),
          TextButton(
            onPressed: _marcarTodasComoLeidas,
            child: const Text(
              'Marcar todo como leído',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: AppColores.navActive,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _construirTabs() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: TabBar(
        controller: _tabController,
        onTap: (_) => setState(() {}),
        labelColor: AppColores.primary,
        unselectedLabelColor: AppColores.textSecondary,
        labelStyle: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
        indicator: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: AppColores.primary,
              width: 2,
            ),
          ),
        ),
        indicatorSize: TabBarIndicatorSize.label,
        dividerColor: Colors.transparent,
        tabs: const [
          Tab(text: 'Todas'),
          Tab(text: 'Empleos'),
          Tab(text: 'Mensajes'),
        ],
      ),
    );
  }

  Widget _construirListaNotificaciones() {
    final agrupadas = _notificacionesAgrupadas;
    
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        if (agrupadas['RECIENTES']!.isNotEmpty) ...[
          _construirEncabezadoSeccion('RECIENTES'),
          ...agrupadas['RECIENTES']!.map((n) => TarjetaNotificacion(
            notificacion: n,
            alPresionarPrimario: () => _manejarAccionPrimaria(n),
            alPresionarSecundario: () => _manejarAccionSecundaria(n),
          )),
        ],
        if (agrupadas['AYER']!.isNotEmpty) ...[
          const SizedBox(height: 8),
          _construirEncabezadoSeccion('AYER'),
          ...agrupadas['AYER']!.map((n) => TarjetaNotificacion(
            notificacion: n,
            alPresionarPrimario: () => _manejarAccionPrimaria(n),
            alPresionarSecundario: () => _manejarAccionSecundaria(n),
          )),
        ],
        if (agrupadas['ANTERIORES']!.isNotEmpty) ...[
          const SizedBox(height: 8),
          _construirEncabezadoSeccion('ANTERIORES'),
          ...agrupadas['ANTERIORES']!.map((n) => TarjetaNotificacion(
            notificacion: n,
            alPresionarPrimario: () => _manejarAccionPrimaria(n),
            alPresionarSecundario: () => _manejarAccionSecundaria(n),
          )),
        ],
        if (_notificacionesFiltradas.isEmpty)
          _construirEstadoVacio(),
      ],
    );
  }

  Widget _construirEncabezadoSeccion(String titulo) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12, top: 4),
      child: Text(
        titulo,
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: AppColores.textHint,
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  Widget _construirEstadoVacio() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 60),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColores.tagBlue.withValues(alpha: 0.5),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.notifications_off_outlined,
                size: 48,
                color: AppColores.tagBlueText,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'No hay notificaciones',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: AppColores.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Aquí aparecerán tus notificaciones\ncuando las recibas.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: AppColores.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _manejarAccionPrimaria(ModeloNotificacion notificacion) {
    // TODO: Implementar navegación según el tipo
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Acción: ${notificacion.accionPrimaria}'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _manejarAccionSecundaria(ModeloNotificacion notificacion) {
    setState(() {
      _notificaciones.removeWhere((n) => n.id == notificacion.id);
    });
  }
}
