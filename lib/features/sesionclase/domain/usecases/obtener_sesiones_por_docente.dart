import '../entities/sesion_clase.dart';
import '../repositories/sesion_clase_repository.dart';

class ObtenerSesionesPorDocente {
  final SesionClaseRepository repository;

  ObtenerSesionesPorDocente(this.repository);

  Future<List<SesionClase>> call(int idDocente) {
    return repository.obtenerSesionesPorDocente(idDocente);
  }
}
