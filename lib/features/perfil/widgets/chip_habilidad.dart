import 'package:flutter/material.dart';
import '../../../core/theme/app_colores.dart';

class ChipHabilidad extends StatelessWidget {
  final String habilidad;

  const ChipHabilidad({
    super.key,
    required this.habilidad,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Text(
        habilidad,
        style: TextStyle(
          fontSize: 12,
          color: AppColores.textPrimary,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
