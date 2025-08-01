import '../entities/alumnoasistencia.dart';
import '../repositories/asistenciaRepo.dart';

class GuardarAsistencias {
  final AsistenciaRepository repository;
  GuardarAsistencias(this.repository);

  Future<void> call(String idSesion, List<AlumnoAsistencia> alumnos) async {
    await repository.guardarAsistencias(idSesion, alumnos);
  }
}

