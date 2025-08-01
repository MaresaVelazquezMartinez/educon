import '../models/sesion_clase_model.dart';

abstract class SesionClaseRemoteDataSource {
  Future<void> crearSesion(SesionClaseModel sesion);

  Future<List<Map<String, dynamic>>> obtenerSesionesPorGrupo(int idGrupo);
}
