import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/ari_models.dart';
import '../providers/ari_provider.dart';
import '../theme/app_theme.dart';

class AriPricingScreen extends StatefulWidget {
  const AriPricingScreen({Key? key}) : super(key: key);

  @override
  State<AriPricingScreen> createState() => _AriPricingScreenState();
}

class _AriPricingScreenState extends State<AriPricingScreen> {
  AriZonaTipo _zona = AriZonaTipo.estandar;
  String _plan = '400MB';
  bool _esCorporativo = false;
  bool _incluyeVSol = false;
  bool _incluyeTenda = false;
  double _metrajeExcedente = 0.0;

  @override
  Widget build(BuildContext context) {
    final ari = Provider.of<AriProvider>(context);
    final tasa = ari.jornada.tasaBs;

    double base = _esCorporativo
        ? ari.getPrecioBaseCorporativo(_plan, _zona)
        : ari.getPrecioBaseResidencial(_plan, _zona);

    double recargoVSol = _incluyeVSol ? 25.0 : 0.0;
    double recargoTenda = _incluyeTenda ? 87.0 : 0.0;
    double recargoMetraje = _metrajeExcedente * 0.60;

    double totalUsd = base + recargoVSol + recargoTenda + recargoMetraje;
    double totalBs = totalUsd * tasa;

    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Banner Calculadora de Cobro A.R.I.
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: AppTheme.bgCard,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: AppTheme.qwenPurpleLight.withValues(alpha: 0.5)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text('Calculadora de Cobro A.R.I.', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
                      Icon(Icons.calculate, color: AppTheme.qwenPurpleLight, size: 22),
                    ],
                  ),
                  const SizedBox(height: 12),

                  Row(
                    children: [
                      Expanded(
                        child: DropdownButtonFormField<AriZonaTipo>(
                          initialValue: _zona,
                          decoration: const InputDecoration(labelText: 'Zona:', border: OutlineInputBorder()),
                          dropdownColor: AppTheme.bgCard,
                          items: const [
                            DropdownMenuItem(value: AriZonaTipo.economica, child: Text('Zona Económica (Sin Instalación)')),
                            DropdownMenuItem(value: AriZonaTipo.estandar, child: Text('Zona Estándar (+25 USD Inst)')),
                          ],
                          onChanged: (v) => setState(() => _zona = v!),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          initialValue: _plan,
                          decoration: const InputDecoration(labelText: 'Plan:', border: OutlineInputBorder()),
                          dropdownColor: AppTheme.bgCard,
                          items: ['400MB', '600MB+TV', '800MB+TV', '1GB+TV'].map((p) {
                            return DropdownMenuItem(value: p, child: Text(p));
                          }).toList(),
                          onChanged: (v) => setState(() => _plan = v!),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),

                  Material(
                    color: Colors.transparent,
                    child: CheckboxListTile(
                      title: const Text('¿Es Cliente Corporativo? (+60 USD Inst)', style: TextStyle(fontSize: 12)),
                      value: _esCorporativo,
                      activeColor: AppTheme.qwenPurple,
                      onChanged: (v) => setState(() => _esCorporativo = v!),
                    ),
                  ),
                  Material(
                    color: Colors.transparent,
                    child: CheckboxListTile(
                      title: const Text('¿Incluye ONU-Router V-Sol? (+25.00 USD)', style: TextStyle(fontSize: 12)),
                      value: _incluyeVSol,
                      activeColor: AppTheme.qwenPurple,
                      onChanged: (v) => setState(() => _incluyeVSol = v!),
                    ),
                  ),
                  Material(
                    color: Colors.transparent,
                    child: CheckboxListTile(
                      title: const Text('¿Incluye Router TENDA? (+87.00 USD)', style: TextStyle(fontSize: 12)),
                      value: _incluyeTenda,
                      activeColor: AppTheme.qwenPurple,
                      onChanged: (v) => setState(() => _incluyeTenda = v!),
                    ),
                  ),
                  const SizedBox(height: 10),

                  Text('Metraje Excedente >150m: ${_metrajeExcedente.toInt()} mts (\$${recargoMetraje.toStringAsFixed(2)})', style: const TextStyle(fontSize: 11, color: AppTheme.textMuted)),
                  Slider(
                    value: _metrajeExcedente,
                    min: 0,
                    max: 200,
                    activeColor: AppTheme.qwenPurpleLight,
                    onChanged: (v) => setState(() => _metrajeExcedente = v),
                  ),
                  const SizedBox(height: 12),

                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: AppTheme.bgDark,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: AppTheme.emeraldAccent.withValues(alpha: 0.5)),
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text('TOTAL EN USD:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Colors.white)),
                            Text('\$${totalUsd.toStringAsFixed(2)} USD', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: AppTheme.emeraldAccent)),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('TOTAL EN BOLÍVARES (Tasa $tasa):', style: const TextStyle(fontSize: 11, color: AppTheme.textMuted)),
                            Text('Bs. ${_formatBs(totalBs)}', style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppTheme.cyanAccent)),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Tabla de Reglas de Comisiones A.R.I.
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: AppTheme.bgCard,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: AppTheme.borderDark),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Tabla de Comisiones A.R.I. (Tier Diario)', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.white)),
                  const SizedBox(height: 10),
                  _buildRuleRow('Lunes a Viernes (1 a 4 instalaciones):', '2.50 USD c/u', AppTheme.cyanAccent),
                  _buildRuleRow('Lunes a Viernes (5+ instalaciones):', '3.50 USD c/u', AppTheme.emeraldAccent),
                  _buildRuleRow('Sábados (sin límite de cantidad):', '5.00 USD c/u', AppTheme.amberAccent),
                  _buildRuleRow('Mudanzas / Reubicaciones:', 'Cuentan como Instalación', AppTheme.qwenPurpleLight),
                  const Divider(color: AppTheme.borderDark),
                  const SizedBox(height: 6),
                  const Text('Compensación Fija Mensual:', style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.white)),
                  const SizedBox(height: 6),
                  _buildRuleRow('Sueldo Base:', '80.00 USD', AppTheme.textMuted),
                  _buildRuleRow('Cestatickets:', '40.00 USD', AppTheme.textMuted),
                  _buildRuleRow('Bono de Puntualidad:', '30.00 USD', AppTheme.textMuted),
                  _buildRuleRow('TOTAL FIJO MENSUAL:', '150.00 USD', AppTheme.emeraldAccent),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRuleRow(String label, String val, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontSize: 12, color: AppTheme.textMuted)),
          Text(val, style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: color)),
        ],
      ),
    );
  }

  String _formatBs(double val) {
    String s = val.toStringAsFixed(2);
    List<String> parts = s.split('.');
    String whole = parts[0];
    String dec = parts[1];

    RegExp reg = RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))');
    String result = whole.replaceAllMapped(reg, (Match m) => '${m[1]}.');
    return '$result,$dec';
  }
}
