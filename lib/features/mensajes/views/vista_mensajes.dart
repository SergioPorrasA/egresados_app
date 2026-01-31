import 'package:flutter/material.dart';
import '../../../core/theme/app_colores.dart';
import '../models/modelo_conversacion.dart';
import '../widgets/tarjeta_conversacion.dart';

enum FiltroMensajes {
  todos,
  noLeidos,
  archivados,
  mentores,
}

class VistaMensajes extends StatefulWidget {
  const VistaMensajes({super.key});

  @override
  State<VistaMensajes> createState() => _VistaMensajesState();
}

class _VistaMensajesState extends State<VistaMensajes> {
  FiltroMensajes _filtroActual = FiltroMensajes.todos;
  final TextEditingController _controladorBusqueda = TextEditingController();

  final List<ModeloConversacion> _conversaciones = [
    ModeloConversacion(
      id: '1',
      nombre: 'Dra. Sara Jenkins',
      cargo: 'Directora de Innovación',
      empresa: 'GlobalTech',
      ultimoMensaje: 'La propuesta de investigación parece sólida. Hablemos de los siguientes pasos para la beca de egresados.',
      fechaUltimoMensaje: DateTime.now().subtract(const Duration(hours: 2)),
      noLeido: true,
      tipoContacto: TipoContacto.mentor,
      imagenUrl: 'https://i.pravatar.cc/150?img=47',
    ),
    ModeloConversacion(
      id: '2',
      nombre: 'Marcos Thompson',
      cargo: 'Ingeniero de Software Senior',
      empresa: 'TechCo',
      ultimoMensaje: '¡Gracias por contactarme! Me encantaría revisar tu portafolio profesional.',
      fechaUltimoMensaje: DateTime.now().subtract(const Duration(hours: 5)),
      noLeido: false,
      tipoContacto: TipoContacto.egresado,
      imagenUrl: 'https://i.pravatar.cc/150?img=12',
    ),
    ModeloConversacion(
      id: '3',
      nombre: 'Elena Rodríguez',
      cargo: 'Diseñadora UX',
      empresa: 'CreativePulse',
      ultimoMensaje: '¿Vendrás al evento de networking este viernes? Habrá varios mentores presentes.',
      fechaUltimoMensaje: DateTime.now().subtract(const Duration(days: 1)),
      noLeido: false,
      tipoContacto: TipoContacto.egresado,
      imagenUrl: 'https://i.pravatar.cc/150?img=23',
    ),
    ModeloConversacion(
      id: '4',
      nombre: 'Jaime Wilson',
      cargo: 'Analista Financiero',
      empresa: 'MoneyTree',
      ultimoMensaje: 'Te adjunto el reporte de la industria del que hablamos durante la cena de egresados.',
      fechaUltimoMensaje: DateTime.now().subtract(const Duration(days: 2)),
      noLeido: false,
      tipoContacto: TipoContacto.egresado,
      imagenUrl: 'https://i.pravatar.cc/150?img=68',
    ),
  ];

  List<ModeloConversacion> get _conversacionesFiltradas {
    var lista = _conversaciones;

    // Aplicar filtro de categoría
    switch (_filtroActual) {
      case FiltroMensajes.noLeidos:
        lista = lista.where((c) => c.noLeido).toList();
      case FiltroMensajes.archivados:
        lista = lista.where((c) => c.archivado).toList();
      case FiltroMensajes.mentores:
        lista = lista.where((c) => c.tipoContacto == TipoContacto.mentor).toList();
      case FiltroMensajes.todos:
        lista = lista.where((c) => !c.archivado).toList();
    }

    // Aplicar búsqueda
    final busqueda = _controladorBusqueda.text.toLowerCase();
    if (busqueda.isNotEmpty) {
      lista = lista.where((c) =>
          c.nombre.toLowerCase().contains(busqueda) ||
          c.cargo.toLowerCase().contains(busqueda) ||
          c.empresa.toLowerCase().contains(busqueda) ||
          c.ultimoMensaje.toLowerCase().contains(busqueda)).toList();
    }

    return lista;
  }

