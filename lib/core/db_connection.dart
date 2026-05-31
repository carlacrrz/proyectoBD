import 'package:mysql1/mysql1.dart';

class DbConnection {
  static final DbConnection _instance = DbConnection._internal();
  factory DbConnection() => _instance;

  DbConnection._internal();

  MySqlConnection? _connection;

  // Parámetros de conexión a la base de datos
  // Configurables según el entorno
  final String _host = 'localhost'; // o la IP del servidor remoto
  final int _port = 3306;
  final String _user = 'root'; // Usuario por defecto asumiendo XAMPP o similar
  final String _password = 'celebrini13';
  final String _db = 'Hotel';

  Future<MySqlConnection> getConnection() async {
    if (_connection != null) {
      return _connection!;
    }

    final settings = ConnectionSettings(
      host: _host,
      port: _port,
      user: _user,
      password: _password,
      db: _db,
    );

    try {
      _connection = await MySqlConnection.connect(settings);
      print('✅ Conectado a MySQL Exitosamente');
      return _connection!;
    } catch (e) {
      print('❌ Error al conectar a MySQL: $e');
      rethrow;
    }
  }

  Future<void> closeConnection() async {
    if (_connection != null) {
      await _connection!.close();
      _connection = null;
      print('Cerrada la conexión a MySQL');
    }
  }
}
