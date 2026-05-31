import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../providers/app_provider.dart';
import '../theme/app_theme.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AppProvider>(
      builder: (context, provider, child) {
        if (provider.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        final int totalHuespedes = provider.huespedes.length;
        final int totalHabitaciones = provider.habitaciones.length;
        final int habitacionesOcupadas = provider.habitaciones.where((h) => h.estado == 'Ocupada').length;
        final int reservasActivas = provider.reservas.where((r) => r.estadoReserva == 'Activa').length;

        double ocupacion = totalHabitaciones > 0 ? (habitacionesOcupadas / totalHabitaciones) * 100 : 0;

        return SingleChildScrollView(
          padding: const EdgeInsets.all(32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Info Cards
              Row(
                children: [
                  Expanded(child: _buildStatCard(context, 'Huéspedes Totales', totalHuespedes.toString(), Icons.people, Colors.blue)),
                  const SizedBox(width: 24),
                  Expanded(child: _buildStatCard(context, 'Ocupación', '${ocupacion.toStringAsFixed(1)}%', Icons.pie_chart, AppTheme.secondaryColor)),
                  const SizedBox(width: 24),
                  Expanded(child: _buildStatCard(context, 'Reservas Activas', reservasActivas.toString(), Icons.calendar_today, Colors.orange)),
                  const SizedBox(width: 24),
                  Expanded(child: _buildStatCard(context, 'Habitaciones Disp.', (totalHabitaciones - habitacionesOcupadas).toString(), Icons.meeting_room, AppTheme.primaryColor)),
                ],
              ),
              const SizedBox(height: 32),
              // Charts / Lists
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 2,
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Estado de Habitaciones', style: Theme.of(context).textTheme.titleLarge),
                            const SizedBox(height: 24),
                            SizedBox(
                              height: 300,
                              child: PieChart(
                                PieChartData(
                                  sectionsSpace: 2,
                                  centerSpaceRadius: 60,
                                  sections: [
                                    PieChartSectionData(
                                      color: AppTheme.secondaryColor,
                                      value: (totalHabitaciones - habitacionesOcupadas).toDouble(),
                                      title: 'Disponibles',
                                      radius: 80,
                                      titleStyle: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)
                                    ),
                                    PieChartSectionData(
                                      color: Colors.redAccent,
                                      value: habitacionesOcupadas.toDouble(),
                                      title: 'Ocupadas',
                                      radius: 80,
                                      titleStyle: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)
                                    ),
                                  ],
                                )
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 24),
                  Expanded(
                    flex: 3,
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Últimas Reservas', style: Theme.of(context).textTheme.titleLarge),
                            const SizedBox(height: 16),
                            if (provider.reservas.isEmpty)
                              const Text('No hay reservas recientes')
                            else
                              ListView.separated(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: provider.reservas.length > 5 ? 5 : provider.reservas.length,
                                separatorBuilder: (context, index) => const Divider(),
                                itemBuilder: (context, index) {
                                  final r = provider.reservas[index];
                                  return ListTile(
                                    contentPadding: EdgeInsets.zero,
                                    leading: CircleAvatar(
                                      backgroundColor: AppTheme.primaryColor.withOpacity(0.1),
                                      child: const Icon(Icons.person, color: AppTheme.primaryColor),
                                    ),
                                    title: Text(r.huespedNombreCompleto ?? 'Desconocido'),
                                    subtitle: Text('Habitación ${r.numeroHabitacion} | ${r.fechaEntrada.toLocal().toString().split(' ')[0]}'),
                                    trailing: Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                      decoration: BoxDecoration(
                                        color: r.estadoReserva == 'Activa' ? Colors.green.withOpacity(0.1) : Colors.grey.withOpacity(0.1),
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                      child: Text(
                                        r.estadoReserva,
                                        style: TextStyle(
                                          color: r.estadoReserva == 'Activa' ? Colors.green : Colors.grey.shade700,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              )
            ],
          ),
        );
      }
    );
  }

  Widget _buildStatCard(BuildContext context, String title, String value, IconData icon, Color color) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 32),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: TextStyle(color: Colors.grey.shade600, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 4),
                  Text(value, style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
