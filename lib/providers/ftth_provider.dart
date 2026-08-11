import 'package:flutter/material.dart';
import '../models/installation.dart';
import '../models/client.dart';
import '../models/inventory_item.dart';
import '../models/whatsapp_message.dart';

class FTTHProvider with ChangeNotifier {
  List<InstallationModel> _installations = [
    InstallationModel(
      id: '1',
      code: 'INS-1001',
      clientName: 'Carlos Mendoza',
      clientPhone: '+58 414 1234567',
      address: 'Av. Las Delicias, Residencias El Bosque, Apto 4-B',
      napBox: 'NAP-A01',
      assignedPort: 3,
      status: 'Factibilidad Aprobada',
      currentPhase: 1,
      technician: 'Cuadrilla Alfa (Pedro & Luis)',
      priority: 'ALTA',
      plan: '100 Mbps Simétrico',
      proofs: [],
    ),
    InstallationModel(
      id: '2',
      code: 'INS-1002',
      clientName: 'María Rodríguez',
      clientPhone: '+58 412 9876543',
      address: 'Calle 5 con Av. Principal, Casa #12',
      napBox: 'NAP-B04',
      assignedPort: 1,
      status: 'Tendido Drop en Curso',
      currentPhase: 2,
      technician: 'Cuadrilla Beta (Marcos)',
      priority: 'URGENTE',
      plan: '200 Mbps Simétrico',
      proofs: [
        ProofPhotoModel(
          id: 'p1',
          title: 'Poste & Caja NAP-B04',
          url: 'https://images.unsplash.com/photo-1544725176-7c40e5a71c5e?w=500&auto=format&fit=crop',
          category: 'nap',
          timestamp: '10:30 AM',
        ),
      ],
    ),
    InstallationModel(
      id: '3',
      code: 'INS-1003',
      clientName: 'Roberto Gómez',
      clientPhone: '+58 424 5551234',
      address: 'Urbanización El Valle, Manzana 3, Lote 8',
      napBox: 'NAP-C02',
      assignedPort: 6,
      status: 'Medición dBm & Sincronización ONT',
      currentPhase: 3,
      technician: 'Cuadrilla Alfa',
      priority: 'MEDIA',
      plan: '300 Mbps Simétrico',
      proofs: [
        ProofPhotoModel(
          id: 'p2',
          title: 'Roseta PTO Instalar',
          url: 'https://images.unsplash.com/photo-1558494949-ef010cbdcc31?w=500&auto=format&fit=crop',
          category: 'roseta',
          timestamp: '11:15 AM',
        ),
      ],
    ),
    InstallationModel(
      id: '4',
      code: 'INS-1004',
      clientName: 'Elena Martínez',
      clientPhone: '+58 416 3334455',
      address: 'Sector Los Olivos, Transversal 2 #88',
      napBox: 'NAP-A02',
      assignedPort: 8,
      status: 'Instalación Certificada & Activa',
      currentPhase: 4,
      technician: 'Cuadrilla Gamma',
      priority: 'NORMAL',
      plan: '500 Mbps Simétrico',
      signalDbm: -19.8,
      ontSerial: 'HWTC9988A22F',
      proofs: [
        ProofPhotoModel(
          id: 'p3',
          title: 'Lectura Power Meter (-19.8 dBm)',
          url: 'https://images.unsplash.com/photo-1581092160607-ee22621dd758?w=500&auto=format&fit=crop',
          category: 'powermeter',
          timestamp: '09:00 AM',
        ),
      ],
    ),
  ];

  List<ClientModel> _clients = [
    ClientModel(
      id: 'c1',
      name: 'Carlos Mendoza',
      code: 'CLI-101',
      phone: '+58 414 1234567',
      address: 'Av. Las Delicias, Res. El Bosque 4-B',
      nap: 'NAP-A01',
      port: 3,
      status: 'ACTIVO',
      plan: '100 Mbps Simétrico',
      signalDbm: -19.2,
    ),
    ClientModel(
      id: 'c2',
      name: 'Elena Martínez',
      code: 'CLI-102',
      phone: '+58 416 3334455',
      address: 'Sector Los Olivos, Transversal 2 #88',
      nap: 'NAP-A02',
      port: 8,
      status: 'ACTIVO',
      plan: '500 Mbps Simétrico',
      signalDbm: -19.8,
    ),
  ];

