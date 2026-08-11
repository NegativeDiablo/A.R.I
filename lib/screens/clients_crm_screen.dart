import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/client.dart';
import '../providers/ftth_provider.dart';
import '../theme/app_theme.dart';
import '../utils/whatsapp_helper.dart';

class ClientsCrmScreen extends StatelessWidget {
  const ClientsCrmScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<FTTHProvider>(context);

    return Scaffold(
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: provider.clients.length,
        itemBuilder: (context, index) {
          final client = provider.clients[index];
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.bgCard,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppTheme.borderDark),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(client.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.white)),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: client.status == 'ACTIVO' ? AppTheme.emeraldAccent.withValues(alpha: 0.2) : AppTheme.amberAccent.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(client.status, style: TextStyle(color: client.status == 'ACTIVO' ? AppTheme.emeraldAccent : AppTheme.amberAccent, fontSize: 10, fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text('${client.code} • ${client.phone}', style: const TextStyle(fontSize: 12, color: AppTheme.textMuted)),
                const SizedBox(height: 8),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('NAP: ${client.nap} P#${client.port}', style: const TextStyle(color: AppTheme.cyanAccent, fontWeight: FontWeight.bold, fontSize: 12)),
                    Text(client.signalDbm != null ? '${client.signalDbm} dBm' : 'En medición', style: const TextStyle(color: AppTheme.emeraldAccent, fontWeight: FontWeight.bold, fontSize: 12)),
                  ],
                ),
                const SizedBox(height: 12),

                // Client Action Buttons
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () {
                          WhatsAppHelper.launchWhatsApp(
                            context,
                            client.phone,
                            "👋 Estimado/a ${client.name}, le saludamos de OptiFiber 360 sobre su servicio FTTH (${client.plan}).",
                          );
                        },
                        icon: const Icon(Icons.chat_bubble_outline, size: 14),
                        label: const Text('WhatsApp', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppTheme.emeraldAccent,
                          side: const BorderSide(color: AppTheme.emeraldAccent),
                          padding: const EdgeInsets.symmetric(vertical: 8),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () {
                          _showClientDetailModal(context, client);
                        },
                        icon: const Icon(Icons.person, size: 14),
                        label: const Text('Ver Ficha', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppTheme.cyanAccent,
                          foregroundColor: Colors.black,
                          padding: const EdgeInsets.symmetric(vertical: 8),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          _showAddClientModal(context, provider);
        },
        backgroundColor: AppTheme.emeraldAccent,
        icon: const Icon(Icons.person_add, color: Colors.white),
        label: const Text('Nuevo Suscriptor', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      ),
    );
  }

  void _showClientDetailModal(BuildContext context, ClientModel client) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppTheme.bgCard,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(client.name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
                  IconButton(icon: const Icon(Icons.close, color: Colors.white), onPressed: () => Navigator.pop(context)),
                ],
              ),
              const Divider(color: AppTheme.borderDark),
              Text('Código: ${client.code}', style: const TextStyle(color: AppTheme.cyanAccent, fontWeight: FontWeight.bold)),
              Text('Dirección: ${client.address}', style: const TextStyle(color: AppTheme.textMuted)),
              Text('Teléfono: ${client.phone}', style: const TextStyle(color: AppTheme.textMuted)),
              const SizedBox(height: 10),
              Text('Plan: ${client.plan}', style: const TextStyle(color: AppTheme.amberAccent, fontWeight: FontWeight.bold)),
              Text('Caja NAP: ${client.nap} • Puerto #${client.port}', style: const TextStyle(color: AppTheme.emeraldAccent, fontWeight: FontWeight.bold)),
              Text('Señal Medida: ${client.signalDbm ?? -20.1} dBm', style: const TextStyle(color: AppTheme.purpleAccent, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(backgroundColor: AppTheme.cyanAccent, foregroundColor: Colors.black),
                  child: const Text('Cerrar Ficha', style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showAddClientModal(BuildContext context, FTTHProvider provider) {
    final nameCtrl = TextEditingController();
    final phoneCtrl = TextEditingController();
    final addressCtrl = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppTheme.bgCard,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) {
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
              const Text('Registrar Nuevo Suscriptor FTTH', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
              const SizedBox(height: 14),
              TextField(
                controller: nameCtrl,
                decoration: const InputDecoration(labelText: 'Nombre y Apellido:', border: OutlineInputBorder()),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: phoneCtrl,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(labelText: 'Teléfono / WhatsApp:', border: OutlineInputBorder()),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: addressCtrl,
                decoration: const InputDecoration(labelText: 'Dirección Completa:', border: OutlineInputBorder()),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: () {
                    if (nameCtrl.text.isNotEmpty) {
                      final newC = ClientModel(
                        id: DateTime.now().millisecondsSinceEpoch.toString(),
                        name: nameCtrl.text,
                        code: 'CLI-${100 + provider.clients.length}',
                        phone: phoneCtrl.text.isNotEmpty ? phoneCtrl.text : '+58 414 0000000',
                        address: addressCtrl.text.isNotEmpty ? addressCtrl.text : 'Sector Centro',
                        nap: 'NAP-A01',
                        port: 1,
                        status: 'ACTIVO',
                        plan: '100 Mbps Simétrico',
                        signalDbm: -19.5,
                      );
                      provider.addClient(newC);
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('✅ Suscriptor ${newC.name} registrado'), backgroundColor: AppTheme.emeraldAccent),
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(backgroundColor: AppTheme.emeraldAccent, foregroundColor: Colors.white),
                  child: const Text('Guardar Suscriptor', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
