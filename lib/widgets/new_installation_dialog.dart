import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/installation.dart';
import '../providers/ftth_provider.dart';
import '../theme/app_theme.dart';

class NewInstallationDialog extends StatefulWidget {
  const NewInstallationDialog({Key? key}) : super(key: key);

  static void show(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppTheme.bgCard,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) => const NewInstallationDialog(),
    );
  }

  @override
  State<NewInstallationDialog> createState() => _NewInstallationDialogState();
}

class _NewInstallationDialogState extends State<NewInstallationDialog> {
  final _clientCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _addressCtrl = TextEditingController();
  final _napCtrl = TextEditingController(text: 'NAP-A01');
  final _portCtrl = TextEditingController(text: '1');
  final _planCtrl = TextEditingController(text: '100 Mbps Simétrico');

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<FTTHProvider>(context, listen: false);

    return Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 20,
        bottom: MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Crear Orden de Instalación FTTH', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
              IconButton(icon: const Icon(Icons.close, color: Colors.white), onPressed: () => Navigator.pop(context)),
            ],
          ),
          const Divider(color: AppTheme.borderDark),
          const SizedBox(height: 10),
          TextField(
            controller: _clientCtrl,
            decoration: const InputDecoration(labelText: 'Nombre del Cliente:', border: OutlineInputBorder()),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _phoneCtrl,
            keyboardType: TextInputType.phone,
            decoration: const InputDecoration(labelText: 'Teléfono / WhatsApp:', border: OutlineInputBorder()),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _addressCtrl,
            decoration: const InputDecoration(labelText: 'Dirección:', border: OutlineInputBorder()),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _napCtrl,
                  decoration: const InputDecoration(labelText: 'Caja NAP:', border: OutlineInputBorder()),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: TextField(
                  controller: _portCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'Puerto NAP:', border: OutlineInputBorder()),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: () {
                if (_clientCtrl.text.isNotEmpty) {
                  final newInst = InstallationModel(
                    id: DateTime.now().millisecondsSinceEpoch.toString(),
                    code: 'INS-${1000 + provider.installations.length}',
                    clientName: _clientCtrl.text,
                    clientPhone: _phoneCtrl.text.isNotEmpty ? _phoneCtrl.text : '+58 414 1234567',
                    address: _addressCtrl.text.isNotEmpty ? _addressCtrl.text : 'Calle Principal #45',
                    napBox: _napCtrl.text,
                    assignedPort: int.tryParse(_portCtrl.text) ?? 1,
                    status: 'Factibilidad Pendiente',
                    currentPhase: 1,
                    technician: 'Cuadrilla 1',
                    date: 'Hoy',
                    priority: 'MEDIA',
                    plan: _planCtrl.text,
                    proofs: [],
                  );
                  provider.addInstallation(newInst);
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('✅ Orden ${newInst.code} creada con éxito'), backgroundColor: AppTheme.emeraldAccent),
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.cyanAccent,
                foregroundColor: Colors.black,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text('Guardar y Asignar Orden', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
            ),
          ),
        ],
      ),
    );
  }
}
