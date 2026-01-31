import 'package:flutter/material.dart';
import '../../../core/theme/app_colores.dart';
import '../models/modelo_conversacion.dart';

class TarjetaConversacion extends StatelessWidget {
  final ModeloConversacion conversacion;
  final VoidCallback? onTap;

  const TarjetaConversacion({
    super.key,
    required this.conversacion,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _construirAvatar(),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _construirNombreYCargo(),
                  const SizedBox(height: 4),
                  _construirUltimoMensaje(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _construirAvatar() {
    return Stack(
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: _obtenerColorAvatar(),
            image: conversacion.imagenUrl != null
                ? DecorationImage(
                    image: NetworkImage(conversacion.imagenUrl!),
                    fit: BoxFit.cover,
                  )
                : null,
          ),
          child: conversacion.imagenUrl == null
              ? Center(
                  child: Text(
                    conversacion.inicialesGeneradas,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                    ),
                  ),
                )
              : null,
        ),
        if (conversacion.noLeido)
          Positioned(
            left: 0,
            top: 0,
            child: Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                color: AppColores.navActive,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 2),
              ),
            ),
          ),
      ],
    );
  }

  Color _obtenerColorAvatar() {
    switch (conversacion.tipoContacto) {
      case TipoContacto.mentor:
        return AppColores.tagGreen;
      case TipoContacto.reclutador:
        return AppColores.tagBlue;
      case TipoContacto.egresado:
        return AppColores.primary;
    }
  }

  Widget _construirNombreYCargo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          conversacion.nombre,
          style: TextStyle(
            fontSize: 15,
            fontWeight: conversacion.noLeido ? FontWeight.w600 : FontWeight.w500,
            color: AppColores.textPrimary,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          '${conversacion.cargo} @ ${conversacion.empresa}',
          style: TextStyle(
            fontSize: 12,
            color: AppColores.textSecondary,
          ),
        ),
      ],
    );
  }

  Widget _construirUltimoMensaje() {
    return Text(
      conversacion.ultimoMensaje,
      style: TextStyle(
        fontSize: 13,
        color: conversacion.noLeido 
            ? AppColores.textPrimary 
            : AppColores.textSecondary,
        fontWeight: conversacion.noLeido ? FontWeight.w500 : FontWeight.normal,
      ),
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
    );
  }
}
