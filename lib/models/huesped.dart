class Huesped {
  final int? idHuesped;
  final String nombre;
  final String apellido;
  final String documentoIdentidad;
  final String? telefono;
  final String? email;
  final String? direccion;

  Huesped({
    this.idHuesped,
    required this.nombre,
    required this.apellido,
    required this.documentoIdentidad,
    this.telefono,
    this.email,
    this.direccion,
  });

  factory Huesped.fromMap(Map<String, dynamic> map) {
    return Huesped(
      idHuesped: map['IDHuesped'] as int?,
      nombre: map['Nombre'] as String,
      apellido: map['Apellido'] as String,
      documentoIdentidad: map['DocumentoIdentidad'] as String,
      telefono: map['Telefono'] as String?,
      email: map['Email'] as String?,
      direccion: map['Direccion'] as String?,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'IDHuesped': idHuesped,
      'Nombre': nombre,
      'Apellido': apellido,
      'DocumentoIdentidad': documentoIdentidad,
      'Telefono': telefono,
      'Email': email,
      'Direccion': direccion,
    };
  }
}
