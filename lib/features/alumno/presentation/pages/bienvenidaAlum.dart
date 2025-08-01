import 'package:flutter/material.dart';

import 'package:educontrol/features/grupo/data/models/grupoModels.dart';
import 'package:educontrol/core/database/appBD.dart';

import '../../../asistencia/qrScanner.dart';

class BienvenidaAlu extends StatefulWidget {
  final int idAlumno;

  const BienvenidaAlu({super.key, required this.idAlumno});

  @override
  State<BienvenidaAlu> createState() => _BienvenidaAluState();
}

class _BienvenidaAluState extends State<BienvenidaAlu> {
  List<GrupoModel> grupos = [];
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    obtenerGrupos();
  }

  Future<void> obtenerGrupos() async {
    setState(() => isLoading = true);
    try {
      final response = await appBD.client
          .from('grupo')
          .select()
          .order('idGrupo', ascending: false);

      final data = List<Map<String, dynamic>>.from(response);
      setState(() {
        grupos = data.map((map) => GrupoModel.fromMap(map)).toList();
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error al obtener grupos: $e')),
      );
    } finally {
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A2A),
      appBar: AppBar(
        title: const Text('Bienvenido Alumno'),
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: isLoading
            ? const Center(child: CircularProgressIndicator())
            : Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Grupos disponibles',
              style: TextStyle(
                fontSize: 20,
                color: Colors.greenAccent,
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: grupos.length,
                itemBuilder: (context, index) {
                  final grupo = grupos[index];
                  return SubjectCard(
                    title: grupo.nombre,
                    code: 'Grupo ${grupo.idGrupo}', // Ya no usamos grupo.qr
                    onTap: () {
                      // puedes navegar a detalles si quieres
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.greenAccent,
        child: const Icon(Icons.qr_code_scanner),
        onPressed: () async {
          final qrResult = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => QRScannerScreen(idAlumno: widget.idAlumno),
            ),
          );

          if (qrResult != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Código escaneado: $qrResult')),
            );
          }
        },
      ),
    );
  }
}

class SubjectCard extends StatelessWidget {
  final String title;
  final String code;
  final VoidCallback onTap;

  const SubjectCard({
    super.key,
    required this.title,
    required this.code,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFF1B1B3A),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        title: Text(
          title,
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          code,
          style: const TextStyle(color: Colors.purpleAccent),
        ),
        trailing: const Icon(Icons.arrow_forward_ios, color: Colors.white),
        onTap: onTap,
      ),
    );
  }
}
