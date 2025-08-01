import 'package:flutter/material.dart';
import 'package:educontrol/features/grupo/data/models/grupoModels.dart';
import 'package:educontrol/core/database/appBD.dart';
import 'package:uuid/uuid.dart';

class NuevoGrupoScreen extends StatefulWidget {
  final int idDocente; // Recibe el id del docente


  const NuevoGrupoScreen({super.key, required this.idDocente});

  @override
  State<NuevoGrupoScreen> createState() => _NuevoGrupoScreenState();
}

class _NuevoGrupoScreenState extends State<NuevoGrupoScreen> {
  final TextEditingController claseController = TextEditingController();
  //final TextEditingController grupoController = TextEditingController();
  bool isLoading = false;

  Future<void> agregarGrupo() async {
    final nombre = claseController.text.trim();

    if (nombre.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Por favor ingresa un nombre para el grupo')),
      );
      return;
    }

    setState(() => isLoading = true);

    try {
      // Crear grupo en Supabase
      final responseGrupo = await appBD.client
          .from('grupo')
          .insert({
        'nombre': nombre,
        'id_docente': widget.idDocente,
      })
          .select()
          .single();

      if (responseGrupo == null) {
        throw Exception('Error al crear el grupo');
      }

      final nuevoGrupo = GrupoModel.fromMap(responseGrupo);

      // Generar QR token
      final qrToken = const Uuid().v4(); // ← asegúrate de importar uuid
      final fechaHora = DateTime.now().toUtc();

      // Crear sesión clase asociada al grupo
      final responseSesion = await appBD.client
          .from('sesionclase')
          .insert({
        'id_grupo': nuevoGrupo.idGrupo,
        'fecha_hora': fechaHora.toIso8601String(),
        'qr_token': qrToken,
        'creada_por': widget.idDocente,
      })
          .select()
          .single();

      if (responseSesion == null) {
        throw Exception('Error al crear sesión de clase');
      }

      // TODO: Podrías procesar la sesión aquí si la necesitas
      Navigator.pop(context, nuevoGrupo); // Puedes también regresar la sesión si lo necesitas
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error al agregar grupo: $e')),
      );
    } finally {
      setState(() => isLoading = false);
    }
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A2A),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Text(
                '¿Nuevo grupo?',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 40),
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: const Color(0xFF1B1B3A),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Crea un nuevo grupo',
                        style: TextStyle(
                          color: Colors.greenAccent,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 16),
                      TextField(
                        controller: claseController,
                        style: const TextStyle(color: Colors.white),
                        decoration: InputDecoration(
                          labelText: 'Clase',
                          labelStyle: const TextStyle(color: Colors.purpleAccent),
                          enabledBorder: OutlineInputBorder(
                            borderSide: const BorderSide(color: Colors.purpleAccent),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: const BorderSide(color: Colors.purpleAccent, width: 2),
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      TextField(
                        style: const TextStyle(color: Colors.white),
                        decoration: InputDecoration(
                          labelText: 'Grupo',
                          labelStyle: const TextStyle(color: Colors.purpleAccent),
                          enabledBorder: OutlineInputBorder(
                            borderSide: const BorderSide(color: Colors.purpleAccent),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: const BorderSide(color: Colors.purpleAccent, width: 2),
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                      const Spacer(),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          TextButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            child: const Text('Cancelar', style: TextStyle(color: Colors.greenAccent)),
                          ),
                          const SizedBox(width: 16),
                          TextButton(
                            onPressed: isLoading ? null : agregarGrupo,
                            child: isLoading
                                ? const CircularProgressIndicator()
                                : const Text('Agregar', style: TextStyle(color: Colors.greenAccent)),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
