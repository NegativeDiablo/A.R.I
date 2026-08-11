import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class WhatsAppHelper {
  static Future<void> launchWhatsApp(BuildContext context, String phone, String text) async {
    // Clean phone number (remove +, spaces, dashes)
    String cleanPhone = phone.replaceAll(RegExp(r'[^\d]'), '');
    if (cleanPhone.startsWith('0')) {
      cleanPhone = '58$cleanPhone'; // Default Venezuela country code fallback if local
    }

    final encodedText = Uri.encodeComponent(text);
    
    // Try multiple URI formats for maximum Android compatibility
    final List<Uri> urisToTry = [
      Uri.parse("whatsapp://send?phone=$cleanPhone&text=$encodedText"),
      Uri.parse("https://wa.me/$cleanPhone?text=$encodedText"),
      Uri.parse("https://api.whatsapp.com/send?phone=$cleanPhone&text=$encodedText"),
    ];

    bool launched = false;

    for (final uri in urisToTry) {
      try {
        if (await canLaunchUrl(uri)) {
          launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
          if (launched) break;
        }
      } catch (e) {
        // Continue to next fallback
      }
    }

    if (!launched) {
      // Force launch with fallback
      try {
        launched = await launchUrl(
          urisToTry[1],
          mode: LaunchMode.externalApplication,
        );
      } catch (e) {
        launched = false;
      }
    }

    if (!context.mounted) return;

    if (launched) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('📱 WhatsApp abierto para $phone'),
          backgroundColor: const Color(0xFF10B981),
          duration: const Duration(seconds: 2),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('⚠️ No se pudo abrir WhatsApp automáticamente en este dispositivo. Número: $phone'),
          backgroundColor: const Color(0xFFF59E0B),
          duration: const Duration(seconds: 4),
        ),
      );
    }
  }
}
