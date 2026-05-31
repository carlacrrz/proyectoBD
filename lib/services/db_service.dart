import 'package:mysql1/mysql1.dart';
import '../core/db_connection.dart';
import '../models/huesped.dart';
import '../models/habitacion.dart';
import '../models/reserva.dart';
import '../models/usuario.dart';
import '../models/tipo_habitacion.dart';

class DbService {
  final DbConnection _db = DbConnection();

  Future<Usuario?> login(String username, String passwordHash) async {
    final conn = await _db.getConnection();
    var results = await conn.query(
      'SELECT * FROM Usuarios WHERE Username = ? AND PasswordHash = ?',
      [username, passwordHash],
    );

    if (results.isNotEmpty) {
      return Usuario.fromMap(results.first.fields);
    }
    return null;
  }

  // --- HUESPEDES ---
  Future<List<Huesped>> getHuespedes() async {
    final conn = await _db.getConnection();
    var results = await conn.query('SELECT * FROM Huespedes ORDER BY IDHuesped DESC');
    return results.map((r) => Huesped.fromMap(r.fields)).toList();
  }

  Future<void> addHuesped(Huesped huesped) async {
    final conn = await _db.getConnection();
    await conn.query(
      'INSERT INTO Huespedes (Nombre, Apellido, DocumentoIdentidad, Telefono, Email, Direccion) VALUES (?, ?, ?, ?, ?, ?)',
      [huesped.nombre, huesped.apellido, huesped.documentoIdentidad, huesped.telefono, huesped.email, huesped.direccion],
    );
  }

  // --- HABITACIONES ---
  Future<List<Habitacion>> getHabitaciones() async {
    final conn = await _db.getConnection();
    var results = await conn.query('''
      SELECT h.*, t.NombreTipo, t.CapacidadMax 
      FROM Habitaciones h
      JOIN TiposHabitacion t ON h.IDTipo = t.IDTipo
      ORDER BY h.NumeroHabitacion ASC
    ''');
    return results.map((r) => Habitacion.fromMap(r.fields)).toList();
  }

  Future<void> updateEstadoHabitacion(int idHabitacion, String estado) async {
    final conn = await _db.getConnection();
    await conn.query(
      'UPDATE Habitaciones SET Estado = ? WHERE IDHabitacion = ?',
      [estado, idHabitacion],
    );
  }

  // --- RESERVAS ---
  Future<List<Reserva>> getReservas() async {
    final conn = await _db.getConnection();
    var results = await conn.query('''
      SELECT r.*, 
             CONCAT(hues.Nombre, ' ', hues.Apellido) as HuespedNombreCompleto,
             hab.NumeroHabitacion
      FROM Reservas r
      JOIN Huespedes hues ON r.IDHuesped = hues.IDHuesped
      JOIN Habitaciones hab ON r.IDHabitacion = hab.IDHabitacion
      ORDER BY r.FechaEntrada DESC
    ''');
    return results.map((r) => Reserva.fromMap(r.fields)).toList();
  }

  Future<void> addReserva(Reserva reserva) async {
    final conn = await _db.getConnection();
    // Iniciar transacción
    await conn.transaction((ctx) async {
      await ctx.query(
        'INSERT INTO Reservas (IDHuesped, IDHabitacion, IDUsuario, FechaEntrada, FechaSalida, EstadoReserva) VALUES (?, ?, ?, ?, ?, ?)',
        [reserva.idHuesped, reserva.idHabitacion, reserva.idUsuario, reserva.fechaEntrada.toIso8601String().split('T').first, reserva.fechaSalida.toIso8601String().split('T').first, reserva.estadoReserva],
      );
      
      // Actualizar estado de habitación a Ocupada si la reserva inicia hoy (simplificado)
      await ctx.query(
        'UPDATE Habitaciones SET Estado = "Ocupada" WHERE IDHabitacion = ?',
        [reserva.idHabitacion],
      );
    });
  }

  Future<List<TipoHabitacion>> getTiposHabitacion() async {
    final conn = await _db.getConnection();
    var results = await conn.query('SELECT * FROM TiposHabitacion');
    return results.map((r) => TipoHabitacion.fromMap(r.fields)).toList();
  }
}
