class Habitacion {
  final int? idHabitacion;
  final String numeroHabitacion;
  final int idTipo;
  final double precioPorNoche;
  final String estado;

  // Propiedades adicionales (Join)
  final String? nombreTipo;
  final int? capacidadMax;

  Habitacion({
    this.idHabitacion,
    required this.numeroHabitacion,
    required this.idTipo,
    required this.precioPorNoche,
    required this.estado,
    this.nombreTipo,
    this.capacidadMax,
  });

  factory Habitacion.fromMap(Map<String, dynamic> map) {
    return Habitacion(
      idHabitacion: map['IDHabitacion'] as int?,
      numeroHabitacion: map['NumeroHabitacion'] as String,
      idTipo: map['IDTipo'] as int,
      // mysql1 returns Decimal sometimes, need to parse to double safely
      precioPorNoche: double.tryParse(map['PrecioPorNoche'].toString()) ?? 0.0,
      estado: map['Estado'] as String,
      nombreTipo: map['NombreTipo'] as String?,
      capacidadMax: map['CapacidadMax'] as int?,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'IDHabitacion': idHabitacion,
      'NumeroHabitacion': numeroHabitacion,
      'IDTipo': idTipo,
      'PrecioPorNoche': precioPorNoche,
      'Estado': estado,
    };
  }
}
