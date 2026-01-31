import 'package:flutter/material.dart';
import '../../../core/theme/app_colores.dart';
import '../models/modelo_perfil.dart';

class TarjetaExperiencia extends StatelessWidget {
  final ModeloExperiencia experiencia;

  const TarjetaExperiencia({
    super.key,
    required this.experiencia,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColores.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: experiencia.logoUrl != null
                ? ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(
                      experiencia.logoUrl!,
                      fit: BoxFit.cover,
                    ),
                  )
                : Icon(
                    Icons.business,
                    color: AppColores.primary,
                    size: 20,
                  ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  experiencia.puesto,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColores.textPrimary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '${experiencia.empresa} • ${experiencia.tipoEmpleo}',
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColores.tagOrange,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '${experiencia.periodo} • ${experiencia.duracion}',
                  style: TextStyle(
                    fontSize: 11,
                    color: AppColores.textSecondary,
                  ),
                ),
                if (experiencia.descripcion != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    experiencia.descripcion!,
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColores.textSecondary,
                      height: 1.4,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
