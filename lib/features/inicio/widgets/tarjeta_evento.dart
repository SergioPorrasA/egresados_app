import 'package:flutter/material.dart';
import '../../../core/theme/app_colores.dart';
import '../models/modelos_inicio.dart';

class TarjetaEvento extends StatelessWidget {
  final ModeloEvento evento;
  final VoidCallback? alPresionar;

  const TarjetaEvento({
    super.key,
    required this.evento,
    this.alPresionar,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 280,
      margin: const EdgeInsets.only(right: 12),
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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Imagen del evento
              Container(
                height: 100,
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: _obtenerColoresGradiente(),
                  ),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      right: 12,
                      top: 12,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.9),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          _obtenerEtiquetaTipo(),
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            color: _obtenerColorTipo(),
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      left: 12,
                      bottom: 12,
                      child: Icon(
                        _obtenerIconoTipo(),
                        color: Colors.white.withValues(alpha: 0.8),
                        size: 40,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        evento.titulo,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AppColores.textPrimary,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          const Icon(
                            Icons.calendar_today_outlined,
                            size: 14,
                            color: AppColores.textSecondary,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            _formatearFecha(),
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppColores.textSecondary,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(
                            Icons.location_on_outlined,
                            size: 14,
                            color: AppColores.textSecondary,
                          ),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              evento.ubicacion,
                              style: const TextStyle(
                                fontSize: 12,
                                color: AppColores.textSecondary,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                      if (evento.asistentes > 0) ...[
                        const Spacer(),
                        Row(
                          children: [
                            const Icon(
                              Icons.people_outline,
                              size: 14,
                              color: AppColores.tagGreenText,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              '${evento.asistentes} asistirán',
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: AppColores.tagGreenText,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<Color> _obtenerColoresGradiente() {
    switch (evento.tipo) {
      case TipoEvento.networking:
        return [const Color(0xFF6366F1), const Color(0xFF8B5CF6)];
      case TipoEvento.conferencia:
        return [const Color(0xFF0EA5E9), const Color(0xFF06B6D4)];
      case TipoEvento.taller:
        return [const Color(0xFFF59E0B), const Color(0xFFF97316)];
      case TipoEvento.reunion:
        return [const Color(0xFF10B981), const Color(0xFF14B8A6)];
      case TipoEvento.feria:
        return [const Color(0xFFEC4899), const Color(0xFFF43F5E)];
    }
  }

  String _obtenerEtiquetaTipo() {
    switch (evento.tipo) {
      case TipoEvento.networking:
        return 'Networking';
      case TipoEvento.conferencia:
        return 'Conferencia';
      case TipoEvento.taller:
        return 'Taller';
      case TipoEvento.reunion:
        return 'Reunión';
      case TipoEvento.feria:
        return 'Feria';
    }
  }

  Color _obtenerColorTipo() {
    switch (evento.tipo) {
      case TipoEvento.networking:
        return const Color(0xFF6366F1);
      case TipoEvento.conferencia:
        return const Color(0xFF0EA5E9);
      case TipoEvento.taller:
        return const Color(0xFFF59E0B);
      case TipoEvento.reunion:
        return const Color(0xFF10B981);
      case TipoEvento.feria:
        return const Color(0xFFEC4899);
    }
  }

  IconData _obtenerIconoTipo() {
    switch (evento.tipo) {
      case TipoEvento.networking:
        return Icons.handshake_outlined;
      case TipoEvento.conferencia:
        return Icons.mic_outlined;
      case TipoEvento.taller:
        return Icons.build_outlined;
      case TipoEvento.reunion:
        return Icons.groups_outlined;
      case TipoEvento.feria:
        return Icons.storefront_outlined;
    }
  }

  String _formatearFecha() {
    final meses = ['Ene', 'Feb', 'Mar', 'Abr', 'May', 'Jun', 'Jul', 'Ago', 'Sep', 'Oct', 'Nov', 'Dic'];
    return '${evento.fecha.day} ${meses[evento.fecha.month - 1]}, ${evento.fecha.year}';
  }
}
