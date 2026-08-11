import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/ari_models.dart';
import '../providers/ari_provider.dart';
import '../theme/app_theme.dart';

class AriInventoryScreen extends StatelessWidget {
  const AriInventoryScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final ari = Provider.of<AriProvider>(context);
    final j = ari.jornada;

    final conectoresRestantes = j.conectoresBase - j.conectoresUsados - j.conectoresDefectuosos;
    final tensoresRestantes = j.tensoresDisponibles - j.tensoresUsados;
    final metrajeRestante = j.metrajeCarrete - j.metrajeUsado;

    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title Card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppTheme.bgCard,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppTheme.qwenPurpleLight.withValues(alpha: 0.4)),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(color: AppTheme.qwenPurple.withValues(alpha: 0.2), shape: BoxShape.circle),
                    child: const Icon(Icons.inventory, color: AppTheme.qwenPurpleLight, size: 24),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text('Gestión de Inventario A.R.I.', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
                        SizedBox(height: 2),
                        Text('Control Diario de Materiales Base, Carretes, Tensores y ONUs', style: TextStyle(fontSize: 11, color: AppTheme.textMuted)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),

            // Materiales Base Row Cards
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.35,
              children: [
                _buildMatCard(
                  title: 'Conectores SC/APC',
                  value: '$conectoresRestantes / 12',
                  subtitle: 'Base Diaria (RESET)',
                  icon: Icons.cable,
                  color: conectoresRestantes > 3 ? AppTheme.emeraldAccent : AppTheme.roseAccent,
                ),
                _buildMatCard(
                  title: 'Tensores de Drop',
                  value: '$tensoresRestantes',
                  subtitle: 'Disponibles Jornada',
                  icon: Icons.anchor,
                  color: AppTheme.cyanAccent,
                ),
                _buildMatCard(
                  title: 'Carrete [${j.carreteId}]',
                  value: '$metrajeRestante mts',
                  subtitle: 'Metraje Restante',
                  icon: Icons.adjust,
                  color: AppTheme.amberAccent,
                ),
                _buildMatCard(
                  title: 'Precinto Siguiente',
                  value: '#${j.precintoActual}',
                  subtitle: 'Secuencia +1',
                  icon: Icons.lock,
                  color: AppTheme.qwenPurpleLight,
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Stock de ONUs por Tipo
            const Text('Inventario de ONUs (Tp-Link & V-Sol):', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.white)),
            const SizedBox(height: 10),

            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: ari.onus.length,
              itemBuilder: (context, index) {
                final onu = ari.onus[index];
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
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: onu.type == AriOnuType.vSol ? AppTheme.qwenPurple.withValues(alpha: 0.2) : AppTheme.cyanAccent.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          onu.tag,
                          style: TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 12,
                            color: onu.type == AriOnuType.vSol ? AppTheme.qwenPurpleLight : AppTheme.cyanAccent,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(onu.serial, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Colors.white)),
                            Text(onu.type == AriOnuType.vSol ? 'ONU-Router V-Sol (WiFi Integrado)' : 'ONU Tp-Link Estándar', style: const TextStyle(fontSize: 11, color: AppTheme.textMuted)),
                          ],
                        ),
                      ),
                      _buildStatusBadge(onu.status),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMatCard({required String title, required String value, required String subtitle, required IconData icon, required Color color}) {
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
              Icon(icon, size: 16, color: color),
            ],
          ),
          Text(value, style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: color, letterSpacing: -0.5)),
          Text(subtitle, style: const TextStyle(fontSize: 9, color: AppTheme.textMuted)),
        ],
      ),
    );
  }

  Widget _buildStatusBadge(AriOnuStatus status) {
    Color c = AppTheme.emeraldAccent;
    String label = 'DISPONIBLE';
    if (status == AriOnuStatus.asignada) {
      c = AppTheme.amberAccent;
      label = 'ASIGNADA';
    } else if (status == AriOnuStatus.instalada) {
      c = AppTheme.cyanAccent;
      label = 'INSTALADA';
    } else if (status == AriOnuStatus.defectuosa) {
      c = AppTheme.roseAccent;
      label = 'DEFECTUOSA';
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(color: c.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(8), border: Border.all(color: c.withValues(alpha: 0.4))),
      child: Text(label, style: TextStyle(color: c, fontSize: 9, fontWeight: FontWeight.bold)),
    );
  }
}
