import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../domain/entities/alumnoasistencia.dart';
import '../../domain/repositories/asistenciaRepo.dart';
import '../../domain/usecases/alumGrup.dart';
import '../../domain/usecases/asistenciaInfo.dart';
import '../../data/datasources/asistenciaData.dart';
import '../../data/repositories/asistenciaRepoIm.dart';

class AttendanceScreen extends StatefulWidget {
  final String idSesion;
  const AttendanceScreen({super.key, required this.idSesion});

  @override
  _AttendanceScreenState createState() => _AttendanceScreenState();
}

class _AttendanceScreenState extends State<AttendanceScreen> {
  List<AlumnoAsistencia> alumnos = [];
  List<bool> attendance = [];
  bool loading = true;

  // ✅ usa tu repo y usecases reales
//final repository = AsistenciaRepository(); // tu implementación concreta
  late ObtenerAlumnosPorGrupo obtenerAlumnoUseCase;
  late GuardarAsistencias guardarAsistenciasUseCase;

  @override
  void initState() {
    super.initState();

    // Crear datasource y repositorio concretos
    final dataSource = AsistenciaRemoteDataSource(Supabase.instance.client);
    final repo = AsistenciaRepositoryImpl(dataSource);

    // Iniciar casos de uso
    obtenerAlumnoUseCase = ObtenerAlumnosPorGrupo(repo);
    guardarAsistenciasUseCase = GuardarAsistencias(repo);

    _loadAlumnos();
  }

  Future<void> _loadAlumnos() async {
    final alumnosList = await obtenerAlumnoUseCase.call(int.parse(widget.idSesion));

    setState(() {
      alumnos = alumnosList;
      attendance = List.generate(alumnosList.length, (_) => true);
      loading = false;
    });
  }

  Future<void> _guardarAsistencias() async {
    final asistenciaList = <AlumnoAsistencia>[];

    for (int i = 0; i < alumnos.length; i++) {
      asistenciaList.add(alumnos[i].copyWith(presente: attendance[i]));
    }

    await guardarAsistenciasUseCase.call(widget.idSesion, asistenciaList);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Asistencia guardada')),
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0C2A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A0C2A),
        title: const Text('Asistencias'),
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: alumnos.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                      leading: const CircleAvatar(
                        backgroundColor: Colors.greenAccent,
                        child: Icon(Icons.person, color: Colors.black),
                      ),
                      title: Text(
                        alumnos[index].nombre,
                        style: const TextStyle(color: Colors.white),
                      ),
                      trailing: Checkbox(
                        value: attendance[index],
                        onChanged: (value) {
                          setState(() {
                            attendance[index] = value!;
                          });
                        },
                        checkColor: Colors.white,
                        activeColor: Colors.deepPurpleAccent,
                      ),
                    );
                  },
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  TextButton(
                    onPressed: () {
                      setState(() {
                        attendance = List.generate(attendance.length, (_) => false);
                      });
                    },
                    child: const Text(
                      'Cancelar',
                      style: TextStyle(color: Colors.greenAccent, fontSize: 16),
                    ),
                  ),
                  TextButton(
                    onPressed: _guardarAsistencias,
                    child: const Text(
                      'Guardar',
                      style: TextStyle(color: Colors.greenAccent, fontSize: 16),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }
}
