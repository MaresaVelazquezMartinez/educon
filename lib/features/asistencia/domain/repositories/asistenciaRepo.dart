import '../entities/alumnoasistencia.dart';

abstract class AsistenciaRepository {
  Future<List<AlumnoAsistencia>> obtenerAlumnosPorGrupo(int idGrupo);
  Future<void> guardarAsistencias(String idSesion, List<AlumnoAsistencia> alumnos);
}
