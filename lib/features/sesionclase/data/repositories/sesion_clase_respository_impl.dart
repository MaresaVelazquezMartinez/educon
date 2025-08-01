import '../../domain/entities/sesion_clase.dart';
import '../../domain/repositories/sesion_clase_repository.dart';
import '../datasources/sesion_clase_remote_datasource.dart';
import '../models/sesion_clase_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SesionClaseRepositoryImpl implements SesionClaseRepository {
  final SesionClaseRemoteDataSource dataSource;
  final supabase = Supabase.instance.client;

  SesionClaseRepositoryImpl(this.dataSource);

  @override
  Future<void> crearSesion(SesionClase sesion) {
    final model = SesionClaseModel(
      idSesion: sesion.idSesion,
      idGrupo: sesion.idGrupo,
      fechaHora: sesion.fechaHora,
      qrToken: sesion.qrToken,
      creadoPor: sesion.creadoPor,
    );
    return dataSource.crearSesion(model);
  }

  @override
  Future<List<SesionClase>> obtenerSesionesPorGrupo(int idGrupo) async {
    final rawList = await dataSource.obtenerSesionesPorGrupo(idGrupo);
    return rawList.map((map) => SesionClaseModel.fromMap(map)).toList();
  }
  @override
  Future<List<SesionClase>> obtenerSesionesPorDocente(int idDocente) async {
    final supabase = Supabase.instance.client;

    final response = await supabase
        .from('sesion_clase')
        .select('*')
        .eq('creado_por', idDocente)
        .order('fecha_hora', ascending: false);

    return response.map((json) => SesionClaseModel.fromMap(json)).toList(); // 👈 usa Model, no fromJson
  }
  @override
  Future<SesionClase?> obtenerUltimaSesionPorGrupo(int idGrupo) async {
    final response = await supabase
        .from('sesion_clase')
        .select()
        .eq('id_grupo', idGrupo)
        .order('fecha_hora', ascending: false)
        .limit(1)
        .single();

    if (response == null) return null;
    return SesionClaseModel.fromMap(response);

    //return SesionClase.fromMap(response);
  }


}
