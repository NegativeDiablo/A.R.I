import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/inventory_item.dart';
import '../providers/ftth_provider.dart';
import '../theme/app_theme.dart';

class InventoryScreen extends StatelessWidget {
  const InventoryScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<FTTHProvider>(context);

    return Scaffold(
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: provider.inventory.length,
        itemBuilder: (context, index) {
          final item = provider.inventory[index];
          final isLow = item.stock <= item.minStock;

          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.bgCard,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: isLow ? AppTheme.roseAccent.withValues(alpha: 0.5) : AppTheme.borderDark),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(item.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.white)),
                          Text('${item.code} • ${item.category}', style: const TextStyle(fontSize: 11, color: AppTheme.textMuted)),
                        ],
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text('${item.stock} ${item.unit}', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: isLow ? AppTheme.roseAccent : AppTheme.emeraldAccent)),
                        Text(isLow ? 'STOCK CRÍTICO' : 'DISPONIBLE', style: TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: isLow ? AppTheme.roseAccent : AppTheme.emeraldAccent)),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                const Divider(color: AppTheme.borderDark),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Ajuste de Stock:', style: TextStyle(fontSize: 11, color: AppTheme.textMuted)),
                    Row(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.remove_circle_outline, color: AppTheme.roseAccent, size: 20),
                          onPressed: () {
                            if (item.stock > 0) {
                              provider.updateStock(item.id, item.stock - 1);
                            }
                          },
                        ),
                        Text('${item.stock}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Colors.white)),
                        IconButton(
                          icon: const Icon(Icons.add_circle_outline, color: AppTheme.emeraldAccent, size: 20),
                          onPressed: () {
                            provider.updateStock(item.id, item.stock + 1);
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          _showAddInventoryModal(context, provider);
        },
        backgroundColor: AppTheme.cyanAccent,
        icon: const Icon(Icons.add_box, color: Colors.black),
        label: const Text('Nuevo Material', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
      ),
    );
  }

  void _showAddInventoryModal(BuildContext context, FTTHProvider provider) {
    final nameCtrl = TextEditingController();
    final stockCtrl = TextEditingController(text: '50');
    final unitCtrl = TextEditingController(text: 'unidades');

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppTheme.bgCard,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 20,
            bottom: MediaQuery.of(context).viewInsets.bottom + 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Registrar Material Óptico', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
              const SizedBox(height: 14),
              TextField(
                controller: nameCtrl,
                decoration: const InputDecoration(labelText: 'Nombre del Artículo (ej. Acoplador SC/APC):', border: OutlineInputBorder()),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: stockCtrl,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(labelText: 'Cantidad Inicial:', border: OutlineInputBorder()),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      controller: unitCtrl,
                      decoration: const InputDecoration(labelText: 'Unidad (m/pcs):', border: OutlineInputBorder()),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: () {
                    if (nameCtrl.text.isNotEmpty) {
                      final newItem = InventoryItemModel(
                        id: DateTime.now().millisecondsSinceEpoch.toString(),
                        name: nameCtrl.text,
                        code: 'OPT-${100 + provider.inventory.length}',
                        category: 'Accesorios FTTH',
                        stock: int.tryParse(stockCtrl.text) ?? 50,
                        unit: unitCtrl.text,
                        minStock: 10,
                      );
                      provider.addInventoryItem(newItem);
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('✅ Material ${newItem.name} registrado'), backgroundColor: AppTheme.cyanAccent),
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(backgroundColor: AppTheme.cyanAccent, foregroundColor: Colors.black),
                  child: const Text('Guardar Material', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
