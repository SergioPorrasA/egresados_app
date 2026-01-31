import 'package:flutter/material.dart';
import '../../../core/theme/app_colores.dart';
import '../models/modelo_notificacion.dart';

class TarjetaNotificacion extends StatelessWidget {
  final ModeloNotificacion notificacion;
  final VoidCallback? alPresionarPrimario;
  final VoidCallback? alPresionarSecundario;
  final VoidCallback? alPresionar;

  const TarjetaNotificacion({
    super.key,
    required this.notificacion,
    this.alPresionarPrimario,
    this.alPresionarSecundario,
    this.alPresionar,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: notificacion.leida ? Colors.white : const Color(0xFFF0F7FF),
        borderRadius: BorderRadius.circular(16),
        border: notificacion.leida 
            ? null 
            : Border.all(color: AppColores.tagBlue, width: 1),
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
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _construirIcono(),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Text(
                              notificacion.titulo,
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: notificacion.leida 
                                    ? FontWeight.w500 
                                    : FontWeight.w600,
                                color: AppColores.textPrimary,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            _formatearTiempo(),
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppColores.textHint,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        notificacion.descripcion,
                        style: const TextStyle(
                          fontSize: 13,
                          color: AppColores.textSecondary,
                          height: 1.4,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (notificacion.accionPrimaria != null) ...[
                        const SizedBox(height: 12),
                        _construirBotones(),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _construirIcono() {
    Color colorFondo;
    Color colorIcono;
    IconData icono;

    switch (notificacion.tipo) {
      case TipoNotificacion.vacante:
        colorFondo = AppColores.tagBlue;
        colorIcono = AppColores.tagBlueText;
        icono = Icons.work_outline;
        break;
      case TipoNotificacion.postulacion:
        colorFondo = AppColores.tagGreen;
        colorIcono = AppColores.tagGreenText;
        icono = Icons.check_circle_outline;
        break;
      case TipoNotificacion.evento:
        colorFondo = AppColores.tagPurple;
        colorIcono = AppColores.tagPurpleText;
        icono = Icons.event_outlined;
        break;
      case TipoNotificacion.contacto:
        colorFondo = AppColores.tagOrange;
        colorIcono = AppColores.tagOrangeText;
        icono = Icons.person_add_outlined;
        break;
      case TipoNotificacion.mensaje:
        colorFondo = AppColores.tagBlue;
        colorIcono = AppColores.tagBlueText;
        icono = Icons.chat_bubble_outline;
        break;
      case TipoNotificacion.sistema:
        colorFondo = const Color(0xFFE5E7EB);
        colorIcono = AppColores.textSecondary;
        icono = Icons.notifications_outlined;
        break;
    }

    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: colorFondo,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(
        icono,
        color: colorIcono,
        size: 22,
      ),
    );
  }

  Widget _construirBotones() {
    return Row(
      children: [
        if (notificacion.accionPrimaria != null)
          _construirBotonPrimario(),
        if (notificacion.accionSecundaria != null) ...[
          const SizedBox(width: 8),
          _construirBotonSecundario(),
        ],
      ],
    );
  }

  Widget _construirBotonPrimario() {
    return ElevatedButton(
      onPressed: alPresionarPrimario,
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColores.primary,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        minimumSize: Size.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        elevation: 0,
      ),
      child: Text(
        notificacion.accionPrimaria!,
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _construirBotonSecundario() {
    return OutlinedButton(
      onPressed: alPresionarSecundario,
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColores.textSecondary,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        minimumSize: Size.zero,
        side: const BorderSide(color: AppColores.inputBorder),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
      child: Text(
        notificacion.accionSecundaria!,
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  String _formatearTiempo() {
    final ahora = DateTime.now();
    final diferencia = ahora.difference(notificacion.fecha);

    if (diferencia.inMinutes < 1) {
      return 'Ahora';
    } else if (diferencia.inMinutes < 60) {
      return 'Hace ${diferencia.inMinutes}m';
    } else if (diferencia.inHours < 24) {
      return 'Hace ${diferencia.inHours}h';
    } else if (diferencia.inDays == 1) {
      return 'Ayer';
    } else if (diferencia.inDays < 7) {
      return 'Hace ${diferencia.inDays}d';
    } else {
      return '${notificacion.fecha.day}/${notificacion.fecha.month}';
    }
  }
}
