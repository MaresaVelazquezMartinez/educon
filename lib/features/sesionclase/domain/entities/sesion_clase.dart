class SesionClase {
  final String idSesion; // UUID
  final int idGrupo;
  final DateTime fechaHora;
  final String qrToken;
  final int creadoPor; // id del docente

  SesionClase({
    required this.idSesion,
    required this.idGrupo,
    required this.fechaHora,
    required this.qrToken,
    required this.creadoPor,
  });
}
