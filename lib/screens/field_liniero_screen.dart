import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/ftth_provider.dart';
import '../theme/app_theme.dart';
import '../utils/whatsapp_helper.dart';

class FieldLinieroScreen extends StatefulWidget {
  const FieldLinieroScreen({Key? key}) : super(key: key);

  @override
  State<FieldLinieroScreen> createState() => _FieldLinieroScreenState();
}

class _FieldLinieroScreenState extends State<FieldLinieroScreen> {
  String _selectedInstId = '';
  final TextEditingController _dbmController = TextEditingController(text: '-20.4');
  final TextEditingController _ontSerialController = TextEditingController(text: 'HWTC9944A1B2');
  final TextEditingController _dropMetersController = TextEditingController(text: '75');

  @override
  void initState() {
    super.initState();
    final provider = Provider.of<FTTHProvider>(context, listen: false);
    if (provider.installations.isNotEmpty) {
      _selectedInstId = provider.installations.first.id;
    }
  }

  void _showSnackBar(String msg, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg, style: const TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: color,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<FTTHProvider>(context);
    final insts = provider.installations;

    if (insts.isEmpty) {
      return const Center(child: Text('No hay órdenes registradas.'));
    }

    final currentInst = insts.firstWhere((i) => i.id == _selectedInstId, orElse: () => insts.first);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Banner Modo Liniero
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [Color(0xFF1E1B4B), Color(0xFF311B92)]),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: Colors.indigoAccent.withValues(alpha: 0.6)),
              boxShadow: [
                BoxShadow(
                  color: Colors.indigo.withValues(alpha: 0.25),
                  blurRadius: 16,
                  spreadRadius: 1,
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppTheme.amberAccent.withValues(alpha: 0.2),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.bolt, color: AppTheme.amberAccent, size: 28),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text('Modo Liniero al Pie de Línea', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w900, color: Colors.white)),
                      SizedBox(height: 2),
                      Text('Consola Móvil Táctil para Operaciones de Campo', style: TextStyle(fontSize: 11, color: Color(0xFFC7D2FE))),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Dropdown de Selección de Orden
          const Text('Seleccionar Orden Asignada:', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: AppTheme.textMuted)),
          const SizedBox(height: 6),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
            decoration: BoxDecoration(
              color: AppTheme.bgCard,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppTheme.cyanAccent.withValues(alpha: 0.5)),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: currentInst.id,
                isExpanded: true,
                dropdownColor: AppTheme.bgCard,
                items: insts.map((i) {
                  return DropdownMenuItem<String>(
                    value: i.id,
                    child: Text(
                      '${i.code} — ${i.clientName} (Fase ${i.currentPhase})',
                      style: const TextStyle(color: AppTheme.cyanAccent, fontWeight: FontWeight.bold, fontSize: 13),
                    ),
                  );
                }).toList(),
                onChanged: (val) {
                  if (val != null) setState(() => _selectedInstId = val);
                },
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Datos de la Orden Seleccionada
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
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(currentInst.code, style: const TextStyle(color: AppTheme.cyanAccent, fontWeight: FontWeight.bold, fontSize: 14)),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppTheme.amberAccent.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: AppTheme.amberAccent.withValues(alpha: 0.4)),
                      ),
                      child: Text('Fase ${currentInst.currentPhase}: ${currentInst.status}', style: const TextStyle(color: AppTheme.amberAccent, fontSize: 11, fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(currentInst.clientName, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: Colors.white)),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.location_on, size: 14, color: AppTheme.cyanAccent),
                    const SizedBox(width: 4),
                    Expanded(child: Text(currentInst.address, style: const TextStyle(fontSize: 12, color: AppTheme.textMuted))),
                  ],
                ),
                const SizedBox(height: 14),

                // Data Boxes
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppTheme.bgDark,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: AppTheme.borderDark),
                  ),
                  child: Column(
                    children: [
                      _buildDataRow('Caja NAP:', currentInst.napBox, AppTheme.amberAccent),
                      const SizedBox(height: 8),
                      _buildDataRow('Puerto Asignado:', 'Puerto #${currentInst.assignedPort}', AppTheme.emeraldAccent),
                      const SizedBox(height: 8),
                      _buildDataRow('Plan FTTH:', currentInst.plan, AppTheme.textMain),
                    ],
                  ),
                ),
                const SizedBox(height: 14),

                // Botón Avisar WhatsApp Directo
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      WhatsAppHelper.launchWhatsApp(
                        context,
                        currentInst.clientPhone,
                        "👋 Hola ${currentInst.clientName}, el técnico de campo va en camino a su dirección (${currentInst.address}) para la instalación FTTH (${currentInst.code}).",
                      );
                    },
                    icon: const Icon(Icons.send, size: 18),
                    label: const Text('Avisar Llegada por WhatsApp', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.emeraldAccent,
                      foregroundColor: Colors.white,
                      elevation: 4,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Acciones de Campo según Fase
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: AppTheme.bgCard,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: AppTheme.cyanAccent.withValues(alpha: 0.4)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Acciones para Fase ${currentInst.currentPhase}',
                  style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.white),
                ),
                const SizedBox(height: 14),

                if (currentInst.currentPhase == 1) ...[
                  const Text('Inspección visual de poste y verificación de splitter en caja NAP.', style: TextStyle(fontSize: 12, color: AppTheme.textMuted)),
                  const SizedBox(height: 14),
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      onPressed: () {
                        provider.advancePhase(currentInst.id, 2);
                        _showSnackBar('✅ Fase 1 Aprobada. Orden movida a Fase 2 (Tendido Drop).', AppTheme.cyanAccent);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.cyanAccent,
                        foregroundColor: Colors.black,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                      ),
                      child: const Text('Aprobar Inspección ➔ Iniciar Tendido', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                    ),
                  ),
                ],

                if (currentInst.currentPhase == 2) ...[
                  TextField(
                    controller: _dropMetersController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Metros de Drop Instalados:',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      onPressed: () {
                        final meters = int.tryParse(_dropMetersController.text) ?? 75;
                        provider.advancePhase(currentInst.id, 3, usedMeters: meters);
                        _showSnackBar('✅ Tendido de $meters m completado. Fase 3 (Medición dBm) iniciada.', AppTheme.amberAccent);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.amberAccent,
                        foregroundColor: Colors.black,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                      ),
                      child: const Text('Finalizar Tendido ➔ Pasar a Medición dBm', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                    ),
                  ),
                ],

                if (currentInst.currentPhase >= 3) ...[
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _dbmController,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Power Meter (dBm):',
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextField(
                          controller: _ontSerialController,
                          decoration: const InputDecoration(
                            labelText: 'Serial ONT (S/N):',
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),

                  if (currentInst.currentPhase == 3)
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                        onPressed: () {
                          final dbm = double.tryParse(_dbmController.text) ?? -20.1;
                          provider.advancePhase(currentInst.id, 4, dbm: dbm, ontSerial: _ontSerialController.text);
                          _showSnackBar('🎓 Instalación Certificada exitosamente con $dbm dBm.', AppTheme.emeraldAccent);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppTheme.emeraldAccent,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                        ),
                        child: const Text('Certificar Potencia & Emitir Acta 🎓', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                      ),
                    ),

                  if (currentInst.currentPhase == 4)
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: AppTheme.emeraldAccent.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppTheme.emeraldAccent.withValues(alpha: 0.4)),
                      ),
                      child: const Center(
                        child: Text('✓ Orden Completada y Certificada', style: TextStyle(color: AppTheme.emeraldAccent, fontWeight: FontWeight.bold, fontSize: 13)),
                      ),
                    ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 18),

          // Botón Subir Foto de Sustento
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
                const Text('Evidencia Fotográfica (Sustento Digital)', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white)),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: OutlinedButton.icon(
                    onPressed: () {
                      provider.addProofPhoto(currentInst.id, 'Foto Lectura Power Meter', 'https://images.unsplash.com/photo-1581092160607-ee22621dd758?w=500&auto=format&fit=crop', 'powermeter');
                      _showSnackBar('📷 Foto de evidencia agregada al expediente digital.', AppTheme.cyanAccent);
                    },
                    icon: const Icon(Icons.camera_alt, size: 18),
                    label: const Text('Tomar / Adjuntar Foto con Cámara', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppTheme.cyanAccent,
                      side: const BorderSide(color: AppTheme.cyanAccent),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDataRow(String label, String value, Color color) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(fontSize: 12, color: AppTheme.textMuted)),
        Text(value, style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: color)),
      ],
    );
  }
}
