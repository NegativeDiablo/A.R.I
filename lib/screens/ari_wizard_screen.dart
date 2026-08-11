import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../models/ari_models.dart';
import '../providers/ari_provider.dart';
import '../theme/app_theme.dart';
import '../utils/ari_formatter.dart';
import '../utils/whatsapp_helper.dart';

class AriWizardScreen extends StatefulWidget {
  const AriWizardScreen({Key? key}) : super(key: key);

  @override
  State<AriWizardScreen> createState() => _AriWizardScreenState();
}

class _AriWizardScreenState extends State<AriWizardScreen> {
  int _currentStep = 1;
  String _selectedClienteId = '';

  // Form Controllers
  final _clienteNombreCtrl = TextEditingController();
  final _clienteCedulaCtrl = TextEditingController();
  final _clientePhoneCtrl = TextEditingController();
  final _clienteUbicacionCtrl = TextEditingController();
  String _planSeleccionado = '400MB';
  AriZonaTipo _zonaSeleccionada = AriZonaTipo.economica;

  // Technical Field Data Controllers
  final _napCtrl = TextEditingController(text: 'Santarosa-Cmdp-03');
  final _puertoCtrl = TextEditingController(text: '12');
  final _potenciaNapCtrl = TextEditingController(text: '-18.17');
  final _potenciaClienteCtrl = TextEditingController(text: '-19.21');
  final _wifiSsidCtrl = TextEditingController(text: 'Fibra_Cliente_5G');
  final _wifiClaveCtrl = TextEditingController(text: 'ClaveSegura2026');

  // Final Data Controllers
  final _metrajeCtrl = TextEditingController(text: '84');
  final _tensoresCtrl = TextEditingController(text: '4');
  final _horaCtrl = TextEditingController(text: '11:15am');
  final _bancoCtrl = TextEditingController(text: 'Mercantil');
  final _refCtrl = TextEditingController(text: '612737');

