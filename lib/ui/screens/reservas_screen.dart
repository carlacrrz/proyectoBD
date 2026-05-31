import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/app_provider.dart';
import '../../models/reserva.dart';
import '../../models/huesped.dart';
import '../../models/habitacion.dart';
import '../theme/app_theme.dart';

class ReservasScreen extends StatelessWidget {
  const ReservasScreen({super.key});

  void _showAddReservaDialog(BuildContext context) {
    final provider = Provider.of<AppProvider>(context, listen: false);
    Huesped? selectedHuesped;
    Habitacion? selectedHabitacion;
    DateTime? fechaEntrada = DateTime.now();
    DateTime? fechaSalida = DateTime.now().add(const Duration(days: 1));

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: const Text('Crear Nueva Reserva'),
              content: SingleChildScrollView(
                child: Container(
                  width: 400,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      DropdownButtonFormField<Huesped>(
                        decoration: const InputDecoration(labelText: 'Huésped'),
                        items: provider.huespedes.map((h) => DropdownMenuItem(
                          value: h,
                          child: Text('${h.nombre} ${h.apellido} - ${h.documentoIdentidad}'),
                        )).toList(),
                        onChanged: (val) => setState(() => selectedHuesped = val),
                      ),
                      const SizedBox(height: 16),
                      DropdownButtonFormField<Habitacion>(
                        decoration: const InputDecoration(labelText: 'Habitación Disponible'),
                        items: provider.habitaciones
                          .where((h) => h.estado.toLowerCase() == 'disponible')
                          .map((h) => DropdownMenuItem(
                            value: h,
                            child: Text('Hab. ${h.numeroHabitacion} - ${h.nombreTipo} (\$${h.precioPorNoche})'),
                          )).toList(),
                        onChanged: (val) => setState(() => selectedHabitacion = val),
                      ),
                      const SizedBox(height: 16),
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        title: const Text('Fecha de Entrada'),
                        subtitle: Text(fechaEntrada!.toLocal().toString().split(' ')[0]),
                        trailing: const Icon(Icons.calendar_today),
                        onTap: () async {
                          final date = await showDatePicker(
                            context: context,
                            initialDate: fechaEntrada!,
                            firstDate: DateTime.now(),
                            lastDate: DateTime(2030),
                          );
                          if (date != null) setState(() => fechaEntrada = date);
                        },
                      ),
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        title: const Text('Fecha de Salida'),
                        subtitle: Text(fechaSalida!.toLocal().toString().split(' ')[0]),
                        trailing: const Icon(Icons.calendar_today),
                        onTap: () async {
                          final date = await showDatePicker(
                            context: context,
                            initialDate: fechaSalida!,
                            firstDate: fechaEntrada!,
                            lastDate: DateTime(2030),
                          );
                          if (date != null) setState(() => fechaSalida = date);
                        },
                      ),
                    ],
                  ),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Cancelar'),
                ),
                ElevatedButton(
                  onPressed: () {
                    if (selectedHuesped != null && selectedHabitacion != null) {
                      final r = Reserva(
                        idHuesped: selectedHuesped!.idHuesped!,
                        idHabitacion: selectedHabitacion!.idHabitacion!,
                        idUsuario: provider.currentUser?.idUsuario ?? 1, // Default or logged user
                        fechaEntrada: fechaEntrada!,
                        fechaSalida: fechaSalida!,
                        estadoReserva: 'Activa',
                      );
                      provider.addReserva(r);
                      Navigator.pop(context);
                    }
                  },
                  child: const Text('Confirmar Reserva'),
                ),
              ],
            );
          }
        );
      }
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AppProvider>(
      builder: (context, provider, child) {
        return Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Historial de Reservas', style: TextStyle(fontSize: 18, color: AppTheme.textMutedColor)),
                  ElevatedButton.icon(
                    onPressed: () => _showAddReservaDialog(context),
                    icon: const Icon(Icons.add),
                    label: const Text('Nueva Reserva'),
                  )
                ],
              ),
              const SizedBox(height: 24),
              Expanded(
                child: Card(
                  child: ListView(
                    children: [
                      DataTable(
                        columns: const [
                          DataColumn(label: Text('ID')),
                          DataColumn(label: Text('Huésped')),
                          DataColumn(label: Text('Habitación')),
                          DataColumn(label: Text('Entrada')),
                          DataColumn(label: Text('Salida')),
                          DataColumn(label: Text('Estado')),
                        ],
                        rows: provider.reservas.map((r) => DataRow(
                          cells: [
                            DataCell(Text('#${r.idReserva}')),
                            DataCell(Text(r.huespedNombreCompleto ?? '-')),
                            DataCell(Text(r.numeroHabitacion ?? '-')),
                            DataCell(Text(r.fechaEntrada.toLocal().toString().split(' ')[0])),
                            DataCell(Text(r.fechaSalida.toLocal().toString().split(' ')[0])),
                            DataCell(
                              Container(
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
                              )
                            ),
                          ],
                        )).toList(),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      }
    );
  }
}
