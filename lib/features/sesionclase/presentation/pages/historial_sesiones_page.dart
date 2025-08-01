import 'package:flutter/material.dart';
import '../../domain/entities/sesion_clase.dart';
import '../../domain/usecases/obtener_sesiones_por_docente.dart';
import 'lista_asistencias_por_sesion_page.dart';

class HistorialSesionesPage extends StatelessWidget {
  final ObtenerSesionesPorDocente useCase;
  final int idDocente;



  const HistorialSesionesPage({super.key, required this.useCase, required this.idDocente});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Historial de Sesiones')),
      body: FutureBuilder<List<SesionClase>>(
        future: useCase(idDocente), // 👈 ya no idGrupo
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) return const Center(child: CircularProgressIndicator());
          if (!snapshot.hasData || snapshot.data!.isEmpty) return const Center(child: Text('No hay sesiones.'));

          final sesiones = snapshot.data!;
          return ListView.builder(
            itemCount: sesiones.length,
            itemBuilder: (context, index) {
              final sesion = sesiones[index];
              return ListTile(
                title: Text('Sesión - ${sesion.fechaHora}'),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ListaAsistenciasPorSesionPage(idSesion: sesion.idSesion),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
