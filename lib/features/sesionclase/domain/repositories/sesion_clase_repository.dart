import '../entities/sesion_clase.dart';

abstract class SesionClaseRepository {
  Future<void> crearSesion(SesionClase sesion);
  Future<SesionClase?> obtenerUltimaSesionPorGrupo(int idGrupo);
  Future<List<SesionClase>> obtenerSesionesPorDocente(int idDocente); // 👈 nuevo
}
