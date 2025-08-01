import '../entities/alumnoasistencia.dart';
import '../repositories/asistenciaRepo.dart';

class ObtenerAlumnosPorGrupo {
  final AsistenciaRepository repository;
  ObtenerAlumnosPorGrupo(this.repository);

  Future<List<AlumnoAsistencia>> call(int idGrupo) async {
    return await repository.obtenerAlumnosPorGrupo(idGrupo);
  }
}