  void _copyToClipboard(String text, String label) {
    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('📋 $label copiado al portapapeles, Señor.'),
        backgroundColor: AppTheme.qwenPurple,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ari = Provider.of<AriProvider>(context);

    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header A.R.I. Logo & Status
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF1E1B4B), Color(0xFF4C1D95)],
                ),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppTheme.qwenPurpleLight.withValues(alpha: 0.5)),
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.qwenPurple.withValues(alpha: 0.25),
                    blurRadius: 16,
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: const BoxDecoration(
                              color: AppTheme.qwenPurple,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(Icons.precision_manufacturing, color: Colors.white, size: 20),
                          ),
                          const SizedBox(width: 10),
                          const Text(
                            'A.R.I. v4.1.0 Serie C',
                            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: Colors.white),
                          ),
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppTheme.emeraldAccent.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: AppTheme.emeraldAccent),
                        ),
                        child: const Text('MODO PRECISIÓN ABSOLUTA', style: TextStyle(color: AppTheme.emeraldAccent, fontSize: 9, fontWeight: FontWeight.w800)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Asistente Personal de Gestión e Instalaciones FTTH • Fecha: ${ari.jornada.fecha} • Equipo ${ari.jornada.equipo}',
                    style: const TextStyle(fontSize: 11, color: AppTheme.textMuted),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Stepper Navigation Banner
            Row(
              children: [
                _buildStepPill(1, 'Reset Diario'),
                _buildStepPill(2, 'Nuevo Cliente'),
                _buildStepPill(3, 'Revisión & Reporte'),
                _buildStepPill(4, 'Cierre Jornada'),
              ],
            ),
            const SizedBox(height: 20),

            // Content according to _currentStep
            if (_currentStep == 1) _buildStep1Reset(ari),
            if (_currentStep == 2) _buildStep2NuevoCliente(ari),
            if (_currentStep == 3) _buildStep3RevisionReporte(ari),
            if (_currentStep == 4) _buildStep4CierreJornada(ari),
          ],
        ),
      ),
    );
  }

  // PASO 1: Reset Diario A.R.I.
  Widget _buildStep1Reset(AriProvider ari) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppTheme.bgCard,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppTheme.borderDark),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('PASO 1: Confirmación de Parámetros de Jornada', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
          const SizedBox(height: 6),
          const Text('Verifique los recursos iniciales del día asignados a su cuadrilla, Señor.', style: TextStyle(fontSize: 12, color: AppTheme.textMuted)),
          const SizedBox(height: 16),

          _buildInfoRow('Conectores Disponibles (Base Diaria):', '${ari.jornada.conectoresBase} unidades (RESET)', AppTheme.emeraldAccent),
          _buildInfoRow('Tensores Disponibles:', '${ari.jornada.tensoresDisponibles} unidades', AppTheme.cyanAccent),
          _buildInfoRow('Carrete Principal:', '${ari.jornada.carreteId} (${ari.jornada.metrajeCarrete} mts)', AppTheme.amberAccent),
          _buildInfoRow('Tasa Oficial del Día:', 'Bs. ${ari.jornada.tasaBs} / \$', AppTheme.qwenPurpleLight),
          _buildInfoRow('Precinto Inicial:', '#${ari.jornada.precintoActual}', AppTheme.textMain),
          const SizedBox(height: 18),

          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton.icon(
              onPressed: () {
                ari.iniciarJornada(ari.jornada);
                setState(() => _currentStep = 2);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('✅ Jornada autorizada e iniciada exitosamente, Señor.'), backgroundColor: AppTheme.qwenPurple),
                );
              },
              icon: const Icon(Icons.check_circle, size: 18),
              label: const Text('¿Autoriza inicio de jornada, Señor? ➔', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.qwenPurple,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // PASO 2: Registro de Nuevo Cliente
  Widget _buildStep2NuevoCliente(AriProvider ari) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppTheme.bgCard,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppTheme.borderDark),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('PASO 2: Registro de Cliente & Cálculo Económico', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
          const SizedBox(height: 14),

          TextField(
            controller: _clienteNombreCtrl,
            decoration: const InputDecoration(labelText: 'Nombre Completo y Apellido:', border: OutlineInputBorder()),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _clienteCedulaCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'Cédula/RIF (sin puntos):', border: OutlineInputBorder()),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: TextField(
                  controller: _clientePhoneCtrl,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(labelText: 'Teléfono (04XX-XXX.XX.XX):', border: OutlineInputBorder()),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _clienteUbicacionCtrl,
            decoration: const InputDecoration(labelText: 'Ubicación Completa (Estado, Calle, Casa):', border: OutlineInputBorder()),
          ),
          const SizedBox(height: 12),

          Row(
            children: [
              Expanded(
                child: DropdownButtonFormField<String>(
                  initialValue: _planSeleccionado,
                  decoration: const InputDecoration(labelText: 'Plan Contratado:', border: OutlineInputBorder()),
                  dropdownColor: AppTheme.bgCard,
                  items: ['400MB', '600MB+TV', '800MB+TV', '1GB+TV'].map((p) {
                    return DropdownMenuItem(value: p, child: Text(p));
                  }).toList(),
                  onChanged: (v) => setState(() => _planSeleccionado = v!),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: DropdownButtonFormField<AriZonaTipo>(
                  initialValue: _zonaSeleccionada,
                  decoration: const InputDecoration(labelText: 'Zona Geográfica:', border: OutlineInputBorder()),
                  dropdownColor: AppTheme.bgCard,
                  items: const [
                    DropdownMenuItem(value: AriZonaTipo.economica, child: Text('Zona Económica')),
                    DropdownMenuItem(value: AriZonaTipo.estandar, child: Text('Zona Estándar (+\$25)')),
                  ],
                  onChanged: (v) => setState(() => _zonaSeleccionada = v!),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Presupuesto Calculado
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppTheme.bgDark,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppTheme.qwenPurpleLight.withValues(alpha: 0.4)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Precio Base Calculado A.R.I.:', style: TextStyle(fontSize: 12, color: AppTheme.textMuted)),
                Text(
                  '\$${ari.getPrecioBaseResidencial(_planSeleccionado, _zonaSeleccionada).toStringAsFixed(2)} USD',
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: AppTheme.qwenPurpleLight),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              onPressed: () {
                if (_clienteNombreCtrl.text.isNotEmpty) {
                  final newClient = AriClienteModel(
                    id: DateTime.now().millisecondsSinceEpoch.toString(),
                    nombre: _clienteNombreCtrl.text,
                    cedula: _clienteCedulaCtrl.text.isNotEmpty ? _clienteCedulaCtrl.text : '22666253',
                    telefono: _clientePhoneCtrl.text.isNotEmpty ? _clientePhoneCtrl.text : '0414-123.45.67',
                    ubicacion: _clienteUbicacionCtrl.text.isNotEmpty ? _clienteUbicacionCtrl.text : 'Sector Centro',
                    plan: _planSeleccionado,
                    zonaTipo: _zonaSeleccionada,
                  );
                  ari.agregarCliente(newClient);
                  setState(() {
                    _selectedClienteId = newClient.id;
                    _currentStep = 3;
                  });
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('✅ Cliente ${newClient.nombre} agregado a la cola A.R.I., Señor.'), backgroundColor: AppTheme.qwenPurple),
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.qwenPurple,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              ),
              child: const Text('Guardar Cliente ➔ Pasar a Asignación & Revisión', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
            ),
          ),
        ],
      ),
    );
  }

  // PASO 3: Revisión & Reportes Inalterables
  Widget _buildStep3RevisionReporte(AriProvider ari) {
    final clientes = ari.clientes;
    if (clientes.isEmpty) return const Center(child: Text('No hay clientes en cola.'));

    final currentClient = clientes.firstWhere((c) => c.id == _selectedClienteId, orElse: () => clientes.first);

    final solAsignacionStr = AriFormatter.formatSolicitudAsignacion(
      equipo: ari.jornada.equipo,
      clienteNombre: currentClient.nombre,
      cedula: currentClient.cedula,
      onuSerial: currentClient.onuSerial ?? 'HWTC9944A1B1',
      onuTag: 'N1',
      onuType: currentClient.onuTipo,
      tecnicoApellido: 'Delgado',
    );

    final solRevisionStr = AriFormatter.formatSolicitudRevision(
      equipo: ari.jornada.equipo,
      clienteNombre: currentClient.nombre,
      ubicacion: currentClient.ubicacion,
      cedula: currentClient.cedula,
      onuSerial: currentClient.onuSerial ?? 'HWTC9944A1B1',
      onuType: currentClient.onuTipo,
      plan: currentClient.plan,
      precinto: currentClient.precintoNumero?.toString(),
      napBox: _napCtrl.text,
      puertoConectado: _puertoCtrl.text,
      potenciaNap: double.tryParse(_potenciaNapCtrl.text),
      potenciaCliente: double.tryParse(_potenciaClienteCtrl.text),
      wifiSsid: _wifiSsidCtrl.text,
      wifiClave: _wifiClaveCtrl.text,
    );

    final repInstalacionStr = AriFormatter.formatReporteInstalacion(
      fecha: ari.jornada.fecha,
      hora: _horaCtrl.text,
      equipo: ari.jornada.equipo,
      precinto: '#${ari.jornada.precintoActual}',
      clienteNombre: currentClient.nombre,
      cedula: currentClient.cedula,
      onuSerial: currentClient.onuSerial ?? 'HWTC9944A1B1',
      onuType: currentClient.onuTipo,
      zona: currentClient.ubicacion,
      powerGo: currentClient.powerGo,
      plan: currentClient.plan,
      vDescarga: '345 Mbps',
      vSubida: '378 Mbps',
      puerto: _puertoCtrl.text,
      napBox: _napCtrl.text,
      potenciaNap: double.tryParse(_potenciaNapCtrl.text) ?? -18.17,
      potenciaCliente: double.tryParse(_potenciaClienteCtrl.text) ?? -19.21,
      carreteId: ari.jornada.carreteId,
      metrajeUtilizado: int.tryParse(_metrajeCtrl.text) ?? 84,
      tensoresUtilizados: int.tryParse(_tensoresCtrl.text) ?? 4,
      tecnico1: 'Delgado',
      tecnico2: 'Marcano',
      wifiSsid: _wifiSsidCtrl.text,
      wifiClave: _wifiClaveCtrl.text,
    );

    final controlPagoStr = AriFormatter.formatControlPago(
      tipo: currentClient.pagoTipo,
      clienteNombre: currentClient.nombre,
      cedula: currentClient.cedula,
      telefono: currentClient.telefono,
      banco: _bancoCtrl.text,
      referencia: _refCtrl.text,
      montoUsd: ari.getPrecioBaseResidencial(currentClient.plan, currentClient.zonaTipo),
      montoBs: ari.getPrecioBaseResidencial(currentClient.plan, currentClient.zonaTipo) * ari.jornada.tasaBs,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Solicitud Asignación Block
        _buildCodeBlockCard(
          title: '_Solicitud asignación:_ (Formato Inalterable A.R.I.)',
          codeText: solAsignacionStr,
          phone: currentClient.telefono,
        ),
        const SizedBox(height: 16),

        // Solicitud Revisión Block
        _buildCodeBlockCard(
          title: '_Solicitud De Revisión:_ (Formato Inalterable A.R.I.)',
          codeText: solRevisionStr,
          phone: currentClient.telefono,
        ),
        const SizedBox(height: 16),

        // Formulario de Datos de Campo
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppTheme.bgCard,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppTheme.qwenPurpleLight.withValues(alpha: 0.4)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Ingreso de Datos de Campo Técnicos:', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white)),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(child: TextField(controller: _napCtrl, decoration: const InputDecoration(labelText: 'Caja-NAP:', border: OutlineInputBorder()))),
                  const SizedBox(width: 8),
                  Expanded(child: TextField(controller: _puertoCtrl, decoration: const InputDecoration(labelText: 'Puerto:', border: OutlineInputBorder()))),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(child: TextField(controller: _potenciaNapCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Potencia NAP (dB):', border: OutlineInputBorder()))),
                  const SizedBox(width: 8),
                  Expanded(child: TextField(controller: _potenciaClienteCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Potencia Cliente (dB):', border: OutlineInputBorder()))),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(child: TextField(controller: _metrajeCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Metraje (MTS):', border: OutlineInputBorder()))),
                  const SizedBox(width: 8),
                  Expanded(child: TextField(controller: _tensoresCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Tensores:', border: OutlineInputBorder()))),
                ],
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: () {
                    ari.completarInstalacionCliente(
                      currentClient.id,
                      metraje: int.tryParse(_metrajeCtrl.text) ?? 84,
                      tensores: int.tryParse(_tensoresCtrl.text) ?? 4,
                      hora: _horaCtrl.text,
                      pNap: double.tryParse(_potenciaNapCtrl.text) ?? -18.17,
                      pCliente: double.tryParse(_potenciaClienteCtrl.text) ?? -19.21,
                      puerto: _puertoCtrl.text,
                      napBox: _napCtrl.text,
                      banco: _bancoCtrl.text,
                      referencia: _refCtrl.text,
                    );
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('✅ Datos técnicos actualizados e inventario restado, Señor.'), backgroundColor: AppTheme.qwenPurple),
                    );
                  },
                  style: ElevatedButton.styleFrom(backgroundColor: AppTheme.qwenPurple, foregroundColor: Colors.white),
                  child: const Text('Actualizar Reportes e Inventario', style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // Reporte Instalación Block
        _buildCodeBlockCard(
          title: '_Reporte de Instalación:_ (Formato Inalterable A.R.I.)',
          codeText: repInstalacionStr,
          phone: currentClient.telefono,
        ),
        const SizedBox(height: 16),

        // Control de Pago Block
        _buildCodeBlockCard(
          title: 'Control de Pago (_Titular_ / _Tercero_)',
          codeText: controlPagoStr,
          phone: currentClient.telefono,
        ),
      ],
    );
  }

  // PASO 4: Cierre de Jornada & Reporte de Entrada
  Widget _buildStep4CierreJornada(AriProvider ari) {
    final repEntradaStr = AriFormatter.formatReporteEntrada(
      equipo: ari.jornada.equipo,
      fecha: ari.jornada.fecha,
      instaladores: ari.jornada.tecnicos,
      panel: ari.jornada.panel,
      onusLibres: ari.onus.where((o) => o.status == AriOnuStatus.disponible).toList(),
      onusDefectuosas: ari.onus.where((o) => o.status == AriOnuStatus.defectuosa).toList(),
      instalacionesExitosas: ari.instalacionesExitosas,
      conectoresUtilizados: ari.jornada.conectoresUsados,
      conectoresRestantes: ari.jornada.conectoresBase - ari.jornada.conectoresUsados - ari.jornada.conectoresDefectuosos,
      conectoresDefectuosos: ari.jornada.conectoresDefectuosos,
      tensoresUtilizados: ari.jornada.tensoresUsados,
      carreteId: ari.jornada.carreteId,
      metrajeUtilizado: ari.jornada.metrajeUsado,
      metrajeDesechado: 0,
      metrajeRestante: ari.jornada.metrajeCarrete - ari.jornada.metrajeUsado,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildCodeBlockCard(
          title: '_Reporte De Entrada equipo "${ari.jornada.equipo}"_ (Inalterable A.R.I.)',
          codeText: repEntradaStr,
          phone: '+584141234567',
        ),
        const SizedBox(height: 16),

        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: AppTheme.bgCard,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: AppTheme.emeraldAccent.withValues(alpha: 0.5)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Resumen Parcial de Jornada & Comisiones', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
              const SizedBox(height: 12),
              _buildInfoRow('Instalaciones Exitosas:', '${ari.instalacionesExitosas} clientes', AppTheme.emeraldAccent),
              _buildInfoRow('Comisión Provisional del Día (Tier):', '\$${ari.getComisionDiariaTotal().toStringAsFixed(2)} USD', AppTheme.qwenPurpleLight),
              _buildInfoRow('Compensación Fija Mensual:', '\$150.00 USD (\$80 Base + \$40 Cestaticket + \$30 Bono)', AppTheme.cyanAccent),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton.icon(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('✅ Jornada cerrada exitosamente, Señor.'), backgroundColor: AppTheme.emeraldAccent),
                    );
                  },
                  icon: const Icon(Icons.check_circle, size: 18),
                  label: const Text('Cerrar Jornada & Generar Backup, Señor', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.emeraldAccent,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCodeBlockCard({required String title, required String codeText, required String phone}) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.bgDark,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.borderDark),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: const BoxDecoration(
              color: AppTheme.bgCard,
              borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: AppTheme.qwenPurpleLight)),
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.copy, size: 16, color: AppTheme.cyanAccent),
                      tooltip: 'Copiar Bloque A.R.I.',
                      onPressed: () => _copyToClipboard(codeText, title),
                    ),
                    IconButton(
                      icon: const Icon(Icons.send, size: 16, color: AppTheme.emeraldAccent),
                      tooltip: 'Enviar por WhatsApp',
                      onPressed: () => WhatsAppHelper.launchWhatsApp(context, phone, codeText),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: SelectableText(
              codeText,
              style: const TextStyle(fontFamily: 'monospace', fontSize: 12, color: AppTheme.textCode, height: 1.4),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStepPill(int step, String label) {
    final active = _currentStep == step;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _currentStep = step),
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 2),
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: active ? AppTheme.qwenPurple : AppTheme.bgCard,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: active ? AppTheme.qwenPurpleLight : AppTheme.borderDark),
          ),
          child: Column(
            children: [
              Text('$step', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: active ? Colors.white : AppTheme.textMuted)),
              Text(label, maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 8, color: active ? Colors.white : AppTheme.textMuted)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontSize: 12, color: AppTheme.textMuted)),
          Text(value, style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: color)),
        ],
      ),
    );
  }
}
