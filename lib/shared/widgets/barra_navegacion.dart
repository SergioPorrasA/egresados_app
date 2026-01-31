import 'package:flutter/material.dart';
import '../../core/theme/app_colores.dart';

class BarraNavegacion extends StatelessWidget {
  final int indiceActual;
  final ValueChanged<int> alSeleccionar;

  const BarraNavegacion({
    super.key,
    required this.indiceActual,
    required this.alSeleccionar,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _construirItemNav(0, Icons.home_outlined, Icons.home, 'Inicio'),
              _construirItemNav(1, Icons.work_outline, Icons.work, 'Empleos'),
              _construirItemNav(2, Icons.notifications_outlined, Icons.notifications, 'Alertas'),
              _construirItemNav(3, Icons.chat_bubble_outline, Icons.chat_bubble, 'Chat'),
              _construirItemNav(4, Icons.person_outline, Icons.person, 'Perfil'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _construirItemNav(int indice, IconData icono, IconData iconoActivo, String etiqueta) {
    final estaActivo = indiceActual == indice;
    return GestureDetector(
      onTap: () => alSeleccionar(indice),
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 64,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              estaActivo ? iconoActivo : icono,
              color: estaActivo ? AppColores.navActive : AppColores.navInactive,
              size: 24,
            ),
            const SizedBox(height: 4),
            Text(
              etiqueta,
              style: TextStyle(
                fontSize: 11,
                fontWeight: estaActivo ? FontWeight.w600 : FontWeight.w500,
                color: estaActivo ? AppColores.navActive : AppColores.navInactive,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
