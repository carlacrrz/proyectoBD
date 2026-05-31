import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/app_provider.dart';
import '../../models/habitacion.dart';
import '../theme/app_theme.dart';

class HabitacionesScreen extends StatelessWidget {
  const HabitacionesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AppProvider>(
      builder: (context, provider, child) {
        return Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Inventario de Habitaciones', style: TextStyle(fontSize: 18, color: AppTheme.textMutedColor)),
              const SizedBox(height: 24),
              Expanded(
                child: GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 1.5,
                  ),
                  itemCount: provider.habitaciones.length,
                  itemBuilder: (context, index) {
                    final h = provider.habitaciones[index];
                    return _buildHabitacionCard(context, h);
                  },
                ),
              ),
            ],
          ),
        );
      }
    );
  }

  Widget _buildHabitacionCard(BuildContext context, Habitacion h) {
    Color statusColor;
    IconData statusIcon;

    switch (h.estado.toLowerCase()) {
      case 'disponible':
        statusColor = AppTheme.secondaryColor;
        statusIcon = Icons.check_circle;
        break;
      case 'ocupada':
        statusColor = Colors.redAccent;
        statusIcon = Icons.do_not_disturb_on;
        break;
      case 'mantenimiento':
        statusColor = Colors.orange;
        statusIcon = Icons.build;
        break;
      default:
        statusColor = Colors.grey;
        statusIcon = Icons.help;
    }

    return Card(
      child: InkWell(
        onTap: () {
          _showChangeStatusDialog(context, h);
        },
        child: Container(
          decoration: BoxDecoration(
            border: Border(top: BorderSide(color: statusColor, width: 4)),
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    h.numeroHabitacion,
                    style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  Icon(statusIcon, color: statusColor),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(h.nombreTipo ?? 'Desconocido', style: TextStyle(color: Colors.grey.shade700, fontWeight: FontWeight.w600)),
                  Text('\$${h.precioPorNoche.toStringAsFixed(2)} / noche', style: TextStyle(color: Colors.grey.shade500)),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: statusColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      h.estado,
                      style: TextStyle(color: statusColor, fontWeight: FontWeight.bold, fontSize: 12),
                    ),
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  void _showChangeStatusDialog(BuildContext context, Habitacion h) {
    showDialog(
      context: context,
      builder: (context) {
        String selectedStatus = h.estado;
        return AlertDialog(
          title: Text('Cambiar Estado: Hab. ${h.numeroHabitacion}'),
          content: StatefulBuilder(
            builder: (context, setState) {
              return DropdownButton<String>(
                value: selectedStatus,
                isExpanded: true,
                items: ['Disponible', 'Ocupada', 'Mantenimiento']
                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
                onChanged: (val) {
                  if (val != null) setState(() => selectedStatus = val);
                },
              );
            }
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancelar')),
            ElevatedButton(
              onPressed: () {
                Provider.of<AppProvider>(context, listen: false)
                  .updateHabitacionEstado(h.idHabitacion!, selectedStatus);
                Navigator.pop(context);
              },
              child: const Text('Guardar Cambios'),
            )
          ],
        );
      }
    );
  }
}
