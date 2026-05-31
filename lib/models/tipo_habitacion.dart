class TipoHabitacion {
  final int? idTipo;
  final String nombreTipo;
  final int capacidadMax;
  final String? descripcion;

  TipoHabitacion({
    this.idTipo,
    required this.nombreTipo,
    required this.capacidadMax,
    this.descripcion,
  });

  factory TipoHabitacion.fromMap(Map<String, dynamic> map) {
    return TipoHabitacion(
      idTipo: map['IDTipo'] as int?,
      nombreTipo: map['NombreTipo'] as String,
      capacidadMax: map['CapacidadMax'] as int,
      descripcion: map['Descripcion'] as String?,
    );
  }
}
