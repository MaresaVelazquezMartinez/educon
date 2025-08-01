import 'package:supabase_flutter/supabase_flutter.dart';
import 'sesion_clase_remote_datasource.dart';
import '../models/sesion_clase_model.dart';

class SesionClaseRemoteDataSourceImpl implements SesionClaseRemoteDataSource {
  final SupabaseClient client;

  SesionClaseRemoteDataSourceImpl(this.client);

  @override
  Future<void> crearSesion(SesionClaseModel sesion) async {
    await client.from('sesion_clase').insert(sesion.toMap());
  }

  @override
  Future<List<Map<String, dynamic>>> obtenerSesionesPorGrupo(int idGrupo) async {
    final response = await client
        .from('sesion_clase')
        .select()
        .eq('id_grupo', idGrupo);
    if (response == null) return [];
    return List<Map<String, dynamic>>.from(response);
  }
}
