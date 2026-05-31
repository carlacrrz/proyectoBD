import 'package:flutter/material.dart';
import '../models/huesped.dart';
import '../models/habitacion.dart';
import '../models/reserva.dart';
import '../models/usuario.dart';
import '../services/db_service.dart';

class AppProvider with ChangeNotifier {
  final DbService _dbService = DbService();

  Usuario? currentUser;
  bool isLoading = false;
  String? errorMessage;

  List<Huesped> huespedes = [];
  List<Habitacion> habitaciones = [];
  List<Reserva> reservas = [];

  // --- Auth ---
  Future<bool> login(String username, String password) async {
    _setLoading(true);
    try {
      final user = await _dbService.login(username, password); // Contraseñas deberían estar hasheadas en produccion
      if (user != null) {
        currentUser = user;
        notifyListeners();
        _setLoading(false);
        return true;
      }
      errorMessage = 'Usuario o contraseña incorrectos';
      _setLoading(false);
      return false;
    } catch (e) {
      errorMessage = 'Error de conexión: $e';
      _setLoading(false);
      return false;
    }
  }

  void logout() {
    currentUser = null;
    notifyListeners();
  }

  // --- Data Fetching ---
  Future<void> fetchData() async {
    _setLoading(true);
    try {
      huespedes = await _dbService.getHuespedes();
      habitaciones = await _dbService.getHabitaciones();
      reservas = await _dbService.getReservas();
      errorMessage = null;
    } catch (e) {
      errorMessage = 'Error al cargar datos: $e';
      print(errorMessage);
    }
    _setLoading(false);
  }

  Future<void> addHuesped(Huesped huesped) async {
    await _dbService.addHuesped(huesped);
    await fetchData(); // Refresh data
  }

  Future<void> addReserva(Reserva reserva) async {
    await _dbService.addReserva(reserva);
    await fetchData();
  }

  Future<void> updateHabitacionEstado(int id, String estado) async {
    await _dbService.updateEstadoHabitacion(id, estado);
    await fetchData();
  }

  void _setLoading(bool value) {
    isLoading = value;
    notifyListeners();
  }
}