  @override
  void dispose() {
    _controladorBusqueda.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColores.background,
      body: SafeArea(
        child: Column(
          children: [
            _construirAppBar(),
            _construirBarraBusqueda(),
            _construirFiltros(),
            Expanded(
              child: _construirListaConversaciones(),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Nuevo mensaje
        },
        backgroundColor: AppColores.navActive,
        child: const Icon(Icons.chat_bubble_outline, color: Colors.white),
      ),
    );
  }

  Widget _construirAppBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColores.primary,
              image: const DecorationImage(
                image: NetworkImage('https://i.pravatar.cc/150?img=32'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Text(
              'Mensajes',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColores.textPrimary,
              ),
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.open_in_new, color: AppColores.textSecondary),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.more_vert, color: AppColores.textSecondary),
          ),
        ],
      ),
    );
  }

  Widget _construirBarraBusqueda() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: TextField(
        controller: _controladorBusqueda,
        onChanged: (_) => setState(() {}),
        decoration: InputDecoration(
          hintText: 'Buscar egresados, mentores o empleos',
          hintStyle: TextStyle(
            color: AppColores.textSecondary,
            fontSize: 14,
          ),
          prefixIcon: Icon(
            Icons.search,
            color: AppColores.textSecondary,
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
      ),
    );
  }

  Widget _construirFiltros() {
    return Container(
      height: 44,
      margin: const EdgeInsets.only(top: 8),
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          _construirChipFiltro('Todos', FiltroMensajes.todos),
          _construirChipFiltro('No leídos', FiltroMensajes.noLeidos, mostrarDropdown: true),
          _construirChipFiltro('Archivados', FiltroMensajes.archivados),
          _construirChipFiltro('Mentores', FiltroMensajes.mentores),
        ],
      ),
    );
  }

  Widget _construirChipFiltro(String texto, FiltroMensajes filtro, {bool mostrarDropdown = false}) {
    final seleccionado = _filtroActual == filtro;
    
    return GestureDetector(
      onTap: () {
        setState(() {
          _filtroActual = filtro;
        });
      },
      child: Container(
        margin: const EdgeInsets.only(right: 8),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: seleccionado ? AppColores.primary : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: seleccionado ? AppColores.primary : Colors.grey.shade300,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              texto,
              style: TextStyle(
                color: seleccionado ? Colors.white : AppColores.textPrimary,
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
            if (mostrarDropdown) ...[
              const SizedBox(width: 4),
              Icon(
                Icons.keyboard_arrow_down,
                size: 18,
                color: seleccionado ? Colors.white : AppColores.textPrimary,
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _construirListaConversaciones() {
    final conversaciones = _conversacionesFiltradas;

    if (conversaciones.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.chat_bubble_outline,
              size: 64,
              color: AppColores.textSecondary.withValues(alpha: 0.5),
            ),
            const SizedBox(height: 16),
            Text(
              'No hay conversaciones',
              style: TextStyle(
                color: AppColores.textSecondary,
                fontSize: 16,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.only(top: 8),
      itemCount: conversaciones.length + 1, // +1 para el footer
      itemBuilder: (context, index) {
        if (index == conversaciones.length) {
          return _construirFooter();
        }
        return TarjetaConversacion(
          conversacion: conversaciones[index],
          onTap: () {
            // Navegar al detalle de la conversación
          },
        );
      },
    );
  }

  Widget _construirFooter() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 24),
      child: Center(
        child: Text(
          'FIN DE LOS HILOS ACTIVOS',
          style: TextStyle(
            color: AppColores.textSecondary.withValues(alpha: 0.6),
            fontSize: 12,
            fontWeight: FontWeight.w500,
            letterSpacing: 0.5,
          ),
        ),
      ),
    );
  }
}
