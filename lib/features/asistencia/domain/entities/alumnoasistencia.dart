class AlumnoAsistencia {
  final int id;
  final String nombre;
  bool presente;

  AlumnoAsistencia({required this.id, required this.nombre, this.presente = true});

  AlumnoAsistencia copyWith({bool? presente}) {
    return AlumnoAsistencia(
      id: id,
      nombre: nombre,
      presente: presente ?? this.presente,
    );
  }
}
