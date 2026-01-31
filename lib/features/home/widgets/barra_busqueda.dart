import 'package:flutter/material.dart';
import '../../../core/theme/app_colores.dart';

class BarraBusqueda extends StatelessWidget {
  final TextEditingController? controlador;
  final String textoSugerencia;
  final ValueChanged<String>? alCambiar;

  const BarraBusqueda({
    super.key,
    this.controlador,
    this.textoSugerencia = 'Buscar empleos...',
    this.alCambiar,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColores.inputBorder),
      ),
      child: TextField(
        controller: controlador,
        onChanged: alCambiar,
        decoration: InputDecoration(
          hintText: textoSugerencia,
          hintStyle: const TextStyle(
            color: AppColores.textHint,
            fontSize: 15,
          ),
          prefixIcon: const Icon(
            Icons.search,
            color: AppColores.textHint,
          ),
          border: InputBorder.none,
          enabledBorder: InputBorder.none,
          focusedBorder: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 14,
          ),
        ),
      ),
    );
  }
}
