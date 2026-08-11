import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class OpticalCalculatorScreen extends StatefulWidget {
  const OpticalCalculatorScreen({Key? key}) : super(key: key);

  @override
  State<OpticalCalculatorScreen> createState() => _OpticalCalculatorScreenState();
}

class _OpticalCalculatorScreenState extends State<OpticalCalculatorScreen> {
  double _oltPower = 4.0;
  double _splitterLoss = 10.5; // 1:8
  int _splicesCount = 3;
  double _dropMeters = 80.0;
  int _connectorsCount = 2;

  double get totalAttenuation {
    double cableLoss = (_dropMeters / 1000.0) * 0.35; // 0.35 dB/km @ 1490nm
    double splicesLoss = _splicesCount * 0.1;
    double connLoss = _connectorsCount * 0.5;
    return _splitterLoss + splicesLoss + connLoss + cableLoss;
  }

  double get expectedRxPower => _oltPower - totalAttenuation;

  final List<Map<String, dynamic>> fiberColors = [
    {'num': 1, 'color': 'Azul', 'hex': const Color(0xFF2563EB)},
    {'num': 2, 'color': 'Naranja', 'hex': const Color(0xFFF97316)},
    {'num': 3, 'color': 'Verde', 'hex': const Color(0xFF16A34A)},
    {'num': 4, 'color': 'Marrón', 'hex': const Color(0xFF854D0E)},
    {'num': 5, 'color': 'Gris', 'hex': const Color(0xFF6B7280)},
    {'num': 6, 'color': 'Blanco', 'hex': const Color(0xFFF8FAFC)},
    {'num': 7, 'color': 'Rojo', 'hex': const Color(0xFFDC2626)},
    {'num': 8, 'color': 'Negro', 'hex': const Color(0xFF1E293B)},
    {'num': 9, 'color': 'Amarillo', 'hex': const Color(0xFFEAB308)},
    {'num': 10, 'color': 'Violeta', 'hex': const Color(0xFF9333EA)},
    {'num': 11, 'color': 'Rosa', 'hex': const Color(0xFFEC4899)},
    {'num': 12, 'color': 'Aqua', 'hex': const Color(0xFF06B6D4)},
  ];

  @override
  Widget build(BuildContext context) {
    final rxDbm = expectedRxPower;
    final isGood = rxDbm >= -25.0 && rxDbm <= -18.0;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Banner Resultado Calculadora
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: AppTheme.bgCard,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: isGood ? AppTheme.emeraldAccent : AppTheme.roseAccent),
            ),
            child: Column(
              children: [
                const Text('CÁLCULO DE ATENUACIÓN ÓPTICA FTTH (PON)', style: TextStyle(fontSize: 11, color: AppTheme.textMuted, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Text(
                  '${rxDbm.toStringAsFixed(2)} dBm',
                  style: TextStyle(fontSize: 32, fontWeight: FontWeight.w900, color: isGood ? AppTheme.emeraldAccent : AppTheme.roseAccent),
                ),
                Text(
                  isGood ? '✓ Potencia dentro del Rango Óptimo (-18 a -25 dBm)' : '⚠️ Atención: Nivel fuera de rango óptimo',
                  style: TextStyle(fontSize: 11, color: isGood ? AppTheme.emeraldAccent : AppTheme.roseAccent, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                Text(
                  'Atenuación Total: ${totalAttenuation.toStringAsFixed(2)} dB',
                  style: const TextStyle(fontSize: 12, color: AppTheme.cyanAccent, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),

          // Sliders de Configuración
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.bgCard,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppTheme.borderDark),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Parámetros de Enlace Óptico:', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.white)),
                const SizedBox(height: 12),
                _buildSliderRow('Potencia Salida OLT (+dBm):', _oltPower, 2.0, 7.0, (val) => setState(() => _oltPower = val)),
                _buildSliderRow('Metros Cable Drop G.657A2:', _dropMeters, 10.0, 300.0, (val) => setState(() => _dropMeters = val)),
                _buildSliderRow('Número de Empalmes (Fusión):', _splicesCount.toDouble(), 1.0, 10.0, (val) => setState(() => _splicesCount = val.toInt())),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Código de Colores TIA/EIA-598
          const Text('Código de Colores TIA/EIA-598 (12 Hilos):', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.white)),
          const SizedBox(height: 10),

          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              childAspectRatio: 2.2,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
            ),
            itemCount: fiberColors.length,
            itemBuilder: (context, index) {
              final f = fiberColors[index];
              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppTheme.bgCard,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: (f['hex'] as Color).withValues(alpha: 0.6)),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 14,
                      height: 14,
                      decoration: BoxDecoration(color: f['hex'] as Color, shape: BoxShape.circle),
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text('#${f['num']} ${f['color']}', style: const TextStyle(fontSize: 10, color: Colors.white, fontWeight: FontWeight.bold)),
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

  Widget _buildSliderRow(String label, double val, double min, double max, Function(double) onChanged) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: const TextStyle(fontSize: 12, color: AppTheme.textMuted)),
            Text(val.toStringAsFixed(1), style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: AppTheme.cyanAccent)),
          ],
        ),
        Slider(
          value: val,
          min: min,
          max: max,
          activeColor: AppTheme.cyanAccent,
          inactiveColor: AppTheme.borderDark,
          onChanged: onChanged,
        ),
      ],
    );
  }
}
