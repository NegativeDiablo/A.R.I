import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/ftth_provider.dart';
import '../theme/app_theme.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<FTTHProvider>(context);

    final phase1Count = provider.installations.where((i) => i.currentPhase == 1).length;
    final phase2Count = provider.installations.where((i) => i.currentPhase == 2).length;
    final phase3Count = provider.installations.where((i) => i.currentPhase == 3).length;
    final certifiedCount = provider.installations.where((i) => i.currentPhase == 4).length;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Hero Banner
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppTheme.bgCard,
                  AppTheme.cyanAccent.withValues(alpha: 0.12),
                  const Color(0xFF0F172A),
                ],
              ),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppTheme.cyanAccent.withValues(alpha: 0.35)),
              boxShadow: [
                BoxShadow(
                  color: AppTheme.cyanAccent.withValues(alpha: 0.08),
                  blurRadius: 20,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppTheme.cyanAccent.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: AppTheme.cyanAccent.withValues(alpha: 0.4)),
                      ),
                      child: Row(
                        children: const [
                          Icon(Icons.bolt, size: 12, color: AppTheme.cyanAccent),
                          SizedBox(width: 4),
                          Text('AL PIE DE LÍNEA', style: TextStyle(color: AppTheme.cyanAccent, fontSize: 10, fontWeight: FontWeight.w800)),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppTheme.emeraldAccent.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: AppTheme.emeraldAccent.withValues(alpha: 0.4)),
                      ),
                      child: Row(
                        children: const [
                          Icon(Icons.wifi, size: 12, color: AppTheme.emeraldAccent),
                          SizedBox(width: 4),
                          Text('RED FTTH OK', style: TextStyle(color: AppTheme.emeraldAccent, fontSize: 10, fontWeight: FontWeight.w800)),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                const Text(
                  'OptiFiber 360 Pro',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: Colors.white, letterSpacing: -0.5),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Plataforma Operativa FTTH de Campo: Factibilidad ➔ Tendido Drop ➔ Certificación dBm',
                  style: TextStyle(fontSize: 12, color: AppTheme.textMuted, height: 1.4),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // KPIs Grid
          GridView.count(
            crossAxisCount: MediaQuery.of(context).size.width > 600 ? 4 : 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.35,
            children: [
              _buildKpiCard(
                title: 'En Despliegue',
                value: '${provider.installations.length - certifiedCount}',
                subtitle: 'Órdenes Activas',
                icon: Icons.layers,
                iconColor: AppTheme.cyanAccent,
              ),
              _buildKpiCard(
                title: 'Potencia Media',
                value: '-19.8 dBm',
                subtitle: 'Rango Saludable',
                icon: Icons.bar_chart,
                iconColor: AppTheme.emeraldAccent,
              ),
              _buildKpiCard(
                title: 'Certificadas',
                value: '$certifiedCount',
                subtitle: 'Con Acta Firmada',
                icon: Icons.check_circle,
                iconColor: AppTheme.purpleAccent,
              ),
              _buildKpiCard(
                title: 'WhatsApp API',
                value: '${provider.whatsappLogs.length}',
                subtitle: 'Despachos Cloud',
                icon: Icons.chat_bubble,
                iconColor: AppTheme.amberAccent,
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Stepper Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text('Flujo por Fases de Instalación', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
              Text('Ver Kanban', style: TextStyle(fontSize: 12, color: AppTheme.cyanAccent, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 12),

          // 3 Phase Cards
          _buildPhaseRowCard(context, 'FASE 1: Factibilidad & Inspección', '$phase1Count Órdenes', AppTheme.cyanAccent, 'Revisión de NAP y puerto libre en poste'),
          const SizedBox(height: 10),
          _buildPhaseRowCard(context, 'FASE 2: Tendido Drop & Fusión', '$phase2Count Órdenes', AppTheme.amberAccent, 'Cable Monomodo G.657A2 & PTO Roseta'),
          const SizedBox(height: 10),
          _buildPhaseRowCard(context, 'FASE 3: Medición dBm & ONT', '$phase3Count Órdenes', AppTheme.emeraldAccent, 'Power Meter & Sincronización ONT'),
          const SizedBox(height: 24),

          // Recent Activity
          const Text('Últimas Órdenes de Linieros', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
          const SizedBox(height: 12),

          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: provider.installations.take(3).length,
            itemBuilder: (context, index) {
              final inst = provider.installations[index];
              return Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppTheme.bgCard,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppTheme.borderDark),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        color: inst.currentPhase == 4 ? AppTheme.emeraldAccent : AppTheme.amberAccent,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: (inst.currentPhase == 4 ? AppTheme.emeraldAccent : AppTheme.amberAccent).withValues(alpha: 0.5),
                            blurRadius: 6,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(inst.clientName, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.white)),
                          const SizedBox(height: 2),
                          Text('${inst.code} • ${inst.napBox} (P#${inst.assignedPort})', style: const TextStyle(fontSize: 11, color: AppTheme.textMuted)),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppTheme.cyanAccent.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: AppTheme.cyanAccent.withValues(alpha: 0.3)),
                      ),
                      child: Text('Fase ${inst.currentPhase}', style: const TextStyle(color: AppTheme.cyanAccent, fontSize: 11, fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildKpiCard({
    required String title,
    required String value,
    required String subtitle,
    required IconData icon,
    required Color iconColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.bgCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.borderDark),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppTheme.textMuted)),
              Icon(icon, size: 16, color: iconColor),
            ],
          ),
          Text(value, style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: iconColor, letterSpacing: -0.5)),
          Text(subtitle, style: const TextStyle(fontSize: 10, color: AppTheme.textMuted)),
        ],
      ),
    );
  }

  Widget _buildPhaseRowCard(BuildContext context, String title, String badge, Color color, String desc) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.bgCard,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withValues(alpha: 0.35)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: color)),
                const SizedBox(height: 2),
                Text(desc, style: const TextStyle(fontSize: 11, color: AppTheme.textMuted)),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: color.withValues(alpha: 0.4)),
            ),
            child: Text(badge, style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }
}
