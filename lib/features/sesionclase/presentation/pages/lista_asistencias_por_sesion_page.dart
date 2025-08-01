import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ListaAsistenciasPorSesionPage extends StatelessWidget {
  final String idSesion;

  const ListaAsistenciasPorSesionPage({super.key, required this.idSesion});

  Future<List<Map<String, dynamic>>> _obtenerAsistencias() async {
    final supabase = Supabase.instance.client;
    final response = await supabase
        .from('asistencias')
        .select('estudiante_id, estado, estudiantes(nombre)')
        .eq('id_sesion', idSesion);

    if (response == null) return [];
    return response;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Asistencias de la Sesión')),
      body: FutureBuilder<List<Map<String, dynamic>>>(
        future: _obtenerAsistencias(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) return const Center(child: CircularProgressIndicator());
          if (!snapshot.hasData || snapshot.data!.isEmpty) return const Center(child: Text('No hay registros de asistencia.'));

          final asistencias = snapshot.data!;
          return ListView.builder(
            itemCount: asistencias.length,
            itemBuilder: (context, index) {
              final asistencia = asistencias[index];
              final nombre = asistencia['estudiantes']['nombre'] ?? 'Desconocido';
              final estado = asistencia['estado'];

              Icon icon;
              if (estado == 'Asistencia') {
                icon = const Icon(Icons.check_circle, color: Colors.green);
              } else if (estado == 'Retardo') {
                icon = const Icon(Icons.access_time, color: Colors.orange);
              } else {
                icon = const Icon(Icons.cancel, color: Colors.red);
              }

              return ListTile(
                leading: icon,
                title: Text(nombre),
                subtitle: Text('Estado: $estado'),
              );
            },
          );
        },
      ),
    );
  }
}
