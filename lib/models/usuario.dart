class Usuario {
  final int? idUsuario;
  final String nombreCompleto;
  final String username;
  final String passwordHash;
  final String rol;

  Usuario({
    this.idUsuario,
    required this.nombreCompleto,
    required this.username,
    required this.passwordHash,
    required this.rol,
  });

  factory Usuario.fromMap(Map<String, dynamic> map) {
    return Usuario(
      idUsuario: map['IDUsuario'] as int?,
      nombreCompleto: map['NombreCompleto'] as String,
      username: map['Username'] as String,
      passwordHash: map['PasswordHash'] as String,
      rol: map['Rol'] as String,
    );
  }
}
