class ProofPhotoModel {
  final String id;
  final String title;
  final String url;
  final String category;
  final String timestamp;

  ProofPhotoModel({
    required this.id,
    required this.title,
    required this.url,
    required this.category,
    required this.timestamp,
  });
}

class InstallationModel {
  final String id;
  final String code;
  final String clientName;
  final String clientPhone;
  final String address;
  final String napBox;
  final int assignedPort;
  final String status;
  final int currentPhase;
  final String technician;
  final String priority;
  final String plan;
  final String date;
  final String createdAt;
  final int estimatedDropMeters;
  final String ipAddress;
  final String vlan;
  final String zone;
  final double? signalDbm;
  final String? ontSerial;
  final List<ProofPhotoModel> proofs;

  InstallationModel({
    required this.id,
    required this.code,
    required this.clientName,
    required this.clientPhone,
    required this.address,
    required this.napBox,
    required this.assignedPort,
    required this.status,
    required this.currentPhase,
    required this.technician,
    required this.priority,
    required this.plan,
    this.date = 'Hoy',
    this.createdAt = '2026-08-10',
    this.estimatedDropMeters = 75,
    this.ipAddress = '10.20.40.15',
    this.vlan = 'VLAN-100',
    this.zone = 'Zona Norte',
    this.signalDbm,
    this.ontSerial,
    required this.proofs,
  });

  InstallationModel copyWith({
    String? id,
    String? code,
    String? clientName,
    String? clientPhone,
    String? address,
    String? napBox,
    int? assignedPort,
    String? status,
    int? currentPhase,
    String? technician,
    String? priority,
    String? plan,
    String? date,
    String? createdAt,
    int? estimatedDropMeters,
    String? ipAddress,
    String? vlan,
    String? zone,
    double? signalDbm,
    String? ontSerial,
    List<ProofPhotoModel>? proofs,
  }) {
    return InstallationModel(
      id: id ?? this.id,
      code: code ?? this.code,
      clientName: clientName ?? this.clientName,
      clientPhone: clientPhone ?? this.clientPhone,
      address: address ?? this.address,
      napBox: napBox ?? this.napBox,
      assignedPort: assignedPort ?? this.assignedPort,
      status: status ?? this.status,
      currentPhase: currentPhase ?? this.currentPhase,
      technician: technician ?? this.technician,
      priority: priority ?? this.priority,
      plan: plan ?? this.plan,
      date: date ?? this.date,
      createdAt: createdAt ?? this.createdAt,
      estimatedDropMeters: estimatedDropMeters ?? this.estimatedDropMeters,
      ipAddress: ipAddress ?? this.ipAddress,
      vlan: vlan ?? this.vlan,
      zone: zone ?? this.zone,
      signalDbm: signalDbm ?? this.signalDbm,
      ontSerial: ontSerial ?? this.ontSerial,
      proofs: proofs ?? this.proofs,
    );
  }
}
