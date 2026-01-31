import 'package:flutter/material.dart';
import '../../../core/theme/app_colores.dart';
import '../models/modelo_perfil.dart';

class TarjetaEducacion extends StatelessWidget {
  final ModeloEducacion educacion;

  const TarjetaEducacion({
    super.key,
    required this.educacion,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColores.tagBlue.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: educacion.logoUrl != null
                ? ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(
                      educacion.logoUrl!,
                      fit: BoxFit.cover,
                    ),
                  )
                : Icon(
                    Icons.school,
                    color: AppColores.tagBlue,
                    size: 20,
                  ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  educacion.institucion,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColores.textPrimary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  educacion.titulo,
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColores.textSecondary,
                  ),
                ),
                if (educacion.anioGraduacion != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    'GRADUADO EN ${educacion.anioGraduacion}',
                    style: TextStyle(
                      fontSize: 11,
                      color: AppColores.tagBlue,
                      fontWeight: FontWeight.w500,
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