  List<InventoryItemModel> _inventory = [
    InventoryItemModel(
      id: 'i1',
      name: 'Cable Drop 1 Hilo Monomodo (Bobina)',
      code: 'CAB-DROP-1H',
      category: 'Cables & Fibra',
      stock: 1200,
      unit: 'metros',
      minStock: 300,
    ),
    InventoryItemModel(
      id: 'i2',
      name: 'ONT GPON Huawei HG8145V5 Dual Band',
      code: 'EQP-ONT-HW',
      category: 'Equipos ONT/ONU',
      stock: 15,
      unit: 'unidades',
      minStock: 5,
    ),
    InventoryItemModel(
      id: 'i3',
      name: 'Conector Rápido SC/APC Monomodo',
      code: 'CON-SC-APC',
      category: 'Conectores & Adaptadores',
      stock: 150,
      unit: 'piezas',
      minStock: 40,
    ),
  ];

  List<WhatsAppMessageModel> _whatsappLogs = [
    WhatsAppMessageModel(
      id: 'w1',
      to: '+58 414 1234567',
      clientName: 'Carlos Mendoza',
      template: 'cita_instalacion_ftth',
      status: 'ENVIADO',
      timestamp: '10:00 AM',
      content: 'Estimado Carlos, su instalación de fibra óptica ha sido agendada para hoy.',
    ),
  ];

  List<InstallationModel> get installations => _installations;
  List<ClientModel> get clients => _clients;
  List<InventoryItemModel> get inventory => _inventory;
  List<WhatsAppMessageModel> get whatsappLogs => _whatsappLogs;

  void addInstallation(InstallationModel item) {
    _installations.insert(0, item);
    notifyListeners();
  }

  void addClient(ClientModel client) {
    _clients.insert(0, client);
    notifyListeners();
  }

  void addInventoryItem(InventoryItemModel item) {
    _inventory.insert(0, item);
    notifyListeners();
  }

  void updateStock(String itemId, int newStock) {
    final idx = _inventory.indexWhere((i) => i.id == itemId);
    if (idx != -1) {
      _inventory[idx] = _inventory[idx].copyWith(stock: newStock);
      notifyListeners();
    }
  }

  void advancePhase(String instId, int targetPhase, {int? usedMeters, double? dbm, String? ontSerial}) {
    final index = _installations.indexWhere((i) => i.id == instId);
    if (index != -1) {
      final old = _installations[index];
      String newStatus = old.status;

      if (targetPhase == 2) newStatus = 'Tendido Drop en Curso';
      if (targetPhase == 3) newStatus = 'Medición dBm & Sincronización ONT';
      if (targetPhase == 4) newStatus = 'Instalación Certificada & Activa';

      _installations[index] = old.copyWith(
        currentPhase: targetPhase,
        status: newStatus,
        signalDbm: dbm ?? old.signalDbm,
        ontSerial: ontSerial ?? old.ontSerial,
      );

      notifyListeners();
    }
  }

  void addProofPhoto(String instId, String title, String url, String category) {
    final index = _installations.indexWhere((i) => i.id == instId);
    if (index != -1) {
      final old = _installations[index];
      final newProof = ProofPhotoModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        title: title,
        url: url,
        category: category,
        timestamp: 'Ahora',
      );
      final updatedProofs = List<ProofPhotoModel>.from(old.proofs)..add(newProof);
      _installations[index] = old.copyWith(proofs: updatedProofs);
      notifyListeners();
    }
  }

  void sendWhatsAppNotification(String to, String name, String template, String content) {
    _whatsappLogs.insert(
      0,
      WhatsAppMessageModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        to: to,
        clientName: name,
        template: template,
        status: 'ENVIADO',
        timestamp: 'Ahora',
        content: content,
      ),
    );
    notifyListeners();
  }
}
