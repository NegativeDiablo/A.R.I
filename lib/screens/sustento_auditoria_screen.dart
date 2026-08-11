import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/ftth_provider.dart';
import '../theme/app_theme.dart';

class SustentoAuditoriaScreen extends StatelessWidget {
  const SustentoAuditoriaScreen({Key? key}) : super(key: key);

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
            margin: const EdgeInsets.only(bottom: 16),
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
                    Text(inst.code, style: const TextStyle(color: AppTheme.cyanAccent, fontWeight: FontWeight.bold, fontSize: 14)),
                    Text('Fotos: ${inst.proofs.length}', style: const TextStyle(color: AppTheme.amberAccent, fontSize: 12, fontWeight: FontWeight.bold)),
                  ],
                ),
                const SizedBox(height: 6),
                Text(inst.clientName, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
                Text(inst.address, style: const TextStyle(fontSize: 12, color: AppTheme.textMuted)),
                const SizedBox(height: 12),

                if (inst.proofs.isEmpty)
                  const Text('Sin fotografías cargadas a esta orden.', style: TextStyle(fontSize: 11, color: AppTheme.textMuted, fontStyle: FontStyle.italic))
                else
                  SizedBox(
                    height: 100,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: inst.proofs.length,
                      itemBuilder: (context, pIdx) {
                        final proof = inst.proofs[pIdx];
                        return GestureDetector(
                          onTap: () {
                            _showPhotoModal(context, proof.title, proof.url);
                          },
                          child: Container(
                            width: 120,
                            margin: const EdgeInsets.only(right: 8),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              image: DecorationImage(
                                image: NetworkImage(proof.url),
                                fit: BoxFit.cover,
                              ),
                            ),
                            alignment: Alignment.bottomCenter,
                            child: Container(
                              width: double.infinity,
                              color: Colors.black.withValues(alpha: 0.7),
                              padding: const EdgeInsets.all(4),
                              child: Text(
                                proof.title,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(fontSize: 9, color: Colors.white),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                const SizedBox(height: 12),

                // Button Print/Export Digital Certificate
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('📄 Generando Acta Digital Certificada PDF para ${inst.clientName}...'), backgroundColor: AppTheme.purpleAccent),
                      );
                    },
                    icon: const Icon(Icons.picture_as_pdf, size: 16),
                    label: const Text('Exportar Acta Digital PDF', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppTheme.purpleAccent,
                      side: const BorderSide(color: AppTheme.purpleAccent),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  void _showPhotoModal(BuildContext context, String title, String url) {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          backgroundColor: AppTheme.bgCard,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    IconButton(icon: const Icon(Icons.close, color: Colors.white), onPressed: () => Navigator.pop(context)),
                  ],
                ),
              ),
              Image.network(url, height: 260, width: double.infinity, fit: BoxFit.cover),
              const SizedBox(height: 12),
            ],
          ),
        );
      },
    );
  }
}
