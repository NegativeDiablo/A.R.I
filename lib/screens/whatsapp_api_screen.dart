import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/ftth_provider.dart';
import '../theme/app_theme.dart';
import '../utils/whatsapp_helper.dart';

class WhatsAppApiScreen extends StatefulWidget {
  const WhatsAppApiScreen({Key? key}) : super(key: key);

  @override
  State<WhatsAppApiScreen> createState() => _WhatsAppApiScreenState();
}

class _WhatsAppApiScreenState extends State<WhatsAppApiScreen> {
  final TextEditingController _phoneCtrl = TextEditingController(text: '+584141234567');
  final TextEditingController _msgCtrl = TextEditingController(
    text: '👋 Estimado cliente, su orden FTTH ha sido agendada para inspección en sitio.',
  );

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<FTTHProvider>(context);

    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppTheme.bgCard,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppTheme.emeraldAccent.withValues(alpha: 0.4)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text('Despachador WhatsApp API Cloud', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.white)),
                      Icon(Icons.mark_chat_read, color: AppTheme.emeraldAccent, size: 20),
                    ],
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Envío directo de plantillas de citación, actualización de estado y actas de potencia dBm.',
                    style: TextStyle(fontSize: 11, color: AppTheme.textMuted),
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    controller: _phoneCtrl,
                    keyboardType: TextInputType.phone,
                    decoration: const InputDecoration(labelText: 'Teléfono Destino:', border: OutlineInputBorder()),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: _msgCtrl,
                    maxLines: 3,
                    decoration: const InputDecoration(labelText: 'Mensaje de WhatsApp:', border: OutlineInputBorder()),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        if (_phoneCtrl.text.isNotEmpty && _msgCtrl.text.isNotEmpty) {
                          WhatsAppHelper.launchWhatsApp(context, _phoneCtrl.text, _msgCtrl.text);
                          provider.sendWhatsAppNotification(_phoneCtrl.text, 'Cliente', 'ftth_custom_notice', _msgCtrl.text);
                        }
                      },
                      icon: const Icon(Icons.send, size: 16),
                      label: const Text('Despachar Mensaje por WhatsApp', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.emeraldAccent,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            const Text('Historial de Mensajes Despachados:', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.white)),
            const SizedBox(height: 12),

            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: provider.whatsappLogs.length,
              itemBuilder: (context, index) {
                final msg = provider.whatsappLogs[index];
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
                          Text('${msg.to} (${msg.clientName})', style: const TextStyle(color: AppTheme.emeraldAccent, fontWeight: FontWeight.bold, fontSize: 13)),
                          Text(msg.status, style: const TextStyle(color: AppTheme.cyanAccent, fontSize: 10, fontWeight: FontWeight.bold)),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(msg.content, style: const TextStyle(fontSize: 12, color: AppTheme.textMain)),
                      const SizedBox(height: 6),
                      Text('Plantilla: ${msg.template} • ${msg.timestamp}', style: const TextStyle(fontSize: 10, color: AppTheme.textMuted)),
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
}
