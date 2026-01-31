import 'package:flutter/material.dart';
import '../../../core/theme/app_colores.dart';

class ChipFiltro extends StatelessWidget {
  final String texto;
  final bool estaSeleccionado;
  final bool tieneDropdown;
  final VoidCallback? alPresionar;

  const ChipFiltro({
    super.key,
    required this.texto,
    this.estaSeleccionado = false,
    this.tieneDropdown = true,
    this.alPresionar,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: alPresionar,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: estaSeleccionado ? AppColores.primary : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: estaSeleccionado ? AppColores.primary : AppColores.inputBorder,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              texto,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: estaSeleccionado ? Colors.white : AppColores.textPrimary,
              ),
            ),
            if (tieneDropdown) ...[
              const SizedBox(width: 4),
              Icon(
                Icons.keyboard_arrow_down,
                size: 18,
                color: estaSeleccionado ? Colors.white : AppColores.textSecondary,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class BotonFiltros extends StatelessWidget {
  final VoidCallback? alPresionar;

  const BotonFiltros({super.key, this.alPresionar});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: alPresionar,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: AppColores.primary,
          borderRadius: BorderRadius.circular(20),
        ),
        child: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.tune,
              size: 18,
              color: Colors.white,
            ),
            SizedBox(width: 6),
            Text(
              'Filtros',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
