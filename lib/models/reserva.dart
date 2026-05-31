class Reserva {
  final int? idReserva;
  final int idHuesped;
  final int idHabitacion;
  final int idUsuario;
  final DateTime fechaEntrada;
  final DateTime fechaSalida;
  final String estadoReserva;

  // Propiedades adicionales (Join)
  final String? huespedNombreCompleto;
  final String? numeroHabitacion;

  Reserva({
    this.idReserva,
    required this.idHuesped,
    required this.idHabitacion,
    required this.idUsuario,
    required this.fechaEntrada,
    required this.fechaSalida,
    required this.estadoReserva,
    this.huespedNombreCompleto,
    this.numeroHabitacion,
  });

  factory Reserva.fromMap(Map<String, dynamic> map) {
    return Reserva(
      idReserva: map['IDReserva'] as int?,
      idHuesped: map['IDHuesped'] as int,
      idHabitacion: map['IDHabitacion'] as int,
      idUsuario: map['IDUsuario'] as int,
      fechaEntrada: map['FechaEntrada'] is DateTime ? map['FechaEntrada'] : DateTime.parse(map['FechaEntrada'].toString()),
      fechaSalida: map['FechaSalida'] is DateTime ? map['FechaSalida'] : DateTime.parse(map['FechaSalida'].toString()),
      estadoReserva: map['EstadoReserva'] as String,
      huespedNombreCompleto: map['HuespedNombreCompleto'] as String?,
      numeroHabitacion: map['NumeroHabitacion'] as String?,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'IDReserva': idReserva,
      'IDHuesped': idHuesped,
      'IDHabitacion': idHabitacion,
      'IDUsuario': idUsuario,
      'FechaEntrada': fechaEntrada.toIso8601String().split('T').first,
      'FechaSalida': fechaSalida.toIso8601String().split('T').first,
      'EstadoReserva': estadoReserva,
    };
  }
}
