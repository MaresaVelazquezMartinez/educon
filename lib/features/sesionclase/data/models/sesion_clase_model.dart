import '../../domain/entities/sesion_clase.dart';

class SesionClaseModel extends SesionClase {
  SesionClaseModel({
    required String idSesion,
    required int idGrupo,
    required DateTime fechaHora,
    required String qrToken,
    required int creadoPor,
  }) : super(
    idSesion: idSesion,
    idGrupo: idGrupo,
    fechaHora: fechaHora,
    qrToken: qrToken,
    creadoPor: creadoPor,
  );

  factory SesionClaseModel.fromMap(Map<String, dynamic> json) {
    return SesionClaseModel(
      idSesion: json['id_sesion'],
      idGrupo: json['id_grupo'],
      fechaHora: DateTime.parse(json['fecha_hora']),
      qrToken: json['qr_token'],
      creadoPor: json['creado_por'],
    );
  }


  Map<String, dynamic> toMap() {
    return {
      'id_sesion': idSesion,
      'id_grupo': idGrupo,
      'fecha_hora': fechaHora.toIso8601String(),
      'qr_token': qrToken,
      'creado_por': creadoPor,
    };
  }
}
