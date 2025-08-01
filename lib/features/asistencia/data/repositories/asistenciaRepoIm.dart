import '../../domain/entities/alumnoasistencia.dart';
import '../../domain/repositories/asistenciaRepo.dart';
import '../datasources/asistenciaData.dart';
import '../models/asistenciaModels.dart';

class AsistenciaRepositoryImpl implements AsistenciaRepository {
  final AsistenciaRemoteDataSource dataSource;
  AsistenciaRepositoryImpl(this.dataSource);

  @override
  Future<List<AlumnoAsistencia>> obtenerAlumnosPorGrupo(int idGrupo) async {
    final result = await dataSource.fetchAlumnosPorGrupo(idGrupo);
    return result.map((e) => AlumnoModel.fromMap(e)).toList();
  }

  Future<void> guardarAsistencias(String idSesion, List<AlumnoAsistencia> alumnos) async {
    final data = alumnos.map((a) => {
      'id_alumno': a.id,
      'estado': a.presente ? 'Asistencia' : 'Falta',
    }).toList();

    await dataSource.saveAsistencias(idSesion, data);
  }

}
