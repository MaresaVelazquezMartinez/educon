import '../entities/sesion_clase.dart';
import '../repositories/sesion_clase_repository.dart';

class CrearSesionUseCase {
  final SesionClaseRepository repository;

  CrearSesionUseCase(this.repository);

  Future<void> call(SesionClase sesion) {
    return repository.crearSesion(sesion);
  }


}
