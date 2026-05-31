import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/app_provider.dart';
import '../../models/huesped.dart';
import '../theme/app_theme.dart';

class HuespedesScreen extends StatelessWidget {
  const HuespedesScreen({super.key});

  void _showAddHuespedDialog(BuildContext context) {
    final nombreController = TextEditingController();
    final apellidoController = TextEditingController();
    final documentoController = TextEditingController();
    final telefonoController = TextEditingController();
    final emailController = TextEditingController();
    final direccionController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Registrar Nuevo Huésped'),
        content: SingleChildScrollView(
          child: Container(
            width: 400,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(controller: nombreController, decoration: const InputDecoration(labelText: 'Nombre')),
                const SizedBox(height: 16),
                TextField(controller: apellidoController, decoration: const InputDecoration(labelText: 'Apellido')),
                const SizedBox(height: 16),
                TextField(controller: documentoController, decoration: const InputDecoration(labelText: 'Documento de Identidad')),
                const SizedBox(height: 16),
                TextField(controller: telefonoController, decoration: const InputDecoration(labelText: 'Teléfono')),
                const SizedBox(height: 16),
                TextField(controller: emailController, decoration: const InputDecoration(labelText: 'Email')),
                const SizedBox(height: 16),
                TextField(controller: direccionController, decoration: const InputDecoration(labelText: 'Dirección')),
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
              final nuevo = Huesped(
                nombre: nombreController.text,
                apellido: apellidoController.text,
                documentoIdentidad: documentoController.text,
                telefono: telefonoController.text,
                email: emailController.text,
                direccion: direccionController.text,
              );
              Provider.of<AppProvider>(context, listen: false).addHuesped(nuevo);
              Navigator.pop(context);
            },
            child: const Text('Guardar'),
          ),
        ],
      ),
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
                  const Text('Directorio de Huéspedes', style: TextStyle(fontSize: 18, color: AppTheme.textMutedColor)),
                  ElevatedButton.icon(
                    onPressed: () => _showAddHuespedDialog(context),
                    icon: const Icon(Icons.add),
                    label: const Text('Registrar Huésped'),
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
                          DataColumn(label: Text('Documento')),
                          DataColumn(label: Text('Nombre Completo')),
                          DataColumn(label: Text('Teléfono')),
                          DataColumn(label: Text('Email')),
                        ],
                        rows: provider.huespedes.map((h) => DataRow(
                          cells: [
                            DataCell(Text(h.documentoIdentidad)),
                            DataCell(Text('${h.nombre} ${h.apellido}', style: const TextStyle(fontWeight: FontWeight.w600))),
                            DataCell(Text(h.telefono ?? '-')),
                            DataCell(Text(h.email ?? '-')),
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
