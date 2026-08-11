import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/ftth_provider.dart';
import '../theme/app_theme.dart';
import '../utils/whatsapp_helper.dart';

class PhasedInstallationsScreen extends StatelessWidget {
  const PhasedInstallationsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<FTTHProvider>(context);

    final phase1 = provider.installations.where((i) => i.currentPhase == 1).toList();
    final phase2 = provider.installations.where((i) => i.currentPhase == 2).toList();
    final phase3 = provider.installations.where((i) => i.currentPhase == 3).toList();
    final phase4 = provider.installations.where((i) => i.currentPhase == 4).toList();

    return DefaultTabController(
      length: 4,
      child: Column(
        children: [
          Container(
            color: AppTheme.bgCard,
            child: const TabBar(
              isScrollable: true,
              indicatorColor: AppTheme.cyanAccent,
              labelColor: AppTheme.cyanAccent,
              unselectedLabelColor: AppTheme.textMuted,
              tabs: [
                Tab(text: 'Fase 1 (Factibilidad)'),
                Tab(text: 'Fase 2 (Tendido Drop)'),
                Tab(text: 'Fase 3 (Medición dBm)'),
                Tab(text: 'Certificadas'),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              children: [
                _buildList(context, phase1, 1, provider),
                _buildList(context, phase2, 2, provider),
                _buildList(context, phase3, 3, provider),
                _buildList(context, phase4, 4, provider),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildList(BuildContext context, List installations, int phaseNum, FTTHProvider provider) {
    if (installations.isEmpty) {
      return const Center(child: Text('Sin órdenes en esta fase.', style: TextStyle(color: AppTheme.textMuted)));
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: installations.length,
      itemBuilder: (context, index) {
        final inst = installations[index];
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
                  Text(inst.priority, style: const TextStyle(color: AppTheme.amberAccent, fontSize: 11, fontWeight: FontWeight.bold)),
                ],
              ),
              const SizedBox(height: 6),
              Text(inst.clientName, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
              Text(inst.address, style: const TextStyle(fontSize: 12, color: AppTheme.textMuted)),
              const SizedBox(height: 10),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('${inst.napBox} (Port #${inst.assignedPort})', style: const TextStyle(fontSize: 11, color: AppTheme.amberAccent, fontWeight: FontWeight.bold)),
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.send, color: AppTheme.emeraldAccent, size: 18),
                        onPressed: () {
                          WhatsAppHelper.launchWhatsApp(context, inst.clientPhone, "👋 Hola ${inst.clientName}, reporte de avance de su instalación FTTH (${inst.code}) en Fase $phaseNum.");
                        },
                      ),
                      if (phaseNum < 4)
                        ElevatedButton(
                          onPressed: () {
                            provider.advancePhase(inst.id, phaseNum + 1);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('✅ Orden ${inst.code} avanzada a Fase ${phaseNum + 1}'), backgroundColor: AppTheme.cyanAccent),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppTheme.cyanAccent,
                            foregroundColor: Colors.black,
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          ),
                          child: Text('Fase ${phaseNum + 1} ➔', style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
                        ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
