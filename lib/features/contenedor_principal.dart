import 'package:flutter/material.dart';
import '../shared/widgets/barra_navegacion.dart';
import 'home/views/vista_inicio.dart';
import 'inicio/views/vista_dashboard.dart';
import 'mensajes/views/vista_mensajes.dart';
import 'notificaciones/views/vista_notificaciones.dart';
import 'perfil/views/vista_perfil.dart';

class ContenedorPrincipal extends StatefulWidget {
  const ContenedorPrincipal({super.key});

  @override
  State<ContenedorPrincipal> createState() => _ContenedorPrincipalState();
}

class _ContenedorPrincipalState extends State<ContenedorPrincipal> {
  int _indiceActual = 0; 

  final List<Widget> _pantallas = [
    const VistaDashboard(),
    const VistaInicio(),
    const VistaNotificaciones(),
    const VistaMensajes(),
    const VistaPerfil(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _indiceActual,
        children: _pantallas,
      ),
      bottomNavigationBar: BarraNavegacion(
        indiceActual: _indiceActual,
        alSeleccionar: (indice) {
          setState(() {
            _indiceActual = indice;
          });
        },
      ),
    );
  }
}
