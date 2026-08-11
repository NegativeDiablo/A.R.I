import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/ftth_provider.dart';
import '../theme/app_theme.dart';
import '../utils/whatsapp_helper.dart';

class PendingOrdersScreen extends StatelessWidget {
  const PendingOrdersScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<FTTHProvider>(context);

    return Scaffold(
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: provider.installations.length,
        itemBuilder: (context, index) {
          final inst = provider.installations[index];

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
                    Text(inst.code, style: const TextStyle(color: AppTheme.cyanAccent, fontWeight: FontWeight.bold, fontSize: 13)),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: inst.priority == 'URGENTE' ? AppTheme.roseAccent.withValues(alpha: 0.2) : AppTheme.amberAccent.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(inst.priority, style: TextStyle(color: inst.priority == 'URGENTE' ? AppTheme.roseAccent : AppTheme.amberAccent, fontSize: 10, fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(inst.clientName, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
                Text(inst.address, style: const TextStyle(fontSize: 12, color: AppTheme.textMuted)),
                const SizedBox(height: 10),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Cuadrilla: ${inst.technician}', style: const TextStyle(fontSize: 11, color: AppTheme.amberAccent, fontWeight: FontWeight.bold)),
                    Text('Fase ${inst.currentPhase}: ${inst.status}', style: const TextStyle(fontSize: 11, color: AppTheme.cyanAccent, fontWeight: FontWeight.bold)),
                  ],
                ),
                const SizedBox(height: 12),

                // Actions Bar
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () {
                          _showOrderDetailModal(context, inst);
                        },
                        icon: const Icon(Icons.info_outline, size: 14),
                        label: const Text('Ver Ficha', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppTheme.cyanAccent,
                          side: const BorderSide(color: AppTheme.cyanAccent),
                          padding: const EdgeInsets.symmetric(vertical: 8),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () {
                          WhatsAppHelper.launchWhatsApp(
                            context,
                            inst.clientPhone,
                            "📋 *ORDEN FTTH ${inst.code}*\n👤 Cliente: ${inst.clientName}\n📍 Dirección: ${inst.address}\n📦 NAP: ${inst.napBox} P#${inst.assignedPort}\n⚡ Plan: ${inst.plan}",
                          );
                        },
                        icon: const Icon(Icons.send, size: 14),
                        label: const Text('Enviar WA', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppTheme.emeraldAccent,
                          foregroundColor: Colors.white,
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
    );
  }

  void _showOrderDetailModal(BuildContext context, dynamic inst) {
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
                  Text('Detalle de Orden ${inst.code}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
                  IconButton(icon: const Icon(Icons.close, color: Colors.white), onPressed: () => Navigator.pop(context)),
                ],
              ),
              const Divider(color: AppTheme.borderDark),
              const SizedBox(height: 8),
              Text('Cliente: ${inst.clientName}', style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: AppTheme.cyanAccent)),
              Text('Teléfono: ${inst.clientPhone}', style: const TextStyle(fontSize: 13, color: AppTheme.textMuted)),
              Text('Dirección: ${inst.address}', style: const TextStyle(fontSize: 13, color: AppTheme.textMuted)),
              const SizedBox(height: 10),
              Text('Caja NAP: ${inst.napBox} • Puerto Asignado: #${inst.assignedPort}', style: const TextStyle(fontSize: 13, color: AppTheme.amberAccent, fontWeight: FontWeight.bold)),
              Text('Plan: ${inst.plan} • Prioridad: ${inst.priority}', style: const TextStyle(fontSize: 13, color: AppTheme.emeraldAccent)),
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
}
